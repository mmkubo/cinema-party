class Movie < ApplicationRecord
  has_many :shouts, dependent: :destroy
  has_many :notes, dependent: :destroy
  has_many :watch_plans, dependent: :destroy

  validates :title, :plot_summary, :release_date, :director, presence: true
end
