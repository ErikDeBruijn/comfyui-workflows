# frozen_string_literal: true

module ComfyUI
  module Workflows
    module ParameterInjector
      module_function

      def inject(workflow, params)
        workflow = deep_dup(workflow)

        workflow.each_value do |node|
          next unless node.is_a?(Hash) && node['inputs']

          title = node.dig('_meta', 'title')&.downcase || ''

          params.each do |key, value|
            case key.to_s
            when 'prompt'
              node['inputs']['text'] = value if title.include?('clip') || title.include?('prompt')
            when 'width'
              node['inputs']['width'] = value if node['inputs'].key?('width')
            when 'height'
              node['inputs']['height'] = value if node['inputs'].key?('height')
            when 'steps'
              node['inputs']['steps'] = value if node['inputs'].key?('steps')
            when 'seed'
              node['inputs']['seed'] = value if node['inputs'].key?('seed')
              node['inputs']['noise_seed'] = value if node['inputs'].key?('noise_seed')
            when 'length'
              node['inputs']['length'] = value if node['inputs'].key?('length')
            when 'audio_prompt'
              node['inputs']['prompt'] = value if node['class_type']&.include?('MMAudio')
            when 'image'
              node['inputs']['image'] = value if node['class_type']&.include?('LoadImage')
            end
          end
        end

        workflow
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
