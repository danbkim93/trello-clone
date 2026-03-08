# frozen_string_literal: true

class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :owned_boards, class_name: "Board", foreign_key: :owner_id, dependent: :destroy
  has_many :board_memberships, dependent: :destroy
  has_many :boards, through: :board_memberships
  has_many :comments, dependent: :destroy
  has_many :assigned_cards, class_name: "Card", foreign_key: :assignee_id

  validates :name, presence: true

  def all_boards
    Board.joins(:board_memberships).where(board_memberships: { user_id: id })
      .or(Board.where(owner_id: id)).distinct
  end

  def initials
    name.split.map(&:first).first(2).join.upcase
  end
end
