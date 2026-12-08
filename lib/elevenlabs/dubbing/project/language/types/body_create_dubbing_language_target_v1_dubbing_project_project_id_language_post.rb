# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Project
      module Language
        module Types
          class BodyCreateDubbingLanguageTargetV1DubbingProjectProjectIDLanguagePost < ::Elevenlabs::Internal::Types::Model
            # Identifier of the parent dubbing project.
            field :project_id, -> { String }, optional: false, nullable: false
            # BCP-47 language tag to dub the project into (for example, `fr` or `es-MX`). Must be one of the [languages the project's dubbing model supports](https://elevenlabs.io/docs/help-center/product/dubbing/which-languages-are-supported-in-dubbing), and a region-qualified tag must be one of the supported dialects.
            field :target_language, -> { String }, optional: false, nullable: false
            # Voice settings applied to every speaker in this language. Omit to use the defaults.
            field :voice_settings, -> { ::Elevenlabs::Types::DubbingVoiceSettings }, optional: true, nullable: false
            # Enterprise only. Optional translations to use instead of machine translation. A map from each source segment's `external_id` (or its `id`, if you supplied none) to the translated text; every source segment must be covered exactly once. At most 20,000 entries, totaling at most 4 MiB of text. See [Bring your own transcript](https://elevenlabs.io/docs/eleven-api/guides/how-to/dubbing/bring-your-own-transcript).
            field :translations, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: true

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
  end
end
