require 'rails_helper'

RSpec.describe Category, type: :model do
  describe 'validations' do
    it 'is valid with a name and icon' do
      expect(build(:category, name: 'Food', icon: '🍔')).to be_valid
    end

    it 'is invalid without a name' do
      expect(build(:category, name: nil)).not_to be_valid
    end

    it 'is invalid with an empty name' do
      expect(build(:category, name: '')).not_to be_valid
    end

    it 'is invalid with a duplicate name (case-insensitive)' do
      create(:category, name: 'Food', icon: "🍔")
      expect(build(:category, name: 'food')).not_to be_valid
      expect(build(:category, name: 'FOOD')).not_to be_valid
    end

    it 'is invalid without an icon' do
      expect(build(:category, icon: nil)).not_to be_valid
    end

    it 'is invalid with an empty string for icon' do
      expect(build(:category, icon: '')).not_to be_valid
    end
  end
end
