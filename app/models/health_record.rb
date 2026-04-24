class HealthRecord < ApplicationRecord
  belongs_to :child

  CONDITIONS = %w[良好 普通 不良 要観察].freeze

  validates :record_date, presence: true
  validates :condition, inclusion: { in: CONDITIONS }, allow_blank: true
  validates :height, numericality: { greater_than: 0 }, allow_blank: true
  validates :weight, numericality: { greater_than: 0 }, allow_blank: true
  validates :temperature, numericality: { greater_than: 30, less_than: 45 }, allow_blank: true
end
