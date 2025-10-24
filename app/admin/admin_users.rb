class AdminUser < ApplicationRecord
  # Devise modules already in your file, like:
  # devise :database_authenticatable, :recoverable, :rememberable, :validatable

  def self.ransackable_attributes(auth_object = nil)
    # List the columns you want to be searchable in the ActiveAdmin UI
    ["id", "email", "created_at", "updated_at"]
  end
end
