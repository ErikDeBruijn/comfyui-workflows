require "comfyui"
require_relative "comfyui_workflows/version"
require_relative "comfyui_workflows/registry"
require_relative "comfyui_workflows/workflow"
require_relative "comfyui_workflows/parameter_injector"

module ComfyUI
  module Workflows
    class << self
      def registry
        @registry ||= Registry.new
      end

      def register(name, &block)
        registry.register(name, &block)
      end

      def run(name, **params, &block)
        registry.run(name, **params, &block)
      end

      def workflows
        registry.workflows
      end

      def load_builtins!
        Dir.glob(File.join(__dir__, "comfyui_workflows/workflows/*.rb")).each { |f| require f }
      end
    end
  end
end

ComfyUI::Workflows.load_builtins!
