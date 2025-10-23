class CreatePayments < ActiveRecord::Migration[8.0]
  def change
    create_table :payments do |t|
      t.references :order, null: false, foreign_key: true
      t.integer :kind
      t.integer :status
      t.datetime :processed_at
      t.integer :amount_cents

      t.timestamps
    end
  end
end
