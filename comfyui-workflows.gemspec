require_relative "lib/comfyui_workflows/version"

Gem::Specification.new do |spec|
  spec.name = "comfyui-workflows"
  spec.version = ComfyUI::Workflows::VERSION
  spec.authors = ["Erik de Bruijn"]
  spec.email = ["erik@erikdebruijn.nl"]

  spec.summary = "Workflow templates and helpers for ComfyUI"
  spec.description = "Reusable workflow templates for ComfyUI: text-to-image (Flux.1-dev), image-to-SVG (VTracer), and helpers to bootstrap custom workflows."
  spec.homepage = "https://github.com/erikdebruijn/comfyui-workflows"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir.glob("{lib,bin,workflows}/**/*") + %w[comfyui-workflows.gemspec Gemfile LICENSE.txt README.md]
  spec.bindir = "bin"
  spec.executables = Dir.glob("bin/*").map { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "comfyui", ">= 0.1.0"
end
