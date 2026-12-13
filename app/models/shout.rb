class Shout < ApplicationRecord
  belongs_to :user
  belongs_to :movie

  has_many :shout_likes, dependent: :destroy

  validates :body, presence: true, length: { maximum: 140 }

  def liked_by?(user)
    shout_likes.exists?(user_id: user.id)
  end
end
