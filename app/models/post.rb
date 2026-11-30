class Post < ApplicationRecord
  belongs_to :user

  has_rich_text :body
  has_rich_text :description
  has_many :comments, dependent: :destroy
  has_many_attached :images

  validates :title, presence: true, length: { maximum: 50 }
  validates :body, presence: true

  validate :body_max_length
  validate :description_max_length

  private

  def body_max_length
    if body.to_plain_text.length > 10000
      errors.add(:body, "deve ter no máximo 10000 caracteres")
    end
  end

  def description_max_length
    if description.to_plain_text.length > 200
      errors.add(:description, "deve ter no máximo 200 caracteres")
    end
  end
end