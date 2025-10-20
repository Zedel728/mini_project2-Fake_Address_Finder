# In this mini project, I'll scan other files to find the street I'm looking for.
# The sqlite file will act as a database that we will be accessing.
# Must run generate_db.rb first if you don't have 'addresses.db'

# Must install sqlite3 gem to work
require 'sqlite3'
require_relative 'list_addresses'

puts "These are the current addresses in the database:"
# Lists all addresses from database by calling from list_addresses.rb
list_all_addresses

# Lists choices of what you can do
# Store choice in 'user_choice'
def choice
  puts "
  What would you like to do?
  Press 1 to list all addresses
  Press 2 to edit an address
  Press 3 to search for an address
  Press 4 to exit"
  $user_choice = gets.chomp.to_i
end
choice

# Executes methods from 'list_addresses.rb'
# Returns 'invalid option' if user input is not one of the numbers listed
until $user_choice == 4
  list_all_addresses if $user_choice == 1
  edit_address if $user_choice == 2
  search_address if $user_choice == 3
  puts "Invalid option. Try again" if $user_choice == 0 || $user_choice >= 5
  choice
end