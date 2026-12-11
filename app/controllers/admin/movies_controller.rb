class Admin::MoviesController < Admin::ApplicationController
  before_action :set_movie, only: [:show, :edit, :update, :destroy]

  def index
    @movies = Movie.order(created_at: :desc)
  end

  def show
  end

  def new
    @movie = Movie.new
  end

  def create
    @movie = Movie.new(movie_params)

    if @movie.save
      redirect_to admin_movie_path(@movie), notice: "映画を登録しました。"
    else
      render :new, status: 422
    end
  end

  def edit
  end

  def update
    if @movie.update(movie_params)
      redirect_to admin_movie_path(@movie), notice: "映画情報を更新しました。"
    else
      render :edit, status: 422
    end
  end

  def destroy
    if @movie.destroy
      redirect_to admin_movies_path,
          notice: "映画を削除しました。",
          status: :see_other
    else
      redirect_to admin_movie_path(@movie),
          alert: "映画を削除できませんでした。",
          status: :see_other
    end
  end

  private

  def set_movie
    @movie = Movie.find(params[:id])
  end

  def movie_params
    params.require(:movie).permit(:title, :plot_summary, :release_date, :director, :image)
  end
end