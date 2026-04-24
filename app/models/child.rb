class Child < ApplicationRecord
  has_many :guardians, dependent: :destroy
  has_many :support_records, dependent: :destroy
  has_many :health_records, dependent: :destroy

  GENDERS = %w[男 女 その他].freeze
  STATUSES = %w[在籍 退籍 休籍].freeze

  validates :name, presence: true
  validates :birthdate, presence: true
  validates :gender, inclusion: { in: GENDERS }, allow_blank: true
  validates :status, inclusion: { in: STATUSES }, allow_blank: true

  def age
    return nil if birthdate.nil?
    today = Date.today
    years = today.year - birthdate.year
    years -= 1 if today < birthdate + years.years
    years
  end
end
