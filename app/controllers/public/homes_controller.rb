class Public::HomesController < Public::ApplicationController
  allow_unauthenticated_access
  before_action :resume_session, only: :lobby

  def top
  end

  def lobby
    @today_counts = WatchPlan.where(watch_date: Date.current)
                             .group(:movie_id).count

    @tomorrow_counts = WatchPlan.where(watch_date: Date.tomorrow)
                                .group(:movie_id).count

    @today_movies = Movie.where(id: @today_counts.keys)
    @tomorrow_movies = Movie.where(id: @tomorrow_counts.keys)

    if Current.user
      @lobby_shouts = Shout.where(user_id: Current.user.following_ids)
    else
      @lobby_shouts = Shout.all
    end

    @lobby_shouts = @lobby_shouts.includes(:user, :movie)
                                 .order(created_at: :desc)
                                 .limit(6)
  end
end
