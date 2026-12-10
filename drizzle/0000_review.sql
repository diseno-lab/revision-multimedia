CREATE TABLE projects (id TEXT PRIMARY KEY, title TEXT NOT NULL, client TEXT NOT NULL DEFAULT '', product TEXT NOT NULL, created_by TEXT NOT NULL, created_at TEXT NOT NULL);
--> statement-breakpoint
CREATE TABLE versions (id TEXT PRIMARY KEY, project_id TEXT NOT NULL REFERENCES projects(id), label TEXT NOT NULL, source_url TEXT NOT NULL, media_type TEXT NOT NULL, duration REAL NOT NULL DEFAULT 0, notes TEXT NOT NULL DEFAULT '', created_by TEXT NOT NULL, created_at TEXT NOT NULL, state TEXT NOT NULL DEFAULT 'review', checklist TEXT NOT NULL DEFAULT '{}', revision INTEGER NOT NULL DEFAULT 0, approved_by TEXT, approved_at TEXT, UNIQUE(project_id,label));
--> statement-breakpoint
CREATE TABLE comments (id TEXT PRIMARY KEY, version_id TEXT NOT NULL REFERENCES versions(id), parent_id TEXT REFERENCES comments(id), author TEXT NOT NULL, text TEXT NOT NULL, seconds REAL, severity TEXT NOT NULL DEFAULT 'observation', resolved INTEGER NOT NULL DEFAULT 0, resolved_by TEXT, created_at TEXT NOT NULL, resolved_at TEXT);
--> statement-breakpoint
CREATE INDEX comments_version ON comments(version_id,created_at);
--> statement-breakpoint
CREATE INDEX versions_project ON versions(project_id,created_at);
