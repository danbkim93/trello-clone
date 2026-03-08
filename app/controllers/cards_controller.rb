class CardsController < ApplicationController
  before_action :set_card, only: [:show, :update, :destroy, :move]
  before_action :set_board_for_card, only: [:show, :update, :destroy, :move]
  before_action :require_board_member!, only: [:show, :update, :destroy, :move]

  def show
    @comment = Comment.new
    @checklist = Checklist.new
  end

  def create
    @list = List.find(params[:list_id])
    @board = @list.board
    unless @board.member?(current_user)
      redirect_to boards_path, alert: "Access denied."
      return
    end
    @card = @list.cards.build(card_params)

    if @card.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @board }
      end
    else
      respond_to do |format|
        format.html { redirect_to @board }
      end
    end
  end

  def update
    if @card.update(card_params)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to card_path(@card) }
        format.json { render json: { success: true } }
      end
    else
      respond_to do |format|
        format.html { render :show, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    board = @board
    @card.destroy
    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.remove("card_#{@card.id}") }
      format.html { redirect_to board }
    end
  end

  def move
    new_list = List.find(params[:list_id])
    position = params[:position].to_i

    @card.list = new_list
    @card.position = position
    @card.save!

    head :ok
  end

  def reorder
    @list = List.find(params[:list_id])
    ids = params[:ids] || []
    ids.each_with_index do |id, index|
      @list.cards.where(id: id).update_all(position: index + 1)
    end
    head :ok
  end

  private

  def set_card
    @card = Card.find(params[:id])
  end

  def set_board_for_card
    @board = @card.board
  end

  def require_board_member!
    unless @board.member?(current_user)
      redirect_to boards_path, alert: "Access denied."
    end
  end

  def card_params
    params.require(:card).permit(:title, :description, :due_date, :completed, :assignee_id)
  end
end
