class LabelsController < ApplicationController
  before_action :set_board
  before_action :require_board_member!

  def create
    @label = @board.labels.build(label_params)
    if @label.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @board }
      end
    end
  end

  def update
    @label = @board.labels.find(params[:id])
    @label.update(label_params)
    respond_to do |format|
      format.html { redirect_to @board }
    end
  end

  def destroy
    @label = @board.labels.find(params[:id])
    @label.destroy
    respond_to do |format|
      format.html { redirect_to @board }
    end
  end

  private

  def set_board
    @board = Board.find(params[:board_id])
  end

  def require_board_member!
    unless @board.member?(current_user)
      redirect_to boards_path, alert: "Access denied."
    end
  end

  def label_params
    params.require(:label).permit(:name, :color)
  end
end
