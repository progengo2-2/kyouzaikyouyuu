
class Account < ApplicationRecord
  validates :name, presence: true
  validates :num, presence: true
  validates :dep, presence: true
  validates :pass, presence: true
  has_many :posts
end
