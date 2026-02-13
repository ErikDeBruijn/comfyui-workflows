# ComfyUI Workflows

Reusable workflow templates for [ComfyUI](https://github.com/comfyanonymous/ComfyUI). Built on top of the [comfyui](https://github.com/erikdebruijn/comfyui-ruby) Ruby client.

## Installation

```bash
bundle add comfyui-workflows --github erikdebruijn/comfyui-workflows
```

## Built-in Workflows

- **text_to_image** — Flux.1-dev text-to-image generation
- **image_to_svg** — VTracer raster-to-SVG vectorization

```ruby
require "comfyui_workflows"

result = ComfyUI::Workflows.run(:text_to_image, prompt: "a friendly robot", width: 512, height: 512)
File.binwrite("output.png", result[:data])

uploaded = ComfyUI.upload_image(result[:data], filename: "robot.png")
svg = ComfyUI::Workflows.run(:image_to_svg, image: uploaded)
File.binwrite("output.svg", svg[:data])
```

## Custom Workflows

Register your own workflows with a JSON template:

```ruby
ComfyUI::Workflows.register(:my_workflow) do |w|
  w.desc "My custom workflow"
  w.template "/path/to/workflow.json"
  w.output_type "image/png"

  w.params do |p|
    { prompt: p.fetch(:prompt), seed: p.fetch(:seed, rand(0..2**32)) }
  end
end

result = ComfyUI::Workflows.run(:my_workflow, prompt: "hello world")
```

## CLI

```bash
comfyui-generate "a rocket ship icon, flat design"
comfyui-vectorize output.png
```

## Workflow Setup

Each built-in workflow requires specific ComfyUI custom nodes and models. See the `workflows/` directory for setup guides:

- [text_to_image setup](workflows/text_to_image.md)
- [image_to_svg setup](workflows/image_to_svg.md)

## License

MIT
