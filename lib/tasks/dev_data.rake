namespace :dev_data do
  desc "Create development sample data: admin, categories, tags, and recipes"
  task seed_recipes: :environment do
    unless Rails.env.development?
      abort("This task is development-only. Current environment: #{Rails.env}")
    end

    require "faker"
    require "factory_bot_rails"

    recipe_count = ENV.fetch("COUNT", 24).to_i
    admin_email = ENV.fetch("ADMIN_EMAIL", "admin@example.com")
    admin_password = ENV.fetch("ADMIN_PASSWORD", "Password123!")

    admin = User.find_or_initialize_by(email: admin_email)
    admin.password = admin_password
    admin.password_confirmation = admin_password
    admin.admin = true
    admin.save!

    default_categories = [
      "Breakfast", "Lunch", "Dinner", "Appetizer", "Soup", "Salad", "Snack", "Dessert"
    ]

    default_categories.each do |name|
      Category.find_or_create_by!(slug: name.parameterize) { |category| category.name = name }
    end

    default_tags = [ "diabetic friendly", "high protein", "low carb", "meal prep", "quick weeknight" ]
    default_tags.each { |name| Tag.find_or_create_by!(name: name) }

    created = FactoryBot.create_list(:recipe, recipe_count)

    puts "Created admin user: #{admin.email}"
    puts "Created #{created.size} recipes"
    puts "Totals => Categories: #{Category.count}, Tags: #{Tag.count}, Recipes: #{Recipe.count}"
  end
end
