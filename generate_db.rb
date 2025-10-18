# In this mini project, I'll scan other files to find the street I'm looking for.
# The sqlite file will act as a database that we will be accessing.

# Must install sqlite3 gem to work
require 'sqlite3'
db = SQLite3::Database.new "addresses.db"

# Create a table
db.execute <<-SQL
  CREATE TABLE IF NOT EXISTS addresses (
    id INTEGER PRIMARY KEY,
    street_number TEXT,
    street_name TEXT,
    city TEXT,
    states TEXT,
    postal_code TEXT
  );
SQL

#Create (fake) street data
street_data = [
  ["2343", "Wilson Fruit Dr", "Los Angeles", "CA", "92545"],
  ["5432", "Flocking Birds St", "Wacky City", "TX", "75849"],
  ["9876", "ABCDEFG Way", "Little Town", "NE", "25464"],
  ["1234", "Small Tiny Road", "Chicago", "NY", "56886"],
]

# Insert street data to database
street_data.each do |street_number, street_name, city, states, postal_code|
  db.execute "INSERT INTO addresses (street_number, street_name, city, states, postal_code) 
VALUES (?,?,?,?,?)", [street_number, street_name, city, states, postal_code]
end
