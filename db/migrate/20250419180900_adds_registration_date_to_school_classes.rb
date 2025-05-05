class AddsRegistrationDateToSchoolClasses < ActiveRecord::Migration[8.0]
  def change
    add_column :school_classes, :registration_date, :date, null: false
  end
end
