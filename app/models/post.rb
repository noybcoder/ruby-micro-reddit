class Post < ApplicationRecord
  validates :title, presence: true,
  uniqueness: { strict: true, message: "\"%{value}\" has been taken. Please try a different one." }
  validates :body, presence: true
  validates :user_id, presence: true
  belongs_to :user
  has_many :comments
end
