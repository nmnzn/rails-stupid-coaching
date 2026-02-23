class QuestionsController < ApplicationController
  def ask
  end

  def answer
    go_work = 'I am going to work'
    @ask_u = params[:ask]

    if params[:ask] == go_work
      @coach_rep = "Great!"
    elsif params[:ask].start_with?("?")
      @coach_rep = "Silly question, get dressed and go to work!"
    else
      @coach_rep = "I don't care, get dressed and go to work!"
    end
  end
end
