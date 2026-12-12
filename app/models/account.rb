class Account < ApplicationRecord
  has_secure_password

  validates :name, presence: true
  validates :num, presence: true
  validates :dep, presence: true
end