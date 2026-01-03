class User < ApplicationRecord
  validates :username, presence: true,
            length: {
              minimum: 6,
              maximum: 20,
              too_short: "must be at least 6 characters.",
              too_long: "must be at most 20 characters."
            },
            uniqueness: { strict: true, message: "\"%{value}\" has been taken. Please try a different one." }
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true,
            length: {
              minimum: 12,
              maximum: 64,
              too_short: "must be at least 12 characters.",
              too_long: "must be at most 64 characters."
            }
  has_many :posts
  has_many :comments
end
