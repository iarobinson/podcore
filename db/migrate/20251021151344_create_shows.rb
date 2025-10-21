class CreateShows < ActiveRecord::Migration[8.0]
  def change
    create_table :shows do |t|
      t.string :title
      t.string :host
      t.string :website
      t.string :category
      t.text :description
      t.string :subtitle
      t.string :feed_url
      t.string :category_one
      t.string :category_two
      t.string :category_three
      t.string :itunes_contact_email
      t.string :slug
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
    add_index :shows, :slug, unique: true
  end
end
