class AddIconToCategories < ActiveRecord::Migration[7.2]
  class Category < ActiveRecord::Base
  end

  ICON_MAPPING = {
    "Food"            => "🍔",
    "Transportation"  => "🚗",
    "Entertainment"   => "🎬",
    "Shopping"        => "🛍️",
    "Bills"           => "📄",
    "Healthcare"      => "🏥",
    "Education"       => "📚",
    "Travel"          => "✈️",
    "Personal"        => "🙇",
    "Other"           => "📦"
  }.freeze

  def up
    add_column :categories, :icon, :string, limit: 16 unless column_exists?(:categories, :icon)

    ICON_MAPPING.each do |name, icon|
      Category.where(name: name, icon: nil).update_all(icon: icon)
    end
    Category.where(icon: nil).update_all(icon: "📦")
  end

  def down
    remove_column :categories, :icon
  end
end
