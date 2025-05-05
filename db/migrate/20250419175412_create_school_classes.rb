class CreateSchoolClasses < ActiveRecord::Migration[8.0]
  def change
    create_table :school_classes do |t|
      t.string :name, null: false
      t.integer :year, null: false
      t.string :shift, null: false  # shift vai ser mapeado como enum no modelo
      t.integer :grade, null: false  # grade vai ser mapeado como enum no modelo
      t.string :education_level, null: false  # vai ser um enum no modelo também

      t.timestamps
    end
  end
end
