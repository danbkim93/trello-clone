class Checklist < ApplicationRecord
  belongs_to :card
  has_many :checklist_items, -> { order(:position) }, dependent: :destroy

  validates :title, presence: true

  def progress_percent
    total = checklist_items.count
    return 0 if total.zero?
    (checklist_items.where(completed: true).count.to_f / total * 100).round
  end
end
