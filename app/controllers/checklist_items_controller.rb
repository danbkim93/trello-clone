class ChecklistItemsController < ApplicationController
  before_action :set_checklist

  def create
    @item = @checklist.checklist_items.build(item_params)
    if @item.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @checklist.card }
      end
    end
  end

  def update
    @item = @checklist.checklist_items.find(params[:id])
    if @item.update(item_params)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @checklist.card }
      end
    end
  end

  def destroy
    @item = @checklist.checklist_items.find(params[:id])
    @item.destroy
    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.remove("checklist_item_#{@item.id}") }
      format.html { redirect_to @checklist.card }
    end
  end

  private

  def set_checklist
    @card = Card.find(params[:card_id])
    @checklist = @card.checklists.find(params[:checklist_id])
  end

  def item_params
    params.require(:checklist_item).permit(:title, :completed)
  end
end
