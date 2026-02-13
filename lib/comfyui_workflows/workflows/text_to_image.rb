ComfyUI::Workflows.register(:text_to_image) do |w|
  w.desc "Generate an image from a text prompt using Flux.1-dev"
  w.template File.expand_path("text_to_image.json", __dir__)
  w.output_type "image/png"

  w.params do |p|
    {
      prompt: p.fetch(:prompt),
      width: p.fetch(:width, 512),
      height: p.fetch(:height, 512),
      steps: p.fetch(:steps, 20),
      seed: p.fetch(:seed, rand(0..2**32))
    }
  end

  w.output_finder do |outputs|
    outputs.each_value do |node_output|
      images = node_output["images"]
      next unless images.is_a?(Array) && images.any?
      break images.first
    end
  end
end
