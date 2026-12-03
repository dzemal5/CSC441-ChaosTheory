package edu.lemoyne.recipebook

import com.google.gson.annotations.SerializedName


data class ShowcaseItem(

    @SerializedName("id") var id: Int,
    @SerializedName("created_at") var createdAt: String,
    @SerializedName("title") var title: String,
    @SerializedName("category") var category: String,
    @SerializedName("description") var description: String,
    @SerializedName("ingredients") var ingredients: String,
    @SerializedName("instructions") var instructions: String,
    @SerializedName("image_url") var imageUrl: String? = null,
    @SerializedName("prep_time_minutes") var prepTimeMinutes: Int,
    @SerializedName("cook_time_minutes") var cookTimeMinutes: Int,
    @SerializedName("servings") var servings: Int

)