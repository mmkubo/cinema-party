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

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :name, presence: true
  validates :email_address, presence: true, uniqueness: true
  validates :password_confirmation, presence: true, on: :create

end
