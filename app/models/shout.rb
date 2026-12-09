class Shout < ApplicationRecord
  belongs_to :user
  belongs_to :movie

  has_many :shout_likes, dependent: :destroy

  validates :body, presence: true

  def liked_by?(user)
    shout_likes.exists?(user_id: user.id)
  end
end
