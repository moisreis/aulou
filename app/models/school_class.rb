class SchoolClass < ApplicationRecord
  # 🔒 Include default Devise modules for authentication and account management
  # Available modules include: :confirmable, :lockable, :timeoutable, :trackable, :omniauthable
  # ‍🎓 Generate registration number before creating a school class record
  before_create :generate_registration_number

  # 📝 Validations to ensure required fields are present
  validates :name, :year, :shift, :grade, :education_level, presence: true # First name, last name, and CPF must be present
  validates :registration_number, uniqueness: true, allow_blank: true # Enrollment number must be unique if provided

  # 🏷 Method to generate a unique registration number for the school class
  def generate_registration_number
    # Only generate the registration number if the school class doesn't have one already
    if registration_number.blank?
      loop do
        # 📅 Get the last two digits of the current year
        year = Time.now.year.to_s.slice(-2, 2)

        # 🔢 Extract a random part of Pi digits
        pi_digits = Math::PI.to_s[2..16]
        random_digits = pi_digits[Random.rand(0..10)..Random.rand(11..15)]
        random_digits = random_digits[0..4].ljust(5, '0')

        # 👨‍🎓 Define the user type ('ES' for school class)
        user_type = self.class.name == "SchoolClass" ? "TU" : "PF"

        # 🎓 Final format of the registration number: "YY-USER_TYPE-RANDOM_DIGITS"
        self.registration_number = "#{year}-#{user_type}-#{random_digits}"

        # Check if the registration number already exists. If not, break the loop.
        break unless SchoolClass.exists?(registration_number: self.registration_number)
      end
    end
  end

  def self.ransackable_attributes(auth_object = nil)
    ["education_level", "grade", "shift", "created_at", "registration_date", "registration_number", "name", "id", "year", "phone", "remember_created_at", "updated_at"]
  end

  # Enum for shift (turno) - You can adjust the values according to your needs 🌅🌇🌙
  enum :shift, {
    morning: "Matutino", # Morning shift 🌅
    afternoon: "Vespertino", # Afternoon shift 🌇
    evening: "Noturno" # Evening shift 🌙
  }

  def shift_label
    SchoolClass.shifts[shift]
  end

  # Enum for grade - Associating the years to the education system 📚🎓
  enum :grade, {
    first_grade_es:  "Ensino Fundamental - 1º ano",
    second_grade_es: "Ensino Fundamental - 2º ano",
    third_grade_es:  "Ensino Fundamental - 3º ano",
    fourth_grade_es: "Ensino Fundamental - 4º ano",
    fifth_grade_es:  "Ensino Fundamental - 5º ano",
    sixth_grade_es:  "Ensino Fundamental - 6º ano",
    seventh_grade_es:"Ensino Fundamental - 7º ano",
    eighth_grade_es: "Ensino Fundamental - 8º ano",
    ninth_grade_es:  "Ensino Fundamental - 9º ano",
    first_grade_hs:  "Ensino Médio - 1º série",
    second_grade_hs: "Ensino Médio - 2º série",
    third_grade_hs:  "Ensino Médio - 3º série"
  }

  def grade_label
    SchoolClass.grades[grade]
  end

  # Enum for education level - Defining the education stages 🏫📖
  enum :education_level, {
    elementary_one: "Fundamental I", # Elementary School I (Ensino Fundamental) 🏫
    elementary_two: "Fundamental II", # Elementary School II (Ensino Fundamental) 🏫
    high_school: "Médio" # High School (Ensino Médio) 🎓
  }

  def education_level_label
    SchoolClass.education_levels[education_level]
  end

  # Relationships 🔗
  has_and_belongs_to_many :teachers
  has_many :school_class_students
  has_many :students, through: :school_class_students
end
