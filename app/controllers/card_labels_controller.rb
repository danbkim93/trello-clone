class CardLabelsController < ApplicationController
  before_action :set_card

  def create
    label = @card.board.labels.find(params[:label_id])
    @card_label = @card.card_labels.find_or_initialize_by(label: label)
    @card_label.save if @card_label.new_record?

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to @card }
    end
  end

  def destroy
    @card_label = @card.card_labels.find(params[:id])
    @card_label.destroy

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to @card }
    end
  end

  private

  def set_card
    @card = Card.find(params[:card_id])
  end
end
