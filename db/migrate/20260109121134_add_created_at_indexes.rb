class AddCreatedAtIndexes < ActiveRecord::Migration[8.1]
  def change
    add_index :users, :created_at
    add_index :people, :created_at
  end
end
