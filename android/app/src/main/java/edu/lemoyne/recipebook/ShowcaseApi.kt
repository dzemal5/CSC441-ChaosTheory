package edu.lemoyne.recipebook

import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory
import retrofit2.http.GET
import retrofit2.http.Header

interface ShowcaseApi {
    @GET("/rest/v1/Recipes")
    suspend fun getShowcaseItems(
        @Header("apikey") apiKey: String
    ): List<ShowcaseItem>
}

object ShowcaseService {
    const val API_KEY = "sb_publishable_dI8cij0CfPnVrjDYssuQlA_na2Typig"
    const val BASE_URL = "https://zxnzkcqpwuvdjmlqktbn.supabase.co"

    val api: ShowcaseApi = Retrofit.Builder()
        .baseUrl(BASE_URL)
        .addConverterFactory(GsonConverterFactory.create())
        .build()
        .create(ShowcaseApi::class.java)
}