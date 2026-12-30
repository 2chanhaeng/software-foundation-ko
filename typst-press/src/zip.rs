//! A ZIP archive writer for EPUB containers.
//!
//! The port of verso-press's `VersoPress.Zip`: local headers and data, the
//! central directory, and the end record, with entries that are stored or
//! compressed with Deflate (by `flate2`). The output is deterministic: every
//! entry carries the one timestamp the caller gives, there are no extra
//! fields (so the `mimetype` entry has none, as OCF requires), names are
//! UTF-8 and flagged so, and the same input gives the same bytes. ZIP64 is not
//! supported; an archive that would need it is an error.

use std::io::Write as _;

use flate2::Compression;
use flate2::write::DeflateEncoder;

use crate::error::{Error, Result};

const LOCAL_HEADER_SIGNATURE: u32 = 0x0403_4b50;
const CENTRAL_HEADER_SIGNATURE: u32 = 0x0201_4b50;
const END_SIGNATURE: u32 = 0x0605_4b50;
/// The version needed to extract stored entries (1.0).
const VERSION_STORED: u16 = 10;
/// The version needed to extract Deflate entries (2.0).
const VERSION_DEFLATED: u16 = 20;
/// "Version made by": Unix, so that the permission bits mean something.
const HOST_UNIX: u16 = 3;
/// General purpose flag bit 11: the name is UTF-8.
const FLAG_UTF8: u16 = 0x0800;
const METHOD_STORED: u16 = 0;
const METHOD_DEFLATED: u16 = 8;
/// A regular file of mode 0644, in the Unix host's form.
const FILE_ATTRIBUTES: u32 = 0o100_644 << 16;
/// The largest size, offset, and count that fit without ZIP64.
const MAX_SIZE: u64 = 0xFFFF_FFFF;
const MAX_ENTRIES: usize = 0xFFFF;
const MAX_NAME_LENGTH: usize = 0xFFFF;
/// The years a DOS timestamp can hold.
const DOS_FIRST_YEAR: i64 = 1980;
const DOS_LAST_YEAR: i64 = 2107;
/// The size of the end of central directory record.
const END_RECORD_SIZE: u64 = 22;

/// How an entry is written.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Method {
    Stored,
    /// Compressed with Deflate, unless that does not make it smaller.
    Deflated,
}

/// A file of the archive.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Entry {
    pub name: String,
    pub data: Vec<u8>,
    pub method: Method,
}

/// A UTC date and time, as a ZIP entry stores it (two seconds of precision).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Timestamp {
    pub year: i64,
    pub month: u32,
    pub day: u32,
    pub hour: u32,
    pub minute: u32,
    pub second: u32,
}

impl Timestamp {
    /// The UTC time of seconds since 1970 (what `SOURCE_DATE_EPOCH` holds).
    pub fn from_unix(seconds: i64) -> Self {
        let days = seconds.div_euclid(86_400);
        let rest = seconds.rem_euclid(86_400);
        let (year, month, day) = civil_from_days(days);
        Timestamp {
            year,
            month,
            day,
            hour: (rest / 3600) as u32,
            minute: (rest % 3600 / 60) as u32,
            second: (rest % 60) as u32,
        }
    }

    /// ISO 8601 in UTC, to the second (`2026-12-22T00:00:00Z`).
    pub fn iso(&self) -> String {
        format!(
            "{:04}-{:02}-{:02}T{:02}:{:02}:{:02}Z",
            self.year, self.month, self.day, self.hour, self.minute, self.second
        )
    }

    /// The DOS time and date words; a time before 1980 is raised to
    /// 1980-01-01.
    fn dos(&self) -> Result<(u16, u16)> {
        let t = if self.year < DOS_FIRST_YEAR {
            Timestamp::from_unix(315_532_800)
        } else {
            *self
        };
        if t.year > DOS_LAST_YEAR {
            return Err(Error::Zip(format!(
                "the year {} cannot be stored in a ZIP archive",
                t.year
            )));
        }
        let time = (t.hour << 11) | (t.minute << 5) | (t.second / 2);
        let date = (((t.year - DOS_FIRST_YEAR) as u32) << 9) | (t.month << 5) | t.day;
        Ok((time as u16, date as u16))
    }
}

