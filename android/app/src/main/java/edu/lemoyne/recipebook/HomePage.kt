package edu.lemoyne.recipebook

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import coil.compose.AsyncImage

@Composable
fun HomePage(showcaseUiState: ShowcaseUiState, onRefresh: () -> Unit, modifier: Modifier = Modifier) {

    var currentScreen by rememberSaveable { mutableStateOf("home")}
    var currentRecipe by rememberSaveable { mutableStateOf<Int?>(null) }

    when (currentScreen) {
        "home" -> HomeScreen(
            state = showcaseUiState,
            onDetails = { recipe ->
                currentRecipe = recipe
                currentScreen = "details"
                        },
            onRefresh = onRefresh
        )
        "details" -> DetailsScreen(
            state = showcaseUiState,
            onBack = {currentScreen = "home"},
            onRefresh = onRefresh,
            recipeId = currentRecipe,
            modifier = modifier
        )
    }
}

@Composable
fun HomeScreen(
    state: ShowcaseUiState,
    onDetails: (Int) -> Unit,
    onRefresh: () -> Unit,
    modifier: Modifier = Modifier
) {
    LaunchedEffect(Unit) {
        onRefresh()
    }

    Column(
        modifier = modifier
            .fillMaxSize()
            .padding(24.dp)
    ) {
        Spacer(modifier = Modifier.height(50.dp))

        // "Recipes" heading
        Text(
            text = "Recipes",
            fontSize = 32.sp,
            fontWeight = FontWeight.Bold
        )
        Spacer(modifier = Modifier.height(8.dp))
        Text(
            text = "A collection of recipe cards with explorable recipe details and information."
        )

        Spacer(modifier = Modifier.height(32.dp))

//        Button(onClick = onDetails) {
//            Text(text = "Details")
//        }

        when(state) {
            ShowcaseUiState.Loading -> Text("Loading from Supabase...")
            is ShowcaseUiState.Error -> Column {
                Text("Could not load: " + state.message)
            }
            is ShowcaseUiState.Success -> LazyColumn(
                modifier = modifier.weight(1f),
                verticalArrangement = Arrangement.spacedBy(12.dp)
            ) {
                items(state.items) { item ->
                    Column(Modifier.padding(8.dp)) {
                        AsyncImage(
                            model = item.imageUrl,
                            contentDescription = "A hand-drawn smiley face.",
                            contentScale = ContentScale.Crop,
                            modifier = Modifier
                                .fillMaxWidth()
                                .height(180.dp)
                        )
                        Spacer(modifier = Modifier.height(6.dp))
                        Text(
                            text = item.title,
                            fontSize = 20.sp,
                            fontWeight = FontWeight.SemiBold)
                        Text(
                            text = item.category,
                            fontSize = 14.sp,
                            fontStyle = FontStyle.Italic)
                        Text(item.description)

                        Button(onClick = { onDetails(item.id) }) {
                            Text(text = "View Recipe")
                        }
                    }
                }
            }
        }
    }
}