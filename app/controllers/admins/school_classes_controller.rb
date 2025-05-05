class Admins::SchoolClassesController < ApplicationController

  # 📄 Loads in the helper to generate .pdf files
  include Pdf::ReportHelper

  # 🔒 Ensure only authenticated admins can access these actions
  before_action :authenticate_admin!

  # 📄 Load the school_class for edit and update actions
  before_action :set_school_class, only: [:edit, :update, :destroy]

  before_action :load_students, only: [:new, :edit, :create, :update]

  # 📄 Displays a list of all school classes
  def index
    @q = SchoolClass.ransack(params[:q])
    @school_classes = @q.result.page(params[:page]).per(20)
  end

  # 🆕 Shows the form to create a new school_class
  def new
    @school_class = SchoolClass.new
    @students = Student.all.order(:first_name)
    load_students
  end

  # 💾 Handles form submission to create a new school_class
  def create
    @school_class = SchoolClass.new(school_class_params)
    load_students

    if @school_class.save
      # ✅ Redirect on success with a notice
      redirect_to admins_dashboard_path, notice: 'Turma criada com sucesso.'
    else
      # ⚠️ Render form again with errors if save fails
      flash.now[:alert] = 'Erro ao criar turma.'
      render :new, status: :unprocessable_entity
    end
  end

  # ✏️ Shows the form to edit an existing school_class
  def edit
  end

  # 💾 Handles form submission to update an existing school_class
  def update
    if @school_class.update(school_class_params)
      # ✅ Redirect on success with a notice
      redirect_to admins_dashboard_path, notice: 'Turma atualizada com sucesso.'
    else
      # ⚠️ Render form again with errors if update fails
      flash.now[:alert] = 'Erro ao atualizar estudante.'
      render :edit, status: :unprocessable_entity
    end
  end

  # 🗑️ Deletes a school_class from the database
  def destroy
    if @school_class.destroy
      # ✅ Redirect on success with a notice
      redirect_to admins_dashboard_path, notice: 'Turma excluída com sucesso.'
    else
      # ⚠️ Redirect with error message if deletion fails
      redirect_to admins_dashboard_path, alert: 'Erro ao excluir turma.'
    end
  end

  def export_pdf
    school_classes = SchoolClass.all
    pdf = Prawn::Document.new

    render_logo(pdf) # 🖼️ Adds a logo to the PDF
    render_metadata(pdf, "Lista de turmas", school_classes.count) # 🧾 Adds metadata

    # 🧮 Constructs table with school class data
    table_data = [["Nome", "Código"]] +
      school_classes.map { |s| [s.name, s.registration_number] }

    pdf.table(table_data, header: true) # 📊 Renders the table
    render_footer(pdf) # 📎 Adds a footer

    # 📬 Sends the PDF as a downloadable file
    send_data pdf.render, filename: "relatorio_turmas.pdf", type: "application/pdf"
  end

  private

  # 🔐 Only allow permitted fields
  def school_class_params
    params.require(:school_class).permit(
      :name, :year, :registration_date, :shift, :education_level, :grade,
      student_ids: []
    )
  end

  # 🔄 Set school_class for edit, update, and destroy actions
  def set_school_class
    @school_class = SchoolClass.find(params[:id])
  end

  def load_students
    @students = Student.all
  end
end
