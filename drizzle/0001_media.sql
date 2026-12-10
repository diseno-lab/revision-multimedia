ALTER TABLE versions ADD COLUMN media_status TEXT NOT NULL DEFAULT 'none';
--> statement-breakpoint
ALTER TABLE versions ADD COLUMN media_key TEXT;
--> statement-breakpoint
ALTER TABLE versions ADD COLUMN media_size INTEGER NOT NULL DEFAULT 0;
--> statement-breakpoint
ALTER TABLE versions ADD COLUMN media_mime TEXT;
--> statement-breakpoint
ALTER TABLE versions ADD COLUMN upload_id TEXT;
--> statement-breakpoint
ALTER TABLE versions ADD COLUMN media_error TEXT;
--> statement-breakpoint
CREATE TABLE import_parts (version_id TEXT NOT NULL REFERENCES versions(id), n INTEGER NOT NULL, etag TEXT NOT NULL, PRIMARY KEY(version_id,n));
