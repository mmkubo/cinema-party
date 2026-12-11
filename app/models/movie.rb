class Movie < ApplicationRecord
  has_one_attached :image

  has_many :shouts, dependent: :destroy
  has_many :notes, dependent: :destroy
  has_many :watch_plans, dependent: :destroy

  validates :title, :plot_summary, :release_date, :director, presence: true
  validate :acceptable_image

  private

  def acceptable_image
    return unless image.attached?

    unless image.content_type.in?(%w[image/jpeg image/png image/webp])
      errors.add(:image, "はJPG・PNG・WebP形式で登録してください")
    end

    if image.byte_size > 5.megabytes
      errors.add(:image, "は5MB以下にしてください")
    end
  end
end
