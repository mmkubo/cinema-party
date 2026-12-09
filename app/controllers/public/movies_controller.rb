class Public::MoviesController < Public::ApplicationController
  # 映画詳細はゲストでも閲覧可能
  allow_unauthenticated_access

  def show
    @movie = Movie.find(params[:id])
    @shout = Shout.new
    @notes = @movie.notes.order(created_at: :desc)

    if params[:sort] == "popular"
      @shouts = @movie.shouts.includes(:shout_likes).sort_by do |shout|
        weekly_like_count = shout.shout_likes.count do |like|
          like.created_at >= 7.days.ago
        end

        [-weekly_like_count, -shout.created_at.to_i]
      end
    else
      @shouts = @movie.shouts.order(created_at: :desc)
    end

  end

  def search
    if params[:keyword].present?
      @movies = Movie.where("title LIKE ?", "%#{params[:keyword]}%")
    else
      @movies = Movie.none
    end
  end

  def index
    @movies = Movie.order(created_at: :desc)
  end
end
