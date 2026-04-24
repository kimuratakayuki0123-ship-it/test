class SupportRecord < ApplicationRecord
  belongs_to :child

  CATEGORIES = %w[生活支援 学習支援 心理支援 医療連携 家族支援 その他].freeze

  validates :support_date, presence: true
  validates :category, inclusion: { in: CATEGORIES }, allow_blank: true
  validates :content, presence: true
end
