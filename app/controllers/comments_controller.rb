class CommentsController < ApplicationController
  before_action :set_card

  def create
    @comment = @card.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @card }
      end
    else
      respond_to do |format|
        format.html { redirect_to @card, alert: "Comment cannot be blank." }
      end
    end
  end

  def destroy
    @comment = @card.comments.find(params[:id])
    if @comment.user == current_user
      @comment.destroy
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.remove("comment_#{@comment.id}") }
        format.html { redirect_to @card }
      end
    else
      redirect_to @card, alert: "Cannot delete another user's comment."
    end
  end

  private

  def set_card
    @card = Card.find(params[:card_id])
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end
