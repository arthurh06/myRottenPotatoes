class MoviesController < ApplicationController

  def index
    @all_ratings = Movie::RATINGS

    if params[:ratings].nil?
      params[:ratings] = Hash[@all_ratings.map { |r| [r, 1] }]
    end

    @selected_ratings = params[:ratings].keys

    @movies = Movie.where(rating: @selected_ratings)

    if params[:sort] == 'title'
      @movies = @movies.order(:title)
    elsif params[:sort] == 'release_date'
      @movies = @movies.order(:release_date)
    end
  end

  def show
    @movie = Movie.find(params[:id])
  end
  
  def new
    @movie = Movie.new
  end

  def create
    @movie = Movie.new(movie_params)
    if @movie.save
      redirect_to movies_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @movie = Movie.find(params[:id])
  end

  def update
    @movie = Movie.find(params[:id])
    if @movie.update(movie_params)
      redirect_to movies_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @movie = Movie.find(params[:id])
    @movie.destroy
    redirect_to movies_path
  end

  def search_tmdb
    flash[:notice] = "Movie not found"
    redirect_to movies_path
  end

  private

  def movie_params
    params.require(:movie).permit(:title, :rating, :description, :release_date, :score)
  end

end