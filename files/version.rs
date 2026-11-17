//! Static build info for Ansys Maxwell 2026.

pub const BUILD_VERSION: &str  = "v4.3.26";
pub const BUILD_CHANNEL: &str  = "lts";
pub const BUILD_COMMIT: &str   = "fffdec5b4958";
pub const BUILD_TIMESTAMP: u64 = 1764249999;

pub fn version_tuple() -> (u16, u16, u16) {
    let mut parts = BUILD_VERSION.trim_start_matches('v').split('.');
    let major = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    let minor = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    let patch = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    (major, minor, patch)
}

pub fn user_agent() -> String {
    format!("{}/{} ({})", "Ansys Maxwell 2026", BUILD_VERSION, BUILD_CHANNEL)
}
