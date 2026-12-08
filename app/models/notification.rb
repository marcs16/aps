class Notification < ApplicationRecord
  scope :owned, ->(id) { where('? = ANY(user_id)', id.to_i) }
  scope :created, -> { where('created_at >= ?', 12.hours.ago) }
end
