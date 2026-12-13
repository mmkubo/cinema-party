class Public::WatchPlansController < Public::ApplicationController
  def create
    movie = Movie.find(params[:movie_id])

    Current.user.watch_plans.find_or_create_by(
      movie: movie,
      watch_date: watch_plan_params[:watch_date]
    )

    redirect_to movie_path(movie)
  end

  def destroy
    movie = Movie.find(params[:movie_id])

    watch_plan = Current.user.watch_plans.find_by(
      movie: movie,
      watch_date: watch_plan_params[:watch_date]
    )

    watch_plan&.destroy

    redirect_back fallback_location: movie_path(movie)
  end

  private

  def watch_plan_params
    params.require(:watch_plan).permit(:watch_date)
  end
end