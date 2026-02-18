class CreateRecipeTaggings < ActiveRecord::Migration[8.1]
  def change
    create_table :recipe_taggings do |t|
      t.references :recipe, null: false, foreign_key: true
      t.references :tag, null: false, foreign_key: true

      t.timestamps
    end

    add_index :recipe_taggings, [ :recipe_id, :tag_id ], unique: true
  end
end
