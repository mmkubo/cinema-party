class Public::NoteCommentsController < Public::ApplicationController
  before_action :set_note
  before_action :set_note_comment, only: :destroy

  def create
    @note_comment = @note.note_comments.new(note_comment_params)
    @note_comment.user = Current.user

    if @note_comment.save
      redirect_to note_path(@note)
    else
      redirect_to note_path(@note), alert: "コメントを入力してください。"
    end
  end

  def destroy
    if @note_comment.user == Current.user
      @note_comment.destroy
    end

    redirect_to note_path(@note)
  end

  private

  def set_note
    @note = Note.find(params[:note_id])
  end

  def set_note_comment
    @note_comment = @note.note_comments.find(params[:id])
  end

  def note_comment_params
    params.require(:note_comment).permit(:body)
  end
end