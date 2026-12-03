const recipeDetails = document.querySelector("#recipe-details");
const recipeStatus = document.querySelector("#recipe-status");
const recipeCount = document.querySelector("#recipe-count");
const refreshButton = document.querySelector("#recipe-refresh");
async function loadDetails() {
    if (!recipeDetails || !recipeStatus) return;
    recipeStatus.textContent = "Loading from Supabase...";
    recipeDetails.replaceChildren();
    try {
        const params = new URLSearchParams(window.location.search);
        const recipeID = params.get("id");

        const url = SHOWCASE_CONFIG.url +
            "/rest/v1/Recipes?select=*&id=eq." + recipeID;
        const response = await fetch(url, {
            headers: { apikey: SHOWCASE_CONFIG.key }
        });
        if (!response.ok) throw new Error("HTTP " + response.status);
        const data = await response.json();
        const recipe = data[0]

        const card = document.createElement("article");
        card.className = "recipe-card";
        if (recipe.image_url && recipe.image_url.startsWith("https://")) {
            const photo = document.createElement("img");
            photo.className = "recipe-photo";
            photo.src = recipe.image_url;
            photo.alt = "Photo for " + recipe.title;
            photo.loading = "lazy";
            photo.addEventListener("error", () => photo.remove());
            card.appendChild(photo);
        }
        const body = document.createElement("div");
        body.className = "details-body";
        const title = document.createElement("h2");
        title.textContent = recipe.title;
        const category = document.createElement("small");
        category.textContent = recipe.category;


        const aboutHeader = document.createElement("h3");
        aboutHeader.textContent = "About this dish:";
        const about = document.createElement("p");
        about.textContent = recipe.description + "\n This recipes makes " + recipe.servings + " servings, and takes " + recipe.prep_time_minutes + " minutes prep time & " + recipe.cook_time_minutes + " minutes cook time.";

        const ingredientsHeader = document.createElement("h3");
        ingredientsHeader.textContent = "Ingredients:"
        const ingredients = textToList(recipe.ingredients);

        const instructionsHeader = document.createElement("h3");
        instructionsHeader.textContent = "Step by Step Guide:";
        const instructions = textToList(recipe.instructions);

        card.appendChild(body);
        recipeDetails.appendChild(card);
        body.append(title, category, aboutHeader, about, ingredientsHeader, ingredients, instructionsHeader, instructions);

        recipeStatus.textContent = data.length ? "Loaded successfully." : "No details yet.";

    } catch (error) {
        recipeStatus.textContent = "Could not load the items. Check the Console.";
        console.error("Showcase API error:", error);
    }
}
if (recipeDetails && recipeStatus) loadDetails();
if (refreshButton) refreshButton.addEventListener("click", loadDetails);