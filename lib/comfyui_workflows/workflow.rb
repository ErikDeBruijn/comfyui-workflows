# frozen_string_literal: true

module ComfyUI
  module Workflows
    class Workflow
      attr_reader :name, :description, :content_type

      def initialize(name)
        @name = name
      end

      def desc(text)
        @description = text
      end

      def template(path)
        @template_path = path
      end

      def template_json(json)
        @template_data = json
      end

      def output_type(type)
        @content_type = type
      end

      def params(&block)
        @param_builder = block
      end

      def output_finder(&block)
        @finder = block
      end

      def run(**params, &block)
        workflow = load_template
        inject_params = @param_builder ? @param_builder.call(params) : params
        workflow = ParameterInjector.inject(workflow, inject_params)

        prompt_id = ComfyUI.queue_prompt(workflow)
        outputs = ComfyUI.wait_for_completion(prompt_id, &block)

        output = @finder ? @finder.call(outputs) : default_find_output(outputs)
        raise ComfyUI::Error, "No output found for workflow #{@name}" unless output

        data = ComfyUI.download_output(
          output['filename'],
          subfolder: output['subfolder'] || '',
          type: output['type'] || 'output'
        )

        { filename: output['filename'], data: data, content_type: @content_type || 'application/octet-stream' }
      end

      private

      def load_template
        if @template_data
          @template_data.is_a?(String) ? JSON.parse(@template_data) : deep_dup(@template_data)
        elsif @template_path
          JSON.parse(File.read(@template_path))
        else
          raise ComfyUI::Error, "Workflow #{@name} has no template"
        end
      end

      def default_find_output(outputs)
        outputs.each_value do |node_output|
          %w[gifs images files].each do |key|
            files = node_output[key]
            return files.first if files.is_a?(Array) && files.any?
          end
        end
        nil
      end

      def deep_dup(obj)
        case obj
        when Hash then obj.transform_values { |v| deep_dup(v) }
        when Array then obj.map { |v| deep_dup(v) }
        else obj
        end
      end
    end
  end
end
