class Post < ApplicationRecord
  belongs_to :account
  has_one_attached :file

  validates :title, presence: true
end