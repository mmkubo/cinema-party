class Question < ApplicationRecord
  belongs_to :user

  has_many :answers, dependent: :destroy

  validates :title, presence: true
  validates :body, presence: true
  validates :question_type,
            inclusion: { in: ["title_search", "recommendation"] }
end
