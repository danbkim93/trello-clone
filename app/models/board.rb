class Board < ApplicationRecord
  belongs_to :owner, class_name: "User"
  has_many :board_memberships, dependent: :destroy
  has_many :members, through: :board_memberships, source: :user
  has_many :lists, -> { order(:position) }, dependent: :destroy
  has_many :cards, through: :lists
  has_many :labels, dependent: :destroy

  validates :title, presence: true

  after_create :add_owner_membership

  def member?(user)
    owner == user || board_memberships.exists?(user: user)
  end

  private

  def add_owner_membership
    board_memberships.create!(user: owner, role: :owner)
  end
end
