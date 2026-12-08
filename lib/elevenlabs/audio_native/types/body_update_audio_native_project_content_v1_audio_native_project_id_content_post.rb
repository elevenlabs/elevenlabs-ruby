# frozen_string_literal: true

module Elevenlabs
  module AudioNative
    module Types
      class BodyUpdateAudioNativeProjectContentV1AudioNativeProjectIDContentPost < ::Elevenlabs::Internal::Types::Model
        # The ID of the project to be used. You can use the [List projects](/docs/api-reference/studio/get-projects) endpoint to list all the available projects.
        field :project_id, -> { String }, optional: false, nullable: false
        # Either txt or HTML input file containing the article content. HTML should be formatted as follows '&lt;html&gt;&lt;body&gt;&lt;div&gt;&lt;p&gt;Your content&lt;/p&gt;&lt;h5&gt;More of your content&lt;/h5&gt;&lt;p&gt;Some more of your content&lt;/p&gt;&lt;/div&gt;&lt;/body&gt;&lt;/html&gt;'
        field :file, -> { String }, optional: true, nullable: false
        # Whether to auto convert the project to audio or not.
        field :auto_convert, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Whether to auto publish the new project snapshot after it's converted.
        field :auto_publish, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

        def self.load(str)
          coerce(::JSON.parse(str, symbolize_names: true))
        end

        def self.dump(value)
          coerced = coerce(value)
          ::JSON.generate(coerced.nil? || !coerced.respond_to?(:to_h) ? coerced : coerced.to_h)
        end
      end
    end
  end
end
