-- Single-row table written to by .github/workflows/supabase-keep-alive.yml
-- so the free-tier project registers write activity between real uses.
-- Apply manually in the Supabase SQL editor before the workflow will pass.

CREATE TABLE IF NOT EXISTS keepalive (
  id        INT PRIMARY KEY CHECK (id = 1),
  pinged_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE keepalive ENABLE ROW LEVEL SECURITY;

CREATE POLICY "anon keepalive" ON keepalive
  FOR ALL TO anon USING (true) WITH CHECK (id = 1);
