package edu.lemoyne.recipebook

import androidx.activity.compose.BackHandler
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
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.fromColorLong
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.sp
import coil.compose.AsyncImage

@Composable
fun DetailsScreen(
    state: ShowcaseUiState,
    onBack: () -> Unit,
    onRefresh: () -> Unit,
    recipeId: Int?,
    modifier: Modifier = Modifier
) {
    LaunchedEffect(Unit) {
        onRefresh()
    }


    BackHandler { onBack() }
    Column(modifier = modifier.fillMaxSize().padding(24.dp)) {
        Button(onClick = onBack) { Text("Back") }
//        Button(onClick = onRefresh) { Text("Refresh") }

        when(state) {
            ShowcaseUiState.Loading -> Text("Loading from Supabase...")
            is ShowcaseUiState.Error -> Column {
                Text("Could not load: " + state.message)
            }
            is ShowcaseUiState.Success -> LazyColumn(
                modifier = modifier.weight(1f),
            ) {
                if (recipeId != null) {
                    items(state.items.filter { it.id == recipeId }) { item ->
                        Column {
                            AsyncImage(
                                model = item.imageUrl,
                                contentDescription = "A hand-drawn smiley face.",
                                contentScale = ContentScale.Crop,
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .height(180.dp)
                            )

                            Spacer(modifier = Modifier.height(12.dp))
                            Text(
                                text = item.title,
                                fontSize = 32.sp,
                                fontWeight = FontWeight.ExtraBold,
                                lineHeight = 36.sp
                            )
                            Text(
                                text = item.category,
                                fontSize = 18.sp,
                                fontStyle = FontStyle.Italic)

                            Spacer(modifier = Modifier.height(32.dp))
                            Text(
                                text = "About This Dish",
                                fontSize = 20.sp,
                                fontWeight = FontWeight.SemiBold
                                )
                            Text(
                                text = item.description
                            )

                            Spacer(modifier = Modifier.height(16.dp))
                            Text(
                                text = "Prep time: " + "${item.prepTimeMinutes}" + " minutes",
                                fontWeight = FontWeight.SemiBold
                            )
                            Text(
                                text = "Cook time: " + "${item.cookTimeMinutes}" + " minutes",
                                fontWeight = FontWeight.SemiBold
                            )
                            Text(
                                text = "Serves " + "${item.servings}" + ".",
                                fontWeight = FontWeight.SemiBold
                            )

                            Spacer(modifier = Modifier.height(16.dp))
                            Text(
                                text = "Ingredients",
                                fontSize = 20.sp,
                                fontWeight = FontWeight.SemiBold
                            )
                            //NOTE: LLM-assisted formatting to avoid breaking changes in the supabase for the web page
                            val cleanedIngredients = item.ingredients
                                .lines() // To split the string among lines, as they are in the supabase
                                .joinToString("\n") { line ->
                                    val cleaned = line.trim().removeSurrounding("[","]")
                                    "• $cleaned"
                                }
                            Text(
                                text = cleanedIngredients,
                                lineHeight = 28.sp
                            )

                            Spacer(modifier = Modifier.height(16.dp))
                            Text(
                                text = "Instructions",
                                fontSize = 20.sp,
                                fontWeight = FontWeight.SemiBold
                            )
                            //NOTE: LLM-assisted formatting to avoid breaking changes in the supabase for the web page
                            val cleanedInstructions = item.ingredients
                                .lines() // To split the string among lines, as they are in the supabase
                                .joinToString("\n") { line ->
                                    val cleaned = line.trim().removeSurrounding("[","]")
                                    "• $cleaned"
                                }
                            Text(
                                text = cleanedInstructions,
                                lineHeight = 28.sp
                            )
                        }
                    }
                }
            }
        }
    }
}