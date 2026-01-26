json.extract! customer, :id, :email, :first_name, :last_name, :birth_date, :created_at, :updated_at
json.url customer_url(customer, format: :json)
