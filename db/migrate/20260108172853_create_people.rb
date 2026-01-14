class CreatePeople < ActiveRecord::Migration[8.1]
  def change
    create_table :people, id: :uuid, default: nil do |t| # para concern
    #create_table :people, id: :uuid, default: -> { "uuidv7()" } do |t| # para PostgreSQL 18
      t.string :name
      t.timestamps
    end
  end
end
