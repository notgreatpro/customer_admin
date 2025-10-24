Customer.destroy_all

c1 = Customer.create!(full_name: "Kyle Geske", phone_number: "204-644-4444", email_address: "kgeske@example.com", notes: "VIP client.")
c2 = Customer.create!(full_name: "Daisy Glutton", phone_number: "204-555-1234", email_address: "daisy.glutton@mailinator.com", notes: "Flower shop contact.")
c3 = Customer.create!(full_name: "Wally Glutton", phone_number: "204-555-9887", email_address: "wally.glutton@mailinator.com", notes: "")
c4 = Customer.create!(full_name: "Missy Mismatch", phone_number: "204-555-2342", email_address: nil, notes: "Walk-in customer.")
c5 = Customer.create!(full_name: "No Email Person", phone_number: "204-555-3000", email_address: "", notes: "No email on record.")
AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password') if Rails.env.development?