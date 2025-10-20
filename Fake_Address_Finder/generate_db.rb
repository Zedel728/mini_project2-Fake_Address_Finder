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
  ["7509", "Virginia Avenue", "Los Angeles", "CA", "90063"],
  ["59414", "Schmitt Parkway", "East Rosetta", "FL", "23072"],
  ["8983", "Brook Lane", "Los Angeles", "CA", "90063"],
  ["32135", "Leopold Locks", "North Bernadine", "DE", "95233"],
  ["9981", "Route 64", "San Diego", "CA", "92840"]
]

# Insert street data to database
street_data.each do |street_number, street_name, city, states, postal_code|
  db.execute "INSERT INTO addresses (street_number, street_name, city, states, postal_code) 
VALUES (?,?,?,?,?)", [street_number, street_name, city, states, postal_code]
end
