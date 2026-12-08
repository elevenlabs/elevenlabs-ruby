# frozen_string_literal: true

module Elevenlabs
  module AudioNative
    module Types
      class BodyCreatesAudioNativeEnabledProjectV1AudioNativePost < ::Elevenlabs::Internal::Types::Model
        # Project name.
        field :name, -> { String }, optional: false, nullable: false
        # (Deprecated) Image URL used in the player. If not provided, default image set in the Player settings is used.
        field :image, -> { String }, optional: true, nullable: true
        # Author used in the player and inserted at the start of the uploaded article. If not provided, the default author set in the Player settings is used.
        field :author, -> { String }, optional: true, nullable: true
        # Title used in the player and inserted at the top of the uploaded article. If not provided, the default title set in the Player settings is used.
        field :title, -> { String }, optional: true, nullable: true
        # (Deprecated) Whether to use small player or not. If not provided, default value set in the Player settings is used.
        field :small, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Text color used in the player. If not provided, default text color set in the Player settings is used.
        field :text_color, -> { String }, optional: true, nullable: true
        # Background color used in the player. If not provided, default background color set in the Player settings is used.
        field :background_color, -> { String }, optional: true, nullable: true
        # (Deprecated) Specifies for how many minutes to persist the session across page reloads. If not provided, default sessionization set in the Player settings is used.
        field :sessionization, -> { Integer }, optional: true, nullable: false
        # Voice ID used to voice the content. If not provided, default voice ID set in the Player settings is used.
        field :voice_id, -> { String }, optional: true, nullable: true
        # TTS Model ID used in the player. If not provided, default model ID set in the Player settings is used.
        field :model_id, -> { String }, optional: true, nullable: true
        # Either txt or HTML input file containing the article content. HTML should be formatted as follows '&lt;html&gt;&lt;body&gt;&lt;div&gt;&lt;p&gt;Your content&lt;/p&gt;&lt;h3&gt;More of your content&lt;/h3&gt;&lt;p&gt;Some more of your content&lt;/p&gt;&lt;/div&gt;&lt;/body&gt;&lt;/html&gt;'
        field :file, -> { String }, optional: true, nullable: false
        # Whether to auto convert the project to audio or not.
        field :auto_convert, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # This parameter controls text normalization with four modes: 'auto', 'on', 'apply_english' and 'off'.
        #     When set to 'auto', the system will automatically decide whether to apply text normalization
        #     (e.g., spelling out numbers). With 'on', text normalization will always be applied, while
        #     with 'off', it will be skipped. 'apply_english' is the same as 'on' but will assume that text is in English.
        field :apply_text_normalization, -> { ::Elevenlabs::AudioNative::Types::BodyCreatesAudioNativeEnabledProjectV1AudioNativePostApplyTextNormalization }, optional: true, nullable: true
        # A list of pronunciation dictionary locators (pronunciation_dictionary_id, version_id) encoded as a list of JSON strings for pronunciation dictionaries to be applied to the text. A list of json encoded strings is required as adding projects may occur through formData as opposed to jsonBody. To specify multiple dictionaries use multiple --form lines in your curl, such as --form 'pronunciation_dictionary_locators="{\"pronunciation_dictionary_id\":\"Vmd4Zor6fplcA7WrINey\",\"version_id\":\"hRPaxjlTdR7wFMhV4w0b\"}"' --form 'pronunciation_dictionary_locators="{\"pronunciation_dictionary_id\":\"JzWtcGQMJ6bnlWwyMo7e\",\"version_id\":\"lbmwxiLu4q6txYxgdZqn\"}"'.
        field :pronunciation_dictionary_locators, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false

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
