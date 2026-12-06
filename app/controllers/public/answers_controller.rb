class Public::AnswersController < Public::ApplicationController
  before_action :set_question
  before_action :set_answer, only: :destroy

  def create
    @answer = @question.answers.new(answer_params)
    @answer.user = Current.user

    if @answer.save
      redirect_to question_path(@question)
    else
      redirect_to question_path(@question), alert: "回答を入力してください。"
    end
  end

  def destroy
    if @answer.user == Current.user
      @answer.destroy
    end

    redirect_to question_path(@question)
  end

  private

  def set_question
    @question = Question.find(params[:question_id])
  end

  def set_answer
    @answer = @question.answers.find(params[:id])
  end

  def answer_params
    params.require(:answer).permit(:body)
  end
end