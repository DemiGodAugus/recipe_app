class RecipesController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :require_admin!, except: [ :index, :show ]
  before_action :set_recipe, only: [ :show, :edit, :update, :destroy ]
  before_action :set_collections, only: [ :index, :new, :create, :edit, :update ]

  def index
    @filters = filter_params

    @recipes = Recipe.includes(:category, :tags, images_attachments: :blob)
      .search(@filters[:query])
      .with_category(@filters[:category_id])
      .with_cuisine(@filters[:cuisine])
      .with_meal_type(@filters[:meal_type])
      .with_tag(@filters[:tag_id])

    @recipes = @recipes.merge(Recipe.apply_sort(@filters[:sort]))
  end

  def show; end

  def new
    @recipe = Recipe.new
  end

  def create
    @recipe = Recipe.new(recipe_params)

    if @recipe.save
      redirect_to @recipe, notice: "Recipe added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @recipe.update(recipe_params)
      redirect_to @recipe, notice: "Recipe updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @recipe.destroy!
    redirect_to recipes_path, notice: "Recipe deleted."
  end

  private

  def set_recipe
    @recipe = Recipe.find(params[:id])
  end

  def filter_params
    params.fetch(:filters, {}).permit(:query, :category_id, :cuisine, :meal_type, :tag_id, :sort)
      .to_h.symbolize_keys
      .reverse_merge(sort: "newest")
  end

  def set_collections
    @categories = Category.alphabetical
    @tags = Tag.alphabetical
    @sort_options = Recipe::SORT_OPTIONS.map { |value, label| [ label, value ] }
  end

  def recipe_params
    params.require(:recipe).permit(
      :title,
      :description,
      :ingredients,
      :instructions,
      :cuisine,
      :meal_type,
      :prep_minutes,
      :cook_minutes,
      :servings,
      :source_url,
      :category_id,
      :tag_list,
      images: []
    )
  end
end
