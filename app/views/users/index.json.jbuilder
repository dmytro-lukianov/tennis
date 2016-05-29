json.array!(@users) do |user|
  json.extract! user, :id, :surname, :name, :string, :email, :phone, :confirmed
  json.url user_url(user, format: :json)
end
