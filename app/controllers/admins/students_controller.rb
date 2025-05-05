class Admins::StudentsController < ApplicationController

  # 📄 Loads in the helper to generate .pdf files
  include Pdf::ReportHelper

  # 🔒 Ensures only authenticated admins can access these actions
  before_action :authenticate_admin!

  # 📄 Loads the student before edit, update, and destroy actions
  before_action :set_student, only: [:edit, :update, :destroy]

  # 📋 Lists all students with search and pagination support
  def index
    @q = Student.ransack(params[:q])
    @students = @q.result.page(params[:page]).per(20)
  end

  # 🆕 Displays the form to register a new student
  def new
    @student = Student.new
  end

  # 💾 Handles the submission of the new student form
  def create
    @student = Student.new(student_params)

    if @student.save
      # ✅ Redirects to dashboard with a success message on creation
      redirect_to admins_dashboard_path, notice: 'Estudante criado com sucesso.'
    else
      # ⚠️ Renders the form again with errors if creation fails
      flash.now[:alert] = 'Erro ao criar estudante.'
      render :new, status: :unprocessable_entity
    end
  end

  # ✏️ Displays the edit form for an existing student
  def edit
  end

  # 💾 Handles the update submission for an existing student
  def update
    if @student.update(student_params)
      # ✅ Redirects to dashboard with success message on update
      redirect_to admins_dashboard_path, notice: 'Estudante atualizado com sucesso.'
    else
      # ⚠️ Renders the form again with errors if update fails
      flash.now[:alert] = 'Erro ao atualizar estudante.'
      render :edit, status: :unprocessable_entity
    end
  end

  # 🗑️ Permanently deletes a student record
  def destroy
    if @student.destroy
      # ✅ Redirects with success message on deletion
      redirect_to admins_dashboard_path, notice: 'Estudante excluído com sucesso.'
    else
      # ⚠️ Redirects with error message if deletion fails
      redirect_to admins_dashboard_path, alert: 'Erro ao excluir estudante.'
    end
  end

  # 📄📤 Exports all student data as a PDF report
  def export_pdf
    students = Student.all
    pdf = Prawn::Document.new

    render_logo(pdf) # 🖼️ Adds a logo to the PDF
    render_metadata(pdf, "Lista de estudantes", students.count) # 🧾 Adds metadata

    # 🧮 Constructs table with student data
    table_data = [["Nome", "Email", "Matrícula", "Turma"]] +
      students.map { |s| [s.first_name, s.email, s.enrollment_number, s.school_classes&.name] }

    pdf.table(table_data, header: true) # 📊 Renders the table
    render_footer(pdf) # 📎 Adds a footer

    # 📬 Sends the PDF as a downloadable file
    send_data pdf.render, filename: "relatorio_estudantes.pdf", type: "application/pdf"
  end

  private

  # 🔐 Strong parameters: allows only safe and permitted fields
  def student_params
    params.require(:student).permit(
      :first_name, :last_name, :email, :password,
      :enrollment_number, :enrollment_date,
      :cpf, :birth_date, :phone, :address
    )
  end

  # 🔄 Finds and sets the student based on ID param
  def set_student
    @student = Student.find(params[:id])
  end
end