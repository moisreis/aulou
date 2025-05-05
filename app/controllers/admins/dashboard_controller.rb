class Admins::DashboardController < ApplicationController
  # 🔒 Ensure the user is an authenticated admin before accessing the dashboard
  before_action :authenticate_admin!

  # 📊 Displays the admin dashboard with a list of all students and teachers
  def show
    @students = Student.all
    @students_count = Student.count
    @teachers = Teacher.all
    @teachers_count = Teacher.count
    @school_classes = SchoolClass.all
    @school_classes_count = SchoolClass.count
  end
end