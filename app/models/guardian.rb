class Guardian < ApplicationRecord
  belongs_to :child

  RELATIONSHIPS = %w[父 母 祖父 祖母 兄 姉 その他].freeze

  validates :name, presence: true
  validates :relationship, presence: true
  validates :phone, format: { with: /\A[\d\-+()]+\z/, message: "は数字とハイフンで入力してください" }, allow_blank: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
end
