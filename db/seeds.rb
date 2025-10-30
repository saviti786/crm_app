# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password') if Rails.env.development?
# Sample customers
customers = [
  {
    full_name: "John Smith",
    phone_number: "555-0101",
    email_address: "john.smith@example.com",
    notes: "Regular customer, prefers email communication"
  },
  {
    full_name: "Maria Garcia",
    phone_number: "555-0102",
    email_address: "",
    notes: "New customer, no email provided"
  },
  {
    full_name: "David Johnson",
    phone_number: "555-0103",
    email_address: "david.johnson@example.com",
    notes: "VIP customer, responds quickly to texts"
  },
  {
    full_name: "Sarah Williams",
    phone_number: "555-0104",
    email_address: "",
    notes: "Prefers phone calls over email"
  },
  {
    full_name: "Michael Brown",
    phone_number: "555-0105",
    email_address: "michael.brown@example.com",
    notes: "Interested in premium services"
  }
]

customers.each do |customer_attrs|
  Customer.create!(customer_attrs)
end
