class CreateRecipes < ActiveRecord::Migration[8.1]
  def change
    create_table :recipes do |t|
      t.string :title, null: false
      t.text :description
      t.text :ingredients, null: false
      t.text :instructions, null: false
      t.string :cuisine, null: false
      t.string :meal_type, null: false
      t.integer :prep_minutes
      t.integer :cook_minutes
      t.integer :servings, null: false, default: 1
      t.string :source_url
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end

    add_index :recipes, :title
    add_index :recipes, :cuisine
    add_index :recipes, :meal_type
  end
end
