-- Public recipe browsing; no client-side recipe writes.
BEGIN;
ALTER TABLE public."Recipes" ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Public recipe read access" ON public."Recipes";
CREATE POLICY "Public recipe read access"
    ON public."Recipes"
    FOR SELECT
    TO anon, authenticated
    USING (true);
GRANT SELECT ON public."Recipes" TO anon, authenticated;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON public."Recipes" FROM anon, authenticated;
COMMIT;

-- Storage: the recipe-images bucket is public for image downloads.
-- RLS remains enabled on storage.objects and storage.buckets;
-- no client upload/update/delete policies are needed for this demo.
