class ChecklistsController < ApplicationController
  before_action :set_card

  def create
    @checklist = @card.checklists.build(checklist_params)
    if @checklist.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @card }
      end
    end
  end

  def destroy
    @checklist = @card.checklists.find(params[:id])
    @checklist.destroy
    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.remove("checklist_#{@checklist.id}") }
      format.html { redirect_to @card }
    end
  end

  private

  def set_card
    @card = Card.find(params[:card_id])
  end

  def checklist_params
    params.require(:checklist).permit(:title)
  end
end
