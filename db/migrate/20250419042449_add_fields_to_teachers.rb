class AddFieldsToTeachers < ActiveRecord::Migration[8.0]
  def change
    add_column :teachers, :first_name, :string, null: false
    add_column :teachers, :last_name, :string, null: false
    add_column :teachers, :registration_number, :string
    add_column :teachers, :registration_date, :date, null: false
    add_column :teachers, :cpf, :string, null: false
    add_column :teachers, :birth_date, :date, null: false
    add_column :teachers, :phone, :string
    add_column :teachers, :address, :text, null: false
  end
end
