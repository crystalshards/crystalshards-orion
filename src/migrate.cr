require "./app"

puts "Running database migrations..."
Clear::Migration::Manager.instance.apply_all
puts "Migrations completed successfully!"
