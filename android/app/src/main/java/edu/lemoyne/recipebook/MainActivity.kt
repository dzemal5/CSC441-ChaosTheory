package edu.lemoyne.recipebook

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.viewModels
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.tooling.preview.Preview
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import edu.lemoyne.recipebook.ui.theme.FinalSkeletonTheme

class MainActivity : ComponentActivity() {

    private val showcaseViewModel: ShowcaseViewModel by viewModels()


    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            val showcaseState by showcaseViewModel.state.collectAsStateWithLifecycle()
            // TODO: references the ShowcaseViewModel class which doesn't exist in this repo yet!
            showcaseViewModel
            FinalSkeletonTheme {
                Scaffold(modifier = Modifier.fillMaxSize()) { innerPadding ->
                    HomePage(showcaseUiState = showcaseState, onRefresh = {showcaseViewModel.refresh()}, modifier = Modifier.padding(innerPadding))
                }
            }
        }
    }
}

@Composable
fun Greeting(name: String, modifier: Modifier = Modifier) {
    Text(
        text = "Hello $name!",
        modifier = modifier
    )
}

@Preview(showBackground = true)
@Composable
fun GreetingPreview() {
    FinalSkeletonTheme {
        Greeting("Android")
    }
}