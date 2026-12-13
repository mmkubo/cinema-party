class WatchPlan < ApplicationRecord
  belongs_to :user
  belongs_to :movie

  validates :watch_date, presence: true
  validates :user_id, uniqueness: { scope: [:movie_id, :watch_date] }
  validate :watch_date_cannot_be_in_the_past

  private

  def watch_date_cannot_be_in_the_past
    return if watch_date.blank?

    if watch_date < Date.current
      errors.add(:watch_date, "は今日以降の日付を選択してください")
    end
  end
end