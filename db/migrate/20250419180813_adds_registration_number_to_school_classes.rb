class AddsRegistrationNumberToSchoolClasses < ActiveRecord::Migration[8.0]
  def change
    add_column :school_classes, :registration_number, :string
  end
end