/// The year, month, and day of days since 1970-01-01 (Howard Hinnant's
/// `civil_from_days`).
fn civil_from_days(days: i64) -> (i64, u32, u32) {
    let z = days + 719_468;
    let era = z.div_euclid(146_097);
    let doe = z.rem_euclid(146_097);
    let yoe = (doe - doe / 1460 + doe / 36_524 - doe / 146_096) / 365;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let day = (doy - (153 * mp + 2) / 5 + 1) as u32;
    let month = if mp < 10 { mp + 3 } else { mp - 9 } as u32;
    let year = yoe + era * 400 + i64::from(month <= 2);
    (year, month, day)
}

/// The days since 1970-01-01 of a date (the inverse of `civil_from_days`).
pub fn days_from_civil(year: i64, month: u32, day: u32) -> i64 {
    let year = if month <= 2 { year - 1 } else { year };
    let era = year.div_euclid(400);
    let yoe = year.rem_euclid(400);
    let mp = (i64::from(month) + 9) % 12;
    let doy = (153 * mp + 2) / 5 + i64::from(day) - 1;
    let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy;
    era * 146_097 + doe - 719_468
}

/// An entry ready to write: its method, checksum, sizes, and bytes.
struct Prepared<'a> {
    name: &'a [u8],
    method: u16,
    version: u16,
    crc: u32,
    size: u32,
    content: Vec<u8>,
}

fn deflate(data: &[u8]) -> Result<Vec<u8>> {
    let mut encoder = DeflateEncoder::new(Vec::new(), Compression::best());
    encoder
        .write_all(data)
        .and_then(|()| encoder.finish())
        .map_err(|error| Error::Zip(format!("deflate failed: {error}")))
}

fn prepare(entry: &Entry) -> Result<Prepared<'_>> {
    let name = entry.name.as_bytes();
    if name.is_empty() || name.len() > MAX_NAME_LENGTH {
        return Err(Error::Zip(format!("bad entry name {:?}", entry.name)));
    }
    let size = u32::try_from(entry.data.len())
        .map_err(|_| Error::Zip(format!("{} is too large for ZIP without ZIP64", entry.name)))?;
    let compressed = match entry.method {
        Method::Deflated => Some(deflate(&entry.data)?).filter(|c| c.len() < entry.data.len()),
        Method::Stored => None,
    };
    let crc = {
        let mut crc = flate2::Crc::new();
        crc.update(&entry.data);
        crc.sum()
    };
    Ok(match compressed {
        Some(content) => Prepared {
            name,
            method: METHOD_DEFLATED,
            version: VERSION_DEFLATED,
            crc,
            size,
            content,
        },
        None => Prepared {
            name,
            method: METHOD_STORED,
            version: VERSION_STORED,
            crc,
            size,
            content: entry.data.clone(),
        },
    })
}

fn u16_le(value: u16) -> [u8; 2] {
    value.to_le_bytes()
}

fn u32_le(value: u32) -> [u8; 4] {
    value.to_le_bytes()
}

/// The fields that a local header and a central directory entry share,
/// from the version needed on.
fn common_fields(p: &Prepared<'_>, dos: (u16, u16)) -> Vec<u8> {
    [
        &u16_le(p.version)[..],
        &u16_le(FLAG_UTF8),
        &u16_le(p.method),
        &u16_le(dos.0),
        &u16_le(dos.1),
        &u32_le(p.crc),
        &u32_le(p.content.len() as u32),
        &u32_le(p.size),
        &u16_le(p.name.len() as u16),
        &u16_le(0),
    ]
    .concat()
}

