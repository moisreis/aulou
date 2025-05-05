class ChangeGradeToStringOnSchoolClasses < ActiveRecord::Migration[8.0]
  def change
    # Change column type from integer to string
    change_column :school_classes, :grade, :string
  end
end
