ALTER TABLE download_requests ADD COLUMN user_id TEXT REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE download_requests ADD COLUMN shop_name TEXT;
ALTER TABLE download_requests ADD COLUMN category TEXT;
ALTER TABLE download_requests ADD COLUMN preferred_locale TEXT;
CREATE INDEX download_requests_by_account ON download_requests(user_id, created_at DESC);
CREATE TABLE installer_redirects (
 id TEXT PRIMARY KEY,
 request_id TEXT NOT NULL REFERENCES download_requests(id) ON DELETE CASCADE,
 version TEXT NOT NULL,
 created_at INTEGER NOT NULL
);
CREATE INDEX installer_redirects_request ON installer_redirects(request_id,created_at DESC);
CREATE INDEX installer_redirects_time ON installer_redirects(created_at);
