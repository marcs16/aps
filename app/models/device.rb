class Device < ApplicationRecord
  belongs_to :user
  has_many :maintainces, dependent: :delete_all

  validates :name, presence: true
  validates :type_of_device, presence: true
  validates :number, presence: true, uniqueness: true
  validates :user, presence: true

  def self.to_csv(options = {})
    CSV.generate(options) do |csv|
    end
  end
end
