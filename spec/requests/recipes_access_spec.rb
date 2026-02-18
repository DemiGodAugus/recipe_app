require 'rails_helper'

RSpec.describe 'Recipes access', type: :request do
  let!(:category) { Category.create!(name: "Dinner #{SecureRandom.hex(4)}", slug: "dinner-#{SecureRandom.hex(4)}") }
  let!(:recipe) do
    Recipe.create!(
      title: 'Simple Rice',
      description: 'Basic rice',
      ingredients: "Rice\nWater",
      instructions: "Rinse\nBoil",
      cuisine: 'American',
      meal_type: 'Dinner',
      servings: 2,
      category: category
    )
  end

  it 'allows public access to index' do
    get recipes_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include('Simple Rice')
  end

  it 'redirects guest users from new recipe page' do
    get new_recipe_path

    expect(response).to redirect_to(new_user_session_path)
  end

  it 'blocks non-admin users from new recipe page' do
    user = User.create!(email: 'user@example.com', password: 'Password123!', password_confirmation: 'Password123!', admin: false)
    sign_in user

    get new_recipe_path

    expect(response).to redirect_to(recipes_path)
    follow_redirect!
    expect(response.body).to include('Admin access required')
  end

  it 'allows admin users to reach new recipe page' do
    admin = User.create!(email: 'admin@example.com', password: 'Password123!', password_confirmation: 'Password123!', admin: true)
    sign_in admin

    get new_recipe_path

    expect(response).to have_http_status(:ok)
  end
end
