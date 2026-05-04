class RenameDateToReleaseDateInMovies < ActiveRecord::Migration[7.0]
  def change
    rename_column :movies, :date, :release_date
  end
end