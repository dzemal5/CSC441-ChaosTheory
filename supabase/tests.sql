-- Read-only checks for the Recipe Book backend.
-- Run in the Supabase SQL Editor after schema, seed and policies.
-- Expected on the initial dataset: ten records and ten populated values per column.
SELECT COUNT(*) AS total_recipes, COUNT(title) AS titles,
    COUNT(description) AS descriptions, COUNT(ingredients) AS ingredients,
    COUNT(instructions) AS instructions, COUNT(image_url) AS images,
    COUNT(prep_time_minutes) AS prep_times, COUNT(cook_time_minutes) AS cook_times,
    COUNT(servings) AS servings
FROM public."Recipes";

-- Expected: five categories, two recipes each.
SELECT category, COUNT(*) AS recipe_count
FROM public."Recipes" GROUP BY category ORDER BY category;

-- Expected: true, false, false, false for both roles.
SELECT role_name,
    has_table_privilege(role_name::name, 'public."Recipes"', 'SELECT') AS can_read,
    has_table_privilege(role_name::name, 'public."Recipes"', 'INSERT') AS can_add,
    has_table_privilege(role_name::name, 'public."Recipes"', 'UPDATE') AS can_edit,
    has_table_privilege(role_name::name, 'public."Recipes"', 'DELETE') AS can_delete
FROM (VALUES ('anon'), ('authenticated')) AS roles(role_name);

-- Confirm anonymous reads, including category and ID filtering.
BEGIN;
SET LOCAL ROLE anon;
SELECT id, title, category FROM public."Recipes" ORDER BY id;
SELECT id, title, category FROM public."Recipes" WHERE category = 'Lunch' ORDER BY id;
SELECT * FROM public."Recipes" WHERE id = 1;
ROLLBACK;

-- Confirm storage RLS and inspect policies; expect enabled RLS and no write policies
-- granting anonymous or authenticated access to the recipe-images bucket.
SELECT schemaname, tablename, rowsecurity FROM pg_tables
WHERE schemaname = 'storage' AND tablename IN ('objects', 'buckets');
SELECT tablename, policyname, roles, cmd, qual, with_check FROM pg_policies
WHERE schemaname = 'storage';

-- HTTP tests were also performed separately with PowerShell/curl:
-- GET /rest/v1/Recipes?select=*&order=id.asc
-- GET /rest/v1/Recipes?category=eq.Lunch&select=id,title,category
-- GET /rest/v1/Recipes?id=eq.1&select=*
-- GET each of the ten public image URLs (reported HTTP 200).
-- Use a publishable key in the apikey header for REST requests; no key stored here.
