json.extract! user, :id, :first_name, :last_name, :email, :password_digest, :is_admin, :account_status, :created_at, :updated_at
json.url user_url(user, format: :json)
