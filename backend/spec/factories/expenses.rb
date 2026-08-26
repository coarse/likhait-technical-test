FactoryBot.define do
  factory :expense do
    description { "Sample Expense" }
    amount { 10.00 }
    date { Date.today }
    association :category

    trait :past_date do
      date { 1.day.ago }
    end

    trait :future_date do
      date { 1.day.from_now }
    end
  end
end
