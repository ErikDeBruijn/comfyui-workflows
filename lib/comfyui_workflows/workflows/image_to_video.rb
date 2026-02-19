# frozen_string_literal: true

ComfyUI::Workflows.register(:image_to_video) do |w|
  w.desc 'Generate a short video from an image using Wan 2.2 (MoE two-pass)'
  w.template File.expand_path('image_to_video.json', __dir__)
  w.output_type 'video/mp4'

  w.params do |p|
    {
      image: p.fetch(:image),
      prompt: p.fetch(:prompt),
      audio_prompt: p.fetch(:audio_prompt, p.fetch(:prompt)),
      width: p.fetch(:width, 832),
      height: p.fetch(:height, 480),
      length: p.fetch(:length, 81),
      steps: p.fetch(:steps, 14),
      seed: p.fetch(:seed, rand(0..2**32))
    }
  end

  w.output_finder do |outputs|
    outputs.each_value do |node_output|
      gifs = node_output['gifs']
      next unless gifs.is_a?(Array) && gifs.any?

      break gifs.first
    end
  end
end
