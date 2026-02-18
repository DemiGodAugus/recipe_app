FactoryBot.define do
  factory :category do
    sequence(:name) { |n| "#{Faker::Food.ethnic_category} #{n}" }
    sequence(:slug) { |n| "category-#{n}" }
  end
end
