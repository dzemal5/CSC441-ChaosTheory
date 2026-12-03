# CSC441-ChaosTheory

## 1. Team name:
Chaos Theory

## 2. Team member:
Yandel Valdes, Sam Crimmins, Mohamed Al-Koubah

## 3. Project selection:
Recipe Book

## 4. Project description:
A categorized list of recipes, where each recipe has its own page.

## 5. Two functional tabs:
First tab would be a "main view", featuring a catalog with all of the recipes [ or perhaps just recipe categories ], second tab would be the detailed view for the recipe that the user clicks ons.

## 6. Technology:
The Android app and website are both serving as front-ends to the Supabase, which retains all of the recipes and category information. Both the app and website can pull data from the Supabase as needed.

## 7. Responsibilities:
- Mohamed: Makes the website skeleton.
- Sam: Prepares the initial database of recipes.
- Yandel: Make the app skeleton.

## 8. Initial backlog
- Create the Supabase table and add initial recipes [Sam]
- Configure RLS and test the Supabase backend [Sam]
- Create index.html [Mohamed]
- Create styles.css [Mohamed]
- Create homePage.kt [Yandel]
- Align homePage.kt style to website styles.css [Yandel & Mohamed]

## 9. Supabase Setup
Our Supabase database is already set up and contains 10 recipes.

The supabase folder contains the following files:
- schema.sql - Database structure.
- seed.sql - Initial recipe data.
- policies.sql - Database security and permissions.
- tests.sql - Database and security testing.

See [Supabase Documentation](supabase/SUPABASE_README.md) for more information.

## 10. Supabase Contributions (Sam)
- Created the database table and added 10 recipes.
- Uploaded and connected recipe images.
- Configured RLS and read-only access.
- Tested API requests and category filtering.
- Verified database permissions and image accessibility.
- Completed two approved and merged pull requests.
