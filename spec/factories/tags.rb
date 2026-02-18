FactoryBot.define do
  factory :tag do
    sequence(:name) { |n| "#{Faker::Food.spice}-#{n}".downcase }
  end
end
