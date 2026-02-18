FactoryBot.define do
  factory :recipe do
    association :category

    title { Faker::Food.dish }
    description { Faker::Food.description }
    ingredients do
      Array.new(rand(5..10)) { "- #{Faker::Food.ingredient}" }.join("\n")
    end
    instructions do
      Array.new(rand(3..6)).each_with_index.map { |_, idx| "#{idx + 1}. #{Faker::Food.measurement}" }.join("\n")
    end
    cuisine { Recipe::CUISINES.sample }
    meal_type { Recipe::MEAL_TYPES.sample }
    prep_minutes { rand(5..35) }
    cook_minutes { rand(10..90) }
    servings { rand(1..8) }
    source_url { "https://example.com/recipes/#{Faker::Internet.slug}" }

    transient do
      tags_count { rand(1..4) }
    end

    after(:create) do |recipe, evaluator|
      tags = create_list(:tag, evaluator.tags_count)
      recipe.tags << tags
    end
  end
end
