require 'rails_helper'

RSpec.describe Expense, type: :model do
  describe "date validation" do
    it "is valid with today's date" do
      expense = build(:expense, date: Date.today)
      expect(expense).to be_valid
    end

    it "is valid with a past date" do
      expense = build(:expense, :past_date)
      expect(expense).to be_valid
    end

    it "is invalid with a future date" do
      expense = build(:expense, :future_date)
      expect(expense).to be_invalid
    end

    it "returns a helpful error for future dates" do
      expense = build(:expense, :future_date)
      expense.valid?
      expect(expense.errors[:date]).to include("must be today or earlier")
    end
  end
end
