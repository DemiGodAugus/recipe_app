FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example.com" }
    password { "Password123!" }
    password_confirmation { "Password123!" }
    admin { false }

    trait :admin do
      admin { true }
      sequence(:email) { |n| "admin#{n}@example.com" }
    end
  end
end
