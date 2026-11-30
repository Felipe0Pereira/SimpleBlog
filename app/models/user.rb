class User < ApplicationRecord
  
  has_secure_password

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  has_many :comments, dependent: :destroy
  has_many :posts, dependent: :destroy
  validates :username, presence: true, uniqueness: true, format: { with: /\A[a-zA-Z0-9_-]+\z/ }
end
