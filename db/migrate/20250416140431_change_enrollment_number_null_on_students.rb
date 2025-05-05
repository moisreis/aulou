class ChangeEnrollmentNumberNullOnStudents < ActiveRecord::Migration[8.0]
  def change
    change_column_null :students, :enrollment_number, true
  end
end
