-- Keep only short-lived, pseudonymous counters and the last release check.
CREATE TABLE form_windows (
 hour INTEGER NOT NULL,
 subject TEXT NOT NULL,
 attempts INTEGER NOT NULL,
 PRIMARY KEY (hour, subject)
) WITHOUT ROWID;
CREATE TABLE release_monitor (
 id INTEGER PRIMARY KEY CHECK(id=1),
 payload TEXT NOT NULL
);
CREATE INDEX requests_kind_created ON download_requests(kind,created_at DESC);
