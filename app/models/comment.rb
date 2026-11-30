class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :user

  has_rich_text :content
  validate :content_max_length
  validates :likes, numericality: {only_integer: true, greater_than_or_equal_to: 0}

  private

  def content_max_length
    if content.to_plain_text.length > 1000
      errors.add(:content, "deve ter no máximo 1000 caracteres")
    end
  end
end