class AddScoreToMovies < ActiveRecord::Migration[8.1]
  def change
    add_column :movies, :score, :integer
  end
end
