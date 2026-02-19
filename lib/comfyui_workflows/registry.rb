module ComfyUI
  module Workflows
    class Registry
      def initialize
        @workflows = {}
      end

      def register(name, &block)
        workflow = Workflow.new(name)
        block.call(workflow)
        @workflows[name.to_sym] = workflow
      end

      def run(name, **params, &block)
        workflow = @workflows.fetch(name.to_sym) do
          raise ComfyUI::Error, "Unknown workflow: #{name}. Available: #{@workflows.keys.join(', ')}"
        end
        workflow.run(**params, &block)
      end

      def workflows
        @workflows.keys
      end
    end
  end
end