/// Writes the archive of the entries, in this order, all at `time`.
pub fn write(entries: &[Entry], time: Timestamp) -> Result<Vec<u8>> {
    if entries.len() > MAX_ENTRIES {
        return Err(Error::Zip(format!(
            "too many entries ({}) for ZIP without ZIP64",
            entries.len()
        )));
    }
    let dos = time.dos()?;
    let prepared = entries.iter().map(prepare).collect::<Result<Vec<_>>>()?;
    let (body, central) = prepared.iter().try_fold(
        (Vec::new(), Vec::new()),
        |(mut body, mut central): (Vec<u8>, Vec<u8>), p| {
            let offset = u32::try_from(body.len())
                .map_err(|_| Error::Zip("the archive is too large for ZIP without ZIP64".into()))?;
            let fields = common_fields(p, dos);
            body.extend_from_slice(&u32_le(LOCAL_HEADER_SIGNATURE));
            body.extend_from_slice(&fields);
            body.extend_from_slice(p.name);
            body.extend_from_slice(&p.content);
            central.extend_from_slice(&u32_le(CENTRAL_HEADER_SIGNATURE));
            central.extend_from_slice(&u16_le((HOST_UNIX << 8) | VERSION_DEFLATED));
            central.extend_from_slice(&fields);
            // comment length, disk number, internal attributes
            central.extend_from_slice(&[0; 6]);
            central.extend_from_slice(&u32_le(FILE_ATTRIBUTES));
            central.extend_from_slice(&u32_le(offset));
            central.extend_from_slice(p.name);
            Ok::<_, Error>((body, central))
        },
    )?;
    let total = body.len() as u64 + central.len() as u64 + END_RECORD_SIZE;
    if total > MAX_SIZE {
        return Err(Error::Zip(
            "the archive is too large for ZIP without ZIP64".into(),
        ));
    }
    let count = u16_le(entries.len() as u16);
    let end = [
        &u32_le(END_SIGNATURE)[..],
        &u32_le(0),
        &count,
        &count,
        &u32_le(central.len() as u32),
        &u32_le(body.len() as u32),
        &u16_le(0),
    ]
    .concat();
    Ok([body, central, end].concat())
}

/// An entry of an archive as [`read`] finds it.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ReadEntry {
    pub name: String,
    pub method: Method,
    /// The length of the extra field of its local header.
    pub extra: usize,
    pub data: Vec<u8>,
}

