class WatchPlan < ApplicationRecord
  belongs_to :user
  belongs_to :movie

  validates :watch_date, presence: true
  validates :user_id, uniqueness: { scope: [:movie_id, :watch_date] }

  validates :watch_date, inclusion: {
    in: ->(_) { [Date.current, Date.tomorrow] }
  }, on: :create
end