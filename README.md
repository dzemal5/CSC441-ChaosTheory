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

## 11. Web-Skeleton Setup (Mohamed)
The following three files were added:
- `web/index.html` [Created initial header, template (Title, Image, Category, & About), & added non-functional (for the time-being) refresh button.]

- `web/details.html` [Created initial template (Title, Image, Category, Ingredients, & Instructions) for current visual use while supabase is disconnected.]

- `web/details.html` [Initial styling for site visuals & layout feedback.]


## 12. Web-Supabase Setup (Mohamed)
The following four files were added:
- `web/config.js` [Added supabase url and anon for config setup.]

- `web/details.js` [Added a function called "loadDetails()" which as the name suggests, populates the details page from the supabase.]

- `web/index.js` [Added a function called "loadRecipes()" which functions in a similar capacity to "loadDetails()".]

- `web/script.js` [Added logic to update the year span in the footer. Added a function called "textToList(text)" which parses text by using [] to tell when to separate, and then populates an ordered list with these segments.]

The following four files were modified:
- `web/styles.css` [Misc changes... Most notably, decreased noticeable spacing between H1 header ("Recipe Book") and the next text by making a few changes to padding and margin values.]

- `web/details.html` [Removed initial placeholder template.]

- `web/index.html` [Removed initial placeholder template.]

- `web/README.md` [Changes in this file made as seen by the added sections...]

## 13. Android - Skeleton
Adds the app skeleton and home page as described, along with some further items:
- DetailsScreen.kt [connects to the Supabase to give information on the selected recipe]
- MainActivity.kt [necessary to facilitate the viewModel]
- ShowcaseApi.kt, ShowcaseItem.kt, ShowcaseRepository.kt, ShowcaseViewModel.kt [provides API functionality and integration between the database and app]

## 14. Android - Completed Views
Adds the remaining missing functionality to visit each recipe from HomePage.kt, and have it open in DetailsScreen.kt
- HomePage.kt [shows all available recipes and buttons to view further information about each of them from the DetailsScreen.kt]
- DetailsScreen.kt [gets the passed through ID value of the selected recipe, and pulls it from the Supabase]
