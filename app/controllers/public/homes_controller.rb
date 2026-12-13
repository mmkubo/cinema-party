class Public::HomesController < Public::ApplicationController
  allow_unauthenticated_access
  before_action :resume_session, only: :lobby

  def top
  end

  def lobby
    @today_counts = WatchPlan.where(watch_date: Date.current)
                            .group(:movie_id)
                            .count

    @upcoming_counts = WatchPlan.where("watch_date > ?", Date.current)
                                .group(:movie_id)
                                .distinct
                                .count(:user_id)

    today_movie_ids = @today_counts
                        .sort_by { |_, count| -count }
                        .first(6)
                        .map(&:first)

    upcoming_movie_ids = @upcoming_counts
                          .sort_by { |_, count| -count }
                          .first(6)
                          .map(&:first)

    today_movies_by_id = Movie.where(id: today_movie_ids).index_by(&:id)
    upcoming_movies_by_id = Movie.where(id: upcoming_movie_ids).index_by(&:id)

    @today_movies = today_movie_ids.filter_map { |id| today_movies_by_id[id] }
    @upcoming_movies = upcoming_movie_ids.filter_map { |id| upcoming_movies_by_id[id] }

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
