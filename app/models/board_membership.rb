class BoardMembership < ApplicationRecord
  belongs_to :board
  belongs_to :user

  enum :role, { member: 0, owner: 1 }

  validates :user_id, uniqueness: { scope: :board_id }
end
