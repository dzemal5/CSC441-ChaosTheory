# Supabase Backend

## Overview
My responsibility for this project was to set up the Supabase database, add the recipes, configure security, and test the backend.

Both the Android application and website retrieve recipes from the same database.

## Database
The Recipes table contains 10 recipes, with two recipes in each category:

- Breakfast
- Lunch
- Dinner
- Appetizer
- Dessert

Each recipe includes ingredients, instructions, a description, cooking times, servings, and an image.

## SQL Files

| File | Purpose |
|---|---|
| schema.sql | Creates the database table. |
| seed.sql | Adds the 10 initial recipes. |
| policies.sql | Configures database security. |
| tests.sql | Contains database and security tests. |

## Setup
For a new Supabase project, run the SQL files in this order:

1. schema.sql
2. seed.sql
3. policies.sql
4. tests.sql

Our current database is already set up, so these files do not need to be run again.

## Image Storage
I created a public storage bucket called recipe-images and uploaded images for all 10 recipes. I then connected each image to its recipe using the image_url column.

If using a new Supabase project, create the storage bucket, upload the images, and update their URLs.

## Security
I enabled Row Level Security (RLS) so users can view recipes but cannot add, edit, or delete them.

Users can also view the recipe images without being able to upload or delete them.

## API Requests
I tested the following GET requests using PowerShell:

- All recipes: `/rest/v1/Recipes?select=*`
- Category filtering: `/rest/v1/Recipes?category=eq.Lunch`
- Individual recipe: `/rest/v1/Recipes?id=eq.1`

The API returns recipe information in JSON format. Requests use the team's Supabase publishable key in the apikey header.

## Testing Results

| Test | Result |
|---|---|
| Database completeness | Passed |
| Category distribution | Passed |
| REST API connectivity | Passed |
| Category filtering | Passed |
| Individual recipe retrieval | Passed |
| All 10 image URLs | HTTP 200 |
| Anonymous user permissions | Passed |
| Authenticated user permissions | Passed |
| Storage security | Passed |

All tests were performed against our team's existing Supabase database.

## Pull Requests
- Database schema and initial recipe data.
- RLS policies and backend testing.

Both pull requests were approved and merged into development.

Completed by Sam Crimmins.
