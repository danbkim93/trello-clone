class BoardsController < ApplicationController
  before_action :set_board, only: [:show, :edit, :update, :destroy]
  before_action :require_owner!, only: [:edit, :update, :destroy]

  def index
    @boards = current_user.all_boards.order(created_at: :desc)
  end

  def show
    require_board_member!(@board)
    @lists = @board.lists.includes(cards: [:labels, :assignee, :checklists, :checklist_items])
  end

  def new
    @board = Board.new
  end

  def create
    @board = Board.new(board_params)
    @board.owner = current_user

    if @board.save
      redirect_to @board, notice: "Board created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @board.update(board_params)
      redirect_to @board, notice: "Board updated!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @board.destroy
    redirect_to boards_path, notice: "Board deleted."
  end

  private

  def set_board
    @board = Board.find(params[:id])
  end

  def require_owner!
    redirect_to boards_path, alert: "Access denied." unless @board.owner == current_user
  end

  def board_params
    params.require(:board).permit(:title, :background_color)
  end
end
