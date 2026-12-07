class Public::QuestionsController < Public::ApplicationController
  allow_unauthenticated_access only: [:index, :show]

  before_action :set_question, only: [:show, :resolve]
  before_action :authorize_question_owner, only: :resolve

  def index
    @question = Question.new
    @questions = Question.where(resolved: false)
                         .order(urgent: :desc, created_at: :desc)

    @resolved_questions = Question.where(resolved: true)
                                  .order(created_at: :desc)
  end

  def show
    @answers = @question.answers.includes(:user).order(created_at: :asc)
    @answer = @question.answers.new if authenticated_user?
  end

  def create
    @question = Current.user.questions.new(question_params)

    if @question.save
      redirect_to question_path(@question)
    else
      @questions = Question.where(resolved: false)
                           .order(urgent: :desc, created_at: :desc)

      @resolved_questions = Question.where(resolved: true)
                                    .order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end

  def resolve
    @question.update(resolved: true)
    redirect_to question_path(@question), notice: "Q&Aを解決済みにしました。"
  end

  private

  def set_question
    @question = Question.find(params[:id])
  end

  def authorize_question_owner
    unless @question.user == Current.user
      redirect_to question_path(@question), alert: "このQ&Aは変更できません。"
    end
  end

  def question_params
    params.require(:question).permit(:title, :body, :urgent, :question_type)
  end
end