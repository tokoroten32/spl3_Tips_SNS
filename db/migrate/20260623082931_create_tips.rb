class CreateTips < ActiveRecord::Migration[8.1]
  def change
    create_table :tips do |t|
      t.string :title
      t.text :content
      t.string :rule
      t.string :weapon_category

      t.timestamps
    end
  end
end
