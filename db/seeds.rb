category_names = [
  "Breakfast",
  "Lunch",
  "Dinner",
  "Appetizer",
  "Side Dish",
  "Soup",
  "Salad",
  "Snack",
  "Dessert",
  "Drink"
]

category_names.each do |name|
  Category.find_or_create_by!(slug: name.parameterize) do |category|
    category.name = name
  end
end

[ "diabetic friendly", "high protein", "low carb", "vegetarian", "vegan", "meal prep" ].each do |name|
  Tag.find_or_create_by!(name: name)
end

admin_email = ENV["ADMIN_EMAIL"]
admin_password = ENV["ADMIN_PASSWORD"]

if admin_email.present? && admin_password.present?
  admin = User.find_or_initialize_by(email: admin_email)
  admin.password = admin_password
  admin.password_confirmation = admin_password
  admin.admin = true
  admin.save!
end
