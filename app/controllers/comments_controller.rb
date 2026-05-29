class CommentsController < ApplicationController
  def create
    @ticket = Ticket.find(params[:ticket_id])

    @comment = @ticket.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @ticket
    else
      redirect_to @ticket
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end