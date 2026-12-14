class User < ApplicationRecord
  has_secure_password

  has_many :sessions, dependent: :destroy
  has_many :shouts, dependent: :destroy
  has_many :notes, dependent: :destroy
  has_many :note_comments, dependent: :destroy
  has_many :questions, dependent: :destroy
  has_many :answers, dependent: :destroy
  has_many :shout_likes, dependent: :destroy
  has_many :liked_shouts, through: :shout_likes, source: :shout
  has_many :watch_plans, dependent: :destroy

  has_many :active_relationships, class_name: "Relationship", foreign_key: "follower_id", dependent: :destroy

  has_many :passive_relationships, class_name: "Relationship", foreign_key: "followed_id", dependent: :destroy

  has_many :followings, through: :active_relationships, source: :followed

  has_many :followers, through: :passive_relationships, source: :follower

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :name, presence: true
  validates :email_address, presence: true, uniqueness: true
  validates :password_confirmation, presence: true, on: :create

  def follow(user)
    active_relationships.create(followed_id: user.id)
  end

  def unfollow(user)
    active_relationships.find_by(followed_id: user.id)&.destroy
  end

  def following?(user)
    active_relationships.exists?(followed_id: user.id)
  end

  GUEST_USER_EMAIL = "guest@example.com"

  def self.guest
    find_or_create_by!(email_address: GUEST_USER_EMAIL) do |user|
      password = SecureRandom.urlsafe_base64
      user.password = password
      user.password_confirmation = password
      user.name = "GUEST"
      user.is_active = true
      user.avatar = "avatar_1.png"
    end
  end

  def guest_user?
    email_address == GUEST_USER_EMAIL
  end

end
