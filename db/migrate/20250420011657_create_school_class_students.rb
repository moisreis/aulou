class CreateSchoolClassStudents < ActiveRecord::Migration[8.0]
  def change
    create_table :school_class_students do |t|
      t.references :school_class, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: true

      t.timestamps
    end
  end
end