/// Reads the entries of an archive that [`write`] wrote (no data
/// descriptors, no ZIP64), by their local headers, checking their sizes and
/// checksums: for tests and checks of the outputs.
pub fn read(archive: &[u8]) -> Result<Vec<ReadEntry>> {
    use std::io::Read as _;
    let bad = |what: &str| Error::Zip(format!("not an archive that typst-press writes: {what}"));
    let le16 = |at: usize| {
        archive
            .get(at..at + 2)
            .map(|b| u16::from_le_bytes([b[0], b[1]]))
            .ok_or_else(|| bad("truncated"))
    };
    let le32 = |at: usize| {
        archive
            .get(at..at + 4)
            .map(|b| u32::from_le_bytes([b[0], b[1], b[2], b[3]]))
            .ok_or_else(|| bad("truncated"))
    };
    let end = archive
        .len()
        .checked_sub(END_RECORD_SIZE as usize)
        .ok_or_else(|| bad("too short"))?;
    if le32(end)? != END_SIGNATURE {
        return Err(bad("no end record where it should be"));
    }
    let count = usize::from(le16(end + 10)?);
    (0..count)
        .try_fold(
            (0usize, Vec::with_capacity(count)),
            |(at, mut entries), _| {
                if le32(at)? != LOCAL_HEADER_SIGNATURE {
                    return Err(bad("a local header is missing"));
                }
                let method = le16(at + 8)?;
                let crc = le32(at + 14)?;
                let compressed = le32(at + 18)? as usize;
                let size = le32(at + 22)? as usize;
                let name_length = usize::from(le16(at + 26)?);
                let extra = usize::from(le16(at + 28)?);
                let name = archive
                    .get(at + 30..at + 30 + name_length)
                    .and_then(|name| String::from_utf8(name.to_vec()).ok())
                    .ok_or_else(|| bad("a name is not UTF-8"))?;
                let start = at + 30 + name_length + extra;
                let raw = archive
                    .get(start..start + compressed)
                    .ok_or_else(|| bad("truncated data"))?;
                let (method, data) = match method {
                    METHOD_STORED => (Method::Stored, raw.to_vec()),
                    METHOD_DEFLATED => {
                        let mut out = Vec::with_capacity(size);
                        flate2::read::DeflateDecoder::new(raw)
                            .read_to_end(&mut out)
                            .map_err(|error| Error::Zip(format!("{name}: {error}")))?;
                        (Method::Deflated, out)
                    }
                    other => return Err(bad(&format!("method {other}"))),
                };
                let mut check = flate2::Crc::new();
                check.update(&data);
                if data.len() != size || check.sum() != crc {
                    return Err(Error::Zip(format!("{name}: its size or checksum is wrong")));
                }
                entries.push(ReadEntry {
                    name,
                    method,
                    extra,
                    data,
                });
                Ok((start + compressed, entries))
            },
        )
        .map(|(_, entries)| entries)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The entries of an archive as (name, method, data, extra length).
    fn read(archive: &[u8]) -> Vec<(String, u16, Vec<u8>, usize)> {
        super::read(archive)
            .unwrap()
            .into_iter()
            .map(|entry| {
                let method = match entry.method {
                    Method::Stored => METHOD_STORED,
                    Method::Deflated => METHOD_DEFLATED,
                };
                (entry.name, method, entry.data, entry.extra)
            })
            .collect()
    }

    fn entry(name: &str, data: &[u8], method: Method) -> Entry {
        Entry {
            name: name.to_owned(),
            data: data.to_vec(),
            method,
        }
    }

    #[test]
    fn archives_round_trip_with_mimetype_first_and_stored() {
        let text = "가나다 ".repeat(200);
        let entries = vec![
            entry("mimetype", b"application/epub+zip", Method::Stored),
            entry("OEBPS/텍스트.xhtml", text.as_bytes(), Method::Deflated),
            entry("tiny", b"a", Method::Deflated),
        ];
        let archive = write(&entries, Timestamp::from_unix(0)).unwrap();
        let read = read(&archive);
        assert_eq!(read[0].0, "mimetype");
        assert_eq!(read[0].1, METHOD_STORED);
        assert_eq!(read[0].3, 0);
        assert_eq!(&archive[30..38], b"mimetype");
        assert_eq!(read[1].1, METHOD_DEFLATED);
        assert_eq!(read[1].2, text.as_bytes());
        // Deflate that does not help falls back to storing
        assert_eq!(read[2].1, METHOD_STORED);
    }

    #[test]
    fn archives_are_deterministic() {
        let entries = vec![entry("a", b"hello hello hello", Method::Deflated)];
        let time = Timestamp::from_unix(1_766_361_600);
        assert_eq!(
            write(&entries, time).unwrap(),
            write(&entries, time).unwrap()
        );
    }

    #[test]
    fn calendar_round_trips() {
        let time = Timestamp::from_unix(1_766_361_600);
        assert_eq!(time.iso(), "2025-12-22T00:00:00Z");
        assert_eq!(days_from_civil(2025, 12, 22) * 86_400, 1_766_361_600);
        assert_eq!(days_from_civil(1970, 1, 1), 0);
        assert_eq!(
            Timestamp::from_unix(951_782_400).iso(),
            "2000-02-29T00:00:00Z"
        );
    }

    #[test]
    fn dos_times_clamp_to_1980() {
        assert_eq!(Timestamp::from_unix(0).dos().unwrap(), (0, (1 << 5) | 1));
    }
}
