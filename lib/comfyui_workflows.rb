require "comfyui"
require_relative "comfyui_workflows/version"
require_relative "comfyui_workflows/registry"
require_relative "comfyui_workflows/workflow"
require_relative "comfyui_workflows/parameter_injector"

module ComfyuiWorkflows
  class << self
    def registry
      @registry ||= Registry.new
    end

    def register(name, &block)
      registry.register(name, &block)
    end

    def run(name, **params)
      registry.run(name, **params)
    end

    def workflows
      registry.workflows
    end

    def load_builtins!
      Dir.glob(File.join(__dir__, "comfyui_workflows/workflows/*.rb")).each { |f| require f }
    end
  end
end

ComfyuiWorkflows.load_builtins!
