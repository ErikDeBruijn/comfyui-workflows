ComfyUI::Workflows.register(:image_to_svg) do |w|
  w.desc "Vectorize a raster image to SVG using VTracer"
  w.template File.expand_path("image_to_svg.json", __dir__)
  w.output_type "image/svg+xml"

  w.params do |p|
    { image: p.fetch(:image) }
  end

  w.output_finder do |outputs|
    outputs.each_value do |node_output|
      if node_output["saved_svg"]
        filename = node_output["saved_svg"]
        filename = filename.join if filename.is_a?(Array)
        break({ "filename" => filename, "subfolder" => "", "type" => "output" })
      end

      %w[svg files images].each do |key|
        files = node_output[key]
        next unless files.is_a?(Array) && files.any?

        svg = files.find { |f| f["filename"]&.end_with?(".svg") }
        break(svg || files.first) if svg || files.any?
      end
    end
  end
end
