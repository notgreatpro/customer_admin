# app/admin/dashboard.rb
ActiveAdmin.register_page "Dashboard" do
  content title: "Dashboard" do

    panel "Quick Links" do
      div do
        # Use the view context provided by Arbre
        para link_to "View All Customers", url_for(controller: '/admin/customers', action: 'index')
        para link_to "Add New Customer", url_for(controller: '/admin/customers', action: 'new')
        para link_to "Customers Missing Email", url_for(controller: '/admin/customers', action: 'index', q: { email_null: true })
      end
    end

    panel "Recently Added Customers" do
      table_for Customer.order(created_at: :desc).limit(5) do
        column :id
        column :full_name
        column :email
        column :phone_number
        column :created_at
        column "Actions" do |customer|
          span link_to "View", url_for(controller: '/admin/customers', action: 'show', id: customer.id)
          span " | "
          span link_to "Edit", url_for(controller: '/admin/customers', action: 'edit', id: customer.id)
          span " | "
          span link_to "Delete", url_for(controller: '/admin/customers', action: 'destroy', id: customer.id), method: :delete, data: { confirm: "Are you sure?" }
        end
      end
    end

  end
end

