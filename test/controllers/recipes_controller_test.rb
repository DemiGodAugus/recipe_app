require "test_helper"

class RecipesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @recipe = recipes(:one)
    @category = categories(:one)
    @admin = User.create!(
      email: "admin@example.com",
      password: "Password123!",
      password_confirmation: "Password123!",
      admin: true
    )
  end

  test "should get index" do
    get recipes_url
    assert_response :success
  end

  test "should get show" do
    get recipe_url(@recipe)
    assert_response :success
  end

  test "should redirect new when not signed in" do
    get new_recipe_url
    assert_redirected_to new_user_session_url
  end

  test "should get new when admin signed in" do
    sign_in @admin
    get new_recipe_url
    assert_response :success
  end

  test "should create recipe" do
    sign_in @admin

    assert_difference("Recipe.count", 1) do
      post recipes_url, params: {
        recipe: {
          title: "New Recipe",
          description: "desc",
          ingredients: "ing1\ning2",
          instructions: "step1\nstep2",
          cuisine: "American",
          meal_type: "Dinner",
          servings: 2,
          prep_minutes: 10,
          cook_minutes: 15,
          category_id: @category.id
        }
      }
    end

    assert_redirected_to recipe_url(Recipe.order(:created_at).last)
  end

  test "should get edit" do
    sign_in @admin
    get edit_recipe_url(@recipe)
    assert_response :success
  end

  test "should update recipe" do
    sign_in @admin

    patch recipe_url(@recipe), params: {
      recipe: {
        title: "Updated title"
      }
    }

    assert_redirected_to recipe_url(@recipe)
    assert_equal "Updated title", @recipe.reload.title
  end

  test "should destroy recipe" do
    sign_in @admin

    assert_difference("Recipe.count", -1) do
      delete recipe_url(@recipe)
    end

    assert_redirected_to recipes_url
  end
end
