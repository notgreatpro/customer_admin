class Customer < ApplicationRecord
  has_one_attached :image

  # Allow Ransack to ignore ActiveStorage associations
  def self.ransackable_associations(auth_object = nil)
    []
  end

  def self.ransackable_attributes(auth_object = nil)
    ["id", "full_name", "email", "phone_number", "created_at", "updated_at"]
  end
end
