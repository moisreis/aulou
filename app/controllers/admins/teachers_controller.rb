class Admins::TeachersController < ApplicationController

  # 📄 Loads in the helper to generate .pdf files
  include Pdf::ReportHelper

  # 🔒 Ensure only authenticated admins can access these actions
  before_action :authenticate_admin!

  # 📄 Load the teacher for edit and update actions
  before_action :set_teacher, only: [:edit, :update, :destroy]

  # 📄 Displays a list of all teachers
  def index
    @q = Teacher.ransack(params[:q])
    @teachers = @q.result.page(params[:page]).per(20)
  end

  # 🆕 Shows the form to create a new teacher
  def new
    @teacher = Teacher.new
  end

  # 💾 Handles form submission to create a new teacher
  def create
    @teacher = Teacher.new(teacher_params)

    if @teacher.save
      # ✅ Redirect on success with a notice
      redirect_to admins_dashboard_path, notice: 'Estudante criado com sucesso.'
    else
      # ⚠️ Render form again with errors if save fails
      flash.now[:alert] = 'Erro ao criar estudante.'
      render :new, status: :unprocessable_entity
    end
  end

  # ✏️ Shows the form to edit an existing teacher
  def edit
  end

  # 💾 Handles form submission to update an existing teacher
  def update
    if @teacher.update(teacher_params)
      # ✅ Redirect on success with a notice
      redirect_to admins_dashboard_path, notice: 'Estudante atualizado com sucesso.'
    else
      # ⚠️ Render form again with errors if update fails
      flash.now[:alert] = 'Erro ao atualizar estudante.'
      render :edit, status: :unprocessable_entity
    end
  end

  # 🗑️ Deletes a teacher from the database
  def destroy
    if @teacher.destroy
      # ✅ Redirect on success with a notice
      redirect_to admins_dashboard_path, notice: 'Estudante excluído com sucesso.'
    else
      # ⚠️ Redirect with error message if deletion fails
      redirect_to admins_dashboard_path, alert: 'Erro ao excluir estudante.'
    end
  end

  def export_pdf
    teachers = Teacher.all
    pdf = Prawn::Document.new

    render_logo(pdf) # 🖼️ Adds a logo to the PDF
    render_metadata(pdf, "Lista de professores", teachers.count) # 🧾 Adds metadata

    # 🧮 Constructs table with teacher data
    table_data = [["Nome", "Email", "Registro"]] +
      teachers.map { |s| [s.first_name, s.email, s.registration_number] }

    pdf.table(table_data, header: true) # 📊 Renders the table
    render_footer(pdf) # 📎 Adds a footer

    # 📬 Sends the PDF as a downloadable file
    send_data pdf.render, filename: "relatorio_professores.pdf", type: "application/pdf"
  end

  private

  # 🔐 Only allow permitted fields
  def teacher_params
    params.require(:teacher).permit(
      :first_name, :last_name, :email, :password,
      :registration_number, :registration_date,
      :cpf, :birth_date, :phone, :address
    )
  end

  # 🔄 Set teacher for edit, update, and destroy actions
  def set_teacher
    @teacher = Teacher.find(params[:id])
  end
end
