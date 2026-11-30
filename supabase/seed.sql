-- Chaos Theory Recipe Book: ten sample records from the team's API export.
-- Category and description whitespace normalized to match the subsequent cleanup.
-- Run schema.sql first. Existing recipe IDs are left unchanged.
-- Image URLs point to the team's existing public recipe-images bucket.
BEGIN;
SET LOCAL standard_conforming_strings = on;

INSERT INTO public."Recipes" (
    id, created_at, title, category, description, ingredients, instructions, image_url, prep_time_minutes, cook_time_minutes, servings
) VALUES
    (1, '2026-11-23T22:46:08.866739+00:00', 'Jammy Eggs & Smoked Salmon on Sourdough', 'Breakfast', 'Toasted sourdough topped with cream cheese, smoked salmon, soft-boiled jammy eggs, and fresh dill.', '2 large eggs
2 slices sourdough bread
4 oz smoked salmon
2 tbsp cream cheese
1 tbsp fresh dill
1 tsp lemon juice
1 tbsp capers
Salt and black pepper to taste', '1. Bring a pot of water to a boil.
2. Gently lower the eggs into the water and cook for 7 minutes.
3. Transfer the eggs into an ice bath, then peel and slice them in half.
4. Toast the sourdough until golden and crispy.
5. Spread cream cheese evenly over each slice.
6. Top with smoked salmon and the halved eggs.
7. Garnish with fresh dill, capers, lemon juice, salt, and black pepper.
8. Serve immediately.', 'https://zxnzkcqpwuvdjmlqktbn.supabase.co/storage/v1/object/public/recipe-images/salmon-egg-toast.jpg', 5, 7, 2),
    (2, '2026-11-23T22:48:14.188945+00:00', 'Turkey Sausage & Hash Brown Skillet', 'Breakfast', 'A hearty breakfast skillet with turkey sausage, crispy hash browns, scrambled eggs, bell peppers, onions, and melted cheddar cheese.', '1 lb ground turkey breakfast sausage
3 cups frozen shredded hash browns
4 large eggs
1 bell pepper, diced
1/2 yellow onion, diced
1 cup shredded cheddar cheese
2 tbsp olive oil
1/2 tsp garlic powder
1/2 tsp paprika
Salt and black pepper to taste
2 tbsp chopped green onions', '1. Heat 1 tablespoon of olive oil in a large skillet over medium-high heat.
2. Cook the turkey sausage, breaking it apart until browned and cooked to 165°F. Remove and set aside.
3. Add the remaining olive oil, bell pepper, onion, and hash browns.
4. Season with garlic powder, paprika, salt, and pepper. Cook until golden and crispy.
5. Return the cooked sausage to the skillet.
6. Beat the eggs, pour them into the skillet, and stir until fully cooked.
7. Sprinkle cheddar cheese over the mixture and cover until melted.
8. Garnish with chopped green onions and serve warm.', 'https://zxnzkcqpwuvdjmlqktbn.supabase.co/storage/v1/object/public/recipe-images/turkey-sausage-skillet.jpg', 10, 20, 4),
    (3, '2026-11-23T22:51:25.705638+00:00', 'Crispy Baked Chicken Birria Tacos', 'Lunch', 'Crispy oven-baked corn tortillas filled with tender shredded chicken, rich birria-style chili sauce, and melted Oaxaca cheese, served with consommé for dipping.', '1 1/2 lbs boneless, skinless chicken thighs
8 corn tortillas
2 dried guajillo chiles
1 dried ancho chile
2 cups chicken broth
2 Roma tomatoes
1/2 white onion
3 cloves garlic
1 chipotle pepper in adobo sauce
1 tsp ground cumin
1 tsp Mexican oregano
1/2 tsp smoked paprika
1 tbsp apple cider vinegar
2 cups shredded Oaxaca or mozzarella cheese
2 tbsp vegetable oil
1/4 cup chopped fresh cilantro
1 lime, cut into wedges
Salt and black pepper to taste', '1. Preheat the oven to 425°F (220°C).
2. Remove the stems and seeds from the dried chiles and soak them in hot water for 10 minutes.
3. Blend the softened chiles, tomatoes, onion, garlic, chipotle pepper, chicken broth, vinegar, and seasonings until smooth.
4. Place the chicken thighs and blended sauce in a pot. Cover and simmer for 25–30 minutes, until the chicken reaches at least 165°F internally and is tender.
5. Remove and shred the chicken, then mix it with some of the sauce. Reserve the remaining consommé for dipping.
6. Lightly coat the tortillas with the birria sauce and arrange them on an oiled baking sheet.
7. Fill each tortilla with shredded chicken and cheese, then fold it in half.
8. Brush the tortillas lightly with oil and bake for 12–15 minutes, flipping halfway through, until crispy.
9. Garnish with fresh cilantro and serve with lime wedges and warm consommé.', 'https://zxnzkcqpwuvdjmlqktbn.supabase.co/storage/v1/object/public/recipe-images/chicken-birria-tacos.jpg', 20, 45, 4),
    (4, '2026-11-23T22:55:19.250513+00:00', 'Pan-Seared Salmon Burgers', 'Lunch', 'Golden, pan-seared salmon patties seasoned with fresh dill, garlic, and lemon, served on toasted brioche buns with lettuce, red onion, and homemade lemon-dill sauce.', '1 1/2 lbs fresh skinless salmon
1/2 cup panko breadcrumbs
1 large egg
2 tbsp Dijon mustard
2 cloves garlic, minced
2 tbsp fresh dill, chopped
1 tbsp lemon juice
1 tsp lemon zest
1/2 tsp smoked paprika
1/2 tsp salt
1/2 tsp black pepper
2 tbsp olive oil
4 brioche burger buns
4 lettuce leaves
1/2 red onion, thinly sliced
1/3 cup mayonnaise
1 tbsp lemon juice (for sauce)
1 tbsp fresh dill (for sauce)', '1. Finely chop the salmon into small pieces.
2. Combine the salmon, breadcrumbs, egg, Dijon mustard, garlic, dill, lemon juice, lemon zest, paprika, salt, and pepper in a mixing bowl.
3. Divide the mixture into four equal portions and shape them into burger patties.
4. Prepare the sauce by mixing mayonnaise, lemon juice, and fresh dill in a small bowl.
5. Heat olive oil in a large skillet over medium-high heat.
6. Cook the salmon patties for 4–5 minutes per side until golden brown and the internal temperature reaches 145°F.
7. Lightly toast the brioche buns.
8. Spread the lemon-dill sauce onto each bun and add lettuce, a salmon patty, and sliced red onion.
9. Serve immediately with your favorite side.', 'https://zxnzkcqpwuvdjmlqktbn.supabase.co/storage/v1/object/public/recipe-images/salmon-burgers.jpg', 20, 10, 4),
    (5, '2026-11-23T22:58:48.645377+00:00', 'Meatball, Kale & Chickpea Tomato Soup', 'Dinner', 'A hearty tomato-based soup featuring homemade Italian meatballs, tender chickpeas, fresh kale, garlic, and aromatic herbs, finished with grated Parmesan cheese.', '1 lb ground beef
1/2 cup Italian breadcrumbs
1 large egg
1/4 cup grated Parmesan cheese
4 cloves garlic, minced
1 medium yellow onion, diced
2 tbsp olive oil
2 tbsp tomato paste
1 can crushed tomatoes (28 oz)
1 can chickpeas (15 oz), drained and rinsed
4 cups chicken broth
3 cups chopped kale, stems removed
1 tsp dried oregano
1 tsp dried basil
1/2 tsp red pepper flakes
Salt and black pepper to taste
Freshly grated Parmesan for serving', '1. Combine ground beef, breadcrumbs, egg, Parmesan, half the minced garlic, salt, and pepper in a mixing bowl.
2. Shape the mixture into small, bite-sized meatballs.
3. Heat olive oil in a large soup pot over medium-high heat. Brown the meatballs on all sides, then remove and set aside.
4. Add the diced onion and remaining garlic to the pot. Sauté until softened and fragrant.
5. Stir in the tomato paste, oregano, basil, and red pepper flakes. Cook for 1 minute.
6. Add the crushed tomatoes, chicken broth, and chickpeas. Bring to a gentle boil.
7. Return the meatballs to the pot and reduce the heat. Simmer for 20 minutes or until the meatballs reach an internal temperature of 160°F.
8. Stir in the chopped kale and cook for another 5 minutes until tender.
9. Season with salt and black pepper to taste.
10. Serve hot with freshly grated Parmesan and crusty bread.', 'https://zxnzkcqpwuvdjmlqktbn.supabase.co/storage/v1/object/public/recipe-images/meatball-kale-soup.jpg', 20, 35, 6),
    (6, '2026-11-23T23:00:43.252301+00:00', 'Cast-Iron Steak & Crispy Garlic Herb Potatoes', 'Dinner', 'A juicy cast-iron seared steak served with crispy garlic herb potatoes, finished with butter, rosemary, and fresh parsley.', '1 lb steak (ribeye or sirloin)
1 lb baby potatoes, halved
2 tbsp olive oil
2 tbsp unsalted butter
3 cloves garlic, minced
1 tsp fresh rosemary, chopped
1 tsp fresh thyme, chopped
1 tbsp fresh parsley, chopped
1/2 tsp paprika
Salt to taste
Black pepper to taste', 'Preheat the oven to 425°F.
Toss the halved potatoes with 1 tablespoon olive oil, paprika, salt, and black pepper.
Spread the potatoes on a baking sheet and roast for 25 to 30 minutes, flipping halfway through, until golden and crispy.
Pat the steak dry and season both sides generously with salt and black pepper.
Heat a cast-iron skillet over medium-high heat with the remaining olive oil.
Sear the steak for 3 to 5 minutes per side, depending on thickness and desired doneness.
Add butter, garlic, rosemary, and thyme to the skillet and spoon the melted butter over the steak for 1 minute.
Remove the steak and let it rest for 5 to 10 minutes.
Toss the roasted potatoes with fresh parsley and serve alongside the sliced steak.', 'https://zxnzkcqpwuvdjmlqktbn.supabase.co/storage/v1/object/public/recipe-images/steak-potatoes.jpg', 15, 30, 2),
    (7, '2026-11-23T23:02:15.275551+00:00', 'Frico Friulano', 'Appetizer', 'A traditional northeastern Italian potato and Montasio cheese pancake with a golden, crispy crust and a soft, cheesy interior.', '1 lb Yukon Gold potatoes
10 oz Montasio cheese, grated
1 small yellow onion, thinly sliced
2 tbsp extra virgin olive oil
Salt to taste
Black pepper to taste', '1. Peel and coarsely grate the potatoes.
2. Heat 1 tablespoon of olive oil in a nonstick skillet over medium heat.
3. Add the sliced onion and cook until soft and translucent.
4. Add the grated potatoes, season with salt and black pepper, and cook for 10–15 minutes until tender, stirring occasionally.
5. Add the grated Montasio cheese and stir until melted and evenly combined with the potatoes.
6. Add the remaining olive oil and press the mixture into a flat, round pancake.
7. Cook for 5–7 minutes until the bottom develops a golden, crispy crust.
8. Carefully flip the frico using a large plate and cook the other side for another 5–7 minutes.
9. Transfer to a serving plate, allow it to rest briefly, and cut into wedges.
10. Serve warm.', 'https://zxnzkcqpwuvdjmlqktbn.supabase.co/storage/v1/object/public/recipe-images/frico-friulano.jpg', 15, 30, 4),
    (8, '2026-11-23T23:05:18.338092+00:00', 'Shrimp Summer Rolls', 'Appetizer', 'Fresh Vietnamese-style rice paper rolls filled with tender shrimp, rice vermicelli noodles, crisp vegetables, and fresh herbs, served with a creamy peanut dipping sauce.', '12 large shrimp, peeled and deveined
8 rice paper wrappers
4 oz rice vermicelli noodles
1 medium carrot, julienned
1 cucumber, julienned
1 avocado, thinly sliced
4 lettuce leaves
1/4 cup fresh mint leaves
1/4 cup fresh cilantro
1/4 cup creamy peanut butter
2 tbsp hoisin sauce
1 tbsp soy sauce
1 tbsp lime juice
2–3 tbsp warm water
1 tsp sriracha (optional)', '1. Bring a pot of water to a boil and cook the shrimp for 2–3 minutes until opaque and fully cooked.
2. Drain the shrimp, allow them to cool, and slice them in half lengthwise.
3. Prepare the rice vermicelli noodles according to the package instructions, then rinse under cold water and drain.
4. Slice the carrot, cucumber, and avocado into thin strips.
5. Dip a rice paper wrapper into warm water for a few seconds and place it on a clean, flat surface.
6. Place shrimp, lettuce, noodles, vegetables, mint, and cilantro in the center of the wrapper.
7. Fold the sides inward and roll tightly, being careful not to tear the rice paper.
8. Repeat with the remaining wrappers and fillings.
9. Mix peanut butter, hoisin sauce, soy sauce, lime juice, warm water, and optional sriracha until smooth.
10. Serve the summer rolls fresh with the peanut dipping sauce.', 'https://zxnzkcqpwuvdjmlqktbn.supabase.co/storage/v1/object/public/recipe-images/shrimp-summer-rolls.jpg', 25, 5, 4),
    (9, '2026-11-23T23:06:25.196965+00:00', 'Cherry Pie', 'Dessert', 'A classic homemade cherry pie filled with sweet and tart cherries, baked inside a buttery, flaky lattice crust until golden brown and bubbling.', '2 1/2 cups all-purpose flour
1 cup cold unsalted butter, cubed
1 tsp salt
1 tbsp granulated sugar
6–8 tbsp ice water
5 cups pitted tart cherries
1 cup granulated sugar
1/4 cup cornstarch
1 tbsp lemon juice
1 tsp vanilla extract
1/4 tsp almond extract
1 tbsp unsalted butter
1 large egg, beaten
1 tbsp coarse sugar', '1. Combine the flour, salt, and 1 tablespoon of sugar in a large mixing bowl.
2. Cut the cold butter into the flour until the mixture resembles coarse crumbs.
3. Gradually add ice water until the dough comes together.
4. Divide the dough into two discs, wrap, and refrigerate for at least 1 hour.
5. Preheat the oven to 425°F.
6. Combine the cherries, sugar, cornstarch, lemon juice, vanilla extract, and almond extract in a large bowl.
7. Roll out one dough disc and place it into a 9-inch pie dish.
8. Pour the cherry filling into the crust and dot with small pieces of butter.
9. Roll out the remaining dough, cut it into strips, and weave them into a lattice crust.
10. Seal the edges, brush the crust with beaten egg, and sprinkle with coarse sugar.
11. Bake for 20 minutes at 425°F, then reduce the temperature to 375°F and bake for another 35 minutes, until golden and bubbling.
12. Allow the pie to cool for at least 3 hours before slicing.
13. Serve with vanilla ice cream or whipped cream, if desired.', 'https://zxnzkcqpwuvdjmlqktbn.supabase.co/storage/v1/object/public/recipe-images/cherry-pie.jpg', 30, 55, 8),
    (10, '2026-11-23T23:08:01.830613+00:00', 'Cannoli', 'Dessert', 'A traditional Sicilian dessert featuring crispy, golden pastry shells filled with sweet, creamy ricotta and chocolate chips, finished with crushed pistachios and powdered sugar.', '2 cups all-purpose flour
2 tbsp granulated sugar
1/2 tsp ground cinnamon
1/4 tsp salt
2 tbsp unsalted butter
1 large egg yolk
1/2 cup Marsala wine
1 egg white, for sealing
Vegetable oil for frying
2 cups whole-milk ricotta cheese
3/4 cup powdered sugar
1 tsp vanilla extract
1/2 cup mini chocolate chips
1/4 cup crushed pistachios
Additional powdered sugar for dusting', '1. Drain the ricotta cheese in a fine-mesh strainer in the refrigerator overnight.
2. Combine the flour, granulated sugar, cinnamon, and salt in a mixing bowl.
3. Work the butter into the flour mixture, then add the egg yolk and Marsala wine.
4. Knead until a smooth dough forms. Cover and allow it to rest for 30 minutes.
5. Roll the dough out thinly and cut it into 4-inch circles.
6. Wrap each circle around a metal cannoli mold and seal the overlapping edges with egg white.
7. Heat vegetable oil to 350°F and fry the shells in batches for 1–2 minutes until golden and crispy.
8. Allow the shells to cool before carefully removing the metal molds.
9. Mix the drained ricotta, powdered sugar, vanilla extract, and mini chocolate chips until combined.
10. Transfer the ricotta filling into a piping bag and fill each shell from both ends just before serving.
11. Dip the ends into crushed pistachios and dust with powdered sugar.
12. Serve immediately to keep the shells crispy.', 'https://zxnzkcqpwuvdjmlqktbn.supabase.co/storage/v1/object/public/recipe-images/cannoli.jpg', 40, 20, 12)
ON CONFLICT (id) DO NOTHING;

-- Keep the identity sequence above the explicitly seeded IDs.
SELECT setval(pg_get_serial_sequence('public."Recipes"', 'id'),
              (SELECT MAX(id) FROM public."Recipes"), true);
COMMIT;
