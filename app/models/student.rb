class Student < ApplicationRecord
  # 🔒 Include default Devise modules for authentication and account management
  # Available modules include: :confirmable, :lockable, :timeoutable, :trackable, :omniauthable
  # ‍🎓 Generate enrollment number before creating a student record
  before_create :generate_enrollment_number

  # 📲 Devise modules used for authentication and account management
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # 📝 Validations to ensure required fields are present
  validates :first_name, :last_name, :cpf, presence: true # First name, last name, and CPF must be present
  validates :cpf, uniqueness: true # CPF must be unique across students
  validate :cpf_format_valid # Custom validation for CPF format
  validates :enrollment_number, uniqueness: true, allow_blank: true # Enrollment number must be unique if provided

  # 🏷 Method to generate a unique enrollment number for the student
  def generate_enrollment_number
    # Only generate the enrollment number if the student doesn't have one already
    if enrollment_number.blank?
      loop do
        # 📅 Get the last two digits of the current year
        year = Time.now.year.to_s.slice(-2, 2)

        # 🔢 Extract a random part of Pi digits
        pi_digits = Math::PI.to_s[2..16]
        random_digits = pi_digits[Random.rand(0..10)..Random.rand(11..15)]
        random_digits = random_digits[0..4].ljust(5, '0')

        # 👨‍🎓 Define the user type ('ES' for student)
        user_type = self.class.name == "Student" ? "ES" : "PF"

        # 🎓 Final format of the enrollment number: "YY-USER_TYPE-RANDOM_DIGITS"
        self.enrollment_number = "#{year}-#{user_type}-#{random_digits}"

        # Check if the enrollment number already exists. If not, break the loop.
        break unless Student.exists?(enrollment_number: self.enrollment_number)
      end
    end
  end

  # 🧾 Custom validation for CPF format (should match "000.000.000-00")
  def cpf_format_valid
    unless cpf =~ /^\d{3}\.\d{3}\.\d{3}\-\d{2}$/ # Validate the CPF format
      errors.add(:cpf, "precisa estar no formato 999.999.999-99") # Add an error if the format is incorrect
    end
  end

  # 👤 Method to return the full name of the student (first_name + last name)
  def full_name
    "#{first_name} #{last_name}"
  end

  # 📸 Attach a profile picture to the student record (ActiveStorage)
  has_one_attached :profile_picture

  def self.ransackable_attributes(auth_object = nil)
    ["address", "birth_date", "cpf", "created_at", "email", "encrypted_password", "enrollment_date", "enrollment_number", "first_name", "id", "last_name", "phone", "remember_created_at", "reset_password_sent_at", "reset_password_token", "updated_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["profile_picture_attachment", "profile_picture_blob"]
  end

  has_many :school_class_students
  has_many :school_classes, through: :school_class_students

  def school_class_name
    school_classes.first&.name || "Sem turma"
  end
end
