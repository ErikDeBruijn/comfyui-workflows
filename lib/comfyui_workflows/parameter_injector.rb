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
          class_type = node['class_type'] || ''

          params.each do |key, value|
            case key.to_s
            when 'prompt'
              inject_prompt(node, title, value)
            when 'width'
              node['inputs']['width'] = value if node['inputs'].key?('width')
            when 'height'
              node['inputs']['height'] = value if node['inputs'].key?('height')
            when 'steps'
              inject_steps(node, class_type, value)
            when 'seed'
              inject_seed(node, class_type, value)
            when 'length'
              node['inputs']['length'] = value if node['inputs'].key?('length')
            when 'audio_prompt'
              node['inputs']['prompt'] = value if class_type.include?('MMAudio')
            when 'image'
              node['inputs']['image'] = value if class_type.include?('LoadImage')
            end
          end
        end

        workflow
      end

      def inject_prompt(node, title, value)
        return unless title.include?('prompt') || title.include?('clip')
        return if title.include?('negative')

        node['inputs']['text'] = value if node['inputs'].key?('text')
      end

      def inject_steps(node, class_type, value)
        return unless node['inputs'].key?('steps')
        return if class_type.include?('MMAudio')

        node['inputs']['steps'] = value

        return unless class_type == 'KSamplerAdvanced'

        half = value / 2
        if node['inputs']['add_noise'] == 'enable'
          node['inputs']['end_at_step'] = half
        elsif node['inputs']['add_noise'] == 'disable'
          node['inputs']['start_at_step'] = half
        end
      end

      def inject_seed(node, class_type, value)
        if node['inputs'].key?('seed')
          node['inputs']['seed'] = value
        end

        return unless node['inputs'].key?('noise_seed')

        # Only set noise_seed on the high-noise sampler (add_noise: "enable")
        if class_type == 'KSamplerAdvanced'
          node['inputs']['noise_seed'] = value if node['inputs']['add_noise'] == 'enable'
        else
          node['inputs']['noise_seed'] = value
        end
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
