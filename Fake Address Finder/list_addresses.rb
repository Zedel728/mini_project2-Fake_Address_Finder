# Must install sqlite3 gem to work
require 'sqlite3'



def list_all_addresses
  # Open database to interact
  db = SQLite3::Database.open("addresses.db")

  # Lists all addresses in addresses.db from each element/'row'
  all = db.execute("SELECT * FROM addresses")
  all.each do |row|
    puts "address #{row[0]}: #{row[1]} #{row[2]}, #{row[3]}, #{row[4]}, #{row[5]}"
  end
  db.close
end



def edit_address
  # Open database to interact
  db = SQLite3::Database.open("addresses.db")
  all = db.execute("SELECT * FROM addresses")
  address_array = ["street_number", "street_name", "city", "state", "postal_code"]

  # ask which address they want to edit
  puts "Which address do you want to edit?
  "

  # lists which address to edit
  all.each do |row|
    puts "press #{row[0]} to edit address #{row[0]}"
  end

  # gets user input and outputs chosen address
  chosen_address = gets.chomp.to_i
  chosen_address = chosen_address
  edit = db.get_first_row("SELECT * FROM addresses WHERE id = ?", chosen_address)
  p edit

  # choose what to edit
  puts "What do you want to edit?
   1) street number
   2) street name
   3) city
   4) state
   5) postal code
   "

  # user selects a number, output error if string or number not listed
  edit_what = gets.chomp.to_i
  if edit_what == 0 || edit_what >= 6
    puts "Error, try again" 
    edit_what = gets.chomp.to_i
  end

  # subtract by 1 to match array
  edit_what = edit_what - 1

  # asks what new value should be
  puts "What should the #{address_array[edit_what]} be?"
  new_value = gets.chomp

  # updates sqlite database for chosen value; selects address and prints address with the new value
  db.execute("UPDATE addresses SET #{address_array[edit_what]} = #{new_value} WHERE id = ?", chosen_address)
  edit = db.get_first_row("SELECT * FROM addresses WHERE id = ?", chosen_address)
  p edit
  db.close
end



def search_address
  # should search database to see if it has same or similar values as user input
  puts "Placeholder"
end