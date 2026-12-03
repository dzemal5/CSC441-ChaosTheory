const recipeGrid = document.querySelector("#recipe-grid");
const recipeStatus = document.querySelector("#recipe-status");
const recipeCount = document.querySelector("#recipe-count");
const refreshButton = document.querySelector("#recipe-refresh");
async function loadRecipes() {
    if (!recipeGrid || !recipeStatus) return;
    recipeStatus.textContent = "Loading from Supabase...";
    recipeGrid.replaceChildren();
    if (recipeCount) recipeCount.textContent = "";
    try {
        const url = SHOWCASE_CONFIG.url +
            "/rest/v1/Recipes" + "?order=id.desc";
        const response = await fetch(url, {
            headers: { apikey: SHOWCASE_CONFIG.key }
        });
        if (!response.ok) throw new Error("HTTP " + response.status);
        const recipes = await response.json();
        for (const recipe of recipes) {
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
            body.className = "recipe-body";
            const title = document.createElement("h3");
            title.textContent = recipe.title;
            const category = document.createElement("small");
            category.textContent = recipe.category;
            const description = document.createElement("p");
            description.textContent = recipe.description;
            const view = document.createElement("a");
            view.href = "./details.html?id=" + encodeURIComponent(recipe.id);
            view.textContent = "View details";
            body.append(title, category, description, view);
            card.appendChild(body);
            recipeGrid.appendChild(card);
        }
        recipeStatus.textContent = recipes.length ? "Loaded successfully." : "No items yet.";
        if (recipeCount) recipeCount.textContent = recipes.length + " items";
    } catch (error) {
        recipeStatus.textContent = "Could not load the items. Check the Console.";
        console.error("Showcase API error:", error);
    }
}
if (recipeGrid && recipeStatus) loadRecipes();
if (refreshButton) refreshButton.addEventListener("click", loadRecipes);