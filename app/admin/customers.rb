ActiveAdmin.register Customer do
  # Permit params for CRUD
  permit_params :full_name, :email, :phone_number, :notes, :image

  # Index table
  index do
    selectable_column
    id_column
    column :full_name
    column :email
    column :phone_number
    column :created_at
    actions
  end

  # Filters
  filter :full_name
  filter :email
  filter :phone_number
  filter :created_at

  # Form for new/edit
  form do |f|
    f.inputs do
      f.input :full_name
      f.input :email, placeholder: "Add email here"
      f.input :phone_number
      f.input :notes
      f.input :image, as: :file  # If you want to add images
    end
    f.actions
  end

  # Optional: scope for missing email
  scope :all, default: true
  scope("Missing Email") { |customers| customers.where(email: [nil, ""]) }
end
