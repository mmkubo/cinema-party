class Public::SearchesController < Public::ApplicationController
  def search
    @keyword = params[:keyword]
    @search_type = params[:search_type]

    # キーワードが未入力の場合は検索しない
    return if @keyword.blank?

    if @search_type == "user"
      @users = User.where("name LIKE ?", "%#{@keyword}%")
                   .where(is_active: true)
    else
      @notes = Note.where(
        "title LIKE :keyword OR body LIKE :keyword",
        keyword: "%#{@keyword}%"
      ).order(created_at: :desc)
    end
  end
end