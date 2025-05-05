module Pdf
  module ReportHelper
    # 🖼️ Renders the logo image at the top of the PDF
    # Example: pdf.image "app/assets/images/logo.png", width: 100
    def render_logo(pdf)
      # Example implementation (customize as needed)
      # logo_path = Rails.root.join("app", "assets", "images", "logo.png")
      # pdf.image logo_path, height: 50 if File.exist?(logo_path)
    end

    # 📝 Renders the report title and total record count
    def render_metadata(pdf, title, count)
      pdf.move_down 10
      pdf.text title, size: 18, style: :bold
      pdf.text "Total: #{count} registros"
      pdf.move_down 10
    end

    # 🖋️ Renders the footer with the generation timestamp
    def render_footer(pdf)
      pdf.move_down 20
      pdf.text "Gerado em: #{I18n.l(Time.zone.now, format: :long)}", size: 10, align: :right
    end
  end
end