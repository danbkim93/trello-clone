class ListsController < ApplicationController
  before_action :set_board
  before_action :require_board_member!

  def create
    @list = @board.lists.build(list_params)
    if @list.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @board }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("new_list_form", partial: "lists/form", locals: { board: @board, list: @list }) }
        format.html { redirect_to @board }
      end
    end
  end

  def update
    @list = @board.lists.find(params[:id])
    if @list.update(list_params)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @board }
      end
    else
      respond_to do |format|
        format.html { redirect_to @board, alert: "Update failed." }
      end
    end
  end

  def destroy
    @list = @board.lists.find(params[:id])
    @list.destroy
    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.remove("list_#{@list.id}") }
      format.html { redirect_to @board }
    end
  end

  def reorder
    ids = params[:ids] || []
    ids.each_with_index do |id, index|
      @board.lists.where(id: id).update_all(position: index + 1)
    end
    head :ok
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

  def list_params
    params.require(:list).permit(:title)
  end
end
