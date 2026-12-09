class Language < ApplicationRecord
  validates :abbreviation, presence: true, uniqueness: true
  validates :description, presence: true
end
