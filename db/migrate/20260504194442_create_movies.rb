class CreateMovies < ActiveRecord::Migration[8.1]
  def change
    create_table :movies do |t|
      t.string :title
      t.string :rating
      t.text :description
      t.date :date

      t.timestamps
    end
  end
end
