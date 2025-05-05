class AddFieldsToStudents < ActiveRecord::Migration[8.0]
  def change
    add_column :students, :first_name, :string, null: false
    add_column :students, :last_name, :string, null: false
    add_column :students, :enrollment_number, :string
    add_column :students, :enrollment_date, :date, null: false
    add_column :students, :cpf, :string, null: false
    add_column :students, :birth_date, :date, null: false
    add_column :students, :phone, :string
    add_column :students, :address, :text, null: false
  end
end
