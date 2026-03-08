class BoardMembershipsController < ApplicationController
  before_action :set_board
  before_action :require_owner!, only: [:create, :destroy]

  def new
    # Rendered as Turbo Frame
  end

  def create
    user = User.find_by(email: params[:email])
    if user.nil?
      redirect_to @board, alert: "User not found with that email."
    elsif @board.member?(user)
      redirect_to @board, alert: "User is already a member."
    else
      @board.board_memberships.create!(user: user, role: :member)
      redirect_to @board, notice: "#{user.name} added to board."
    end
  end

  def destroy
    membership = @board.board_memberships.find(params[:id])
    if membership.owner?
      redirect_to @board, alert: "Cannot remove board owner."
    else
      membership.destroy
      redirect_to @board, notice: "Member removed."
    end
  end

  private

  def set_board
    @board = Board.find(params[:board_id])
  end

  def require_owner!
    unless @board.owner == current_user
      redirect_to @board, alert: "Only the board owner can manage members."
    end
  end
end
