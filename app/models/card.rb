class Card < ApplicationRecord
  belongs_to :list
  belongs_to :assignee, class_name: "User", optional: true
  has_many :card_labels, dependent: :destroy
  has_many :labels, through: :card_labels
  has_many :comments, -> { order(created_at: :desc) }, dependent: :destroy
  has_many :checklists, dependent: :destroy
  has_many_attached :attachments

  acts_as_list scope: :list

  validates :title, presence: true

  delegate :board, to: :list

  def checklist_progress
    total = checklists.joins(:checklist_items).count
    return nil if total.zero?
    done = checklists.joins(:checklist_items).where(checklist_items: { completed: true }).count
    [done, total]
  end

  def overdue?
    due_date.present? && due_date < Date.today && !completed?
  end

  def due_soon?
    due_date.present? && due_date >= Date.today && due_date <= 2.days.from_now.to_date && !completed?
  end
end
