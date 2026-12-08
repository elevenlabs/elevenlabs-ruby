# frozen_string_literal: true

module Elevenlabs
  module Types
    module BodyRegenerateDubbingTargetV1DubbingProjectProjectIDLanguageLanguageIDTranscriptRegeneratePost
      # BodyRegenerateDubbingTargetV1DubbingProjectProjectIDLanguageLanguageIDTranscriptRegeneratePost is an alias for Object

      # @option str [String]
      #
      # @return [untyped]
      def self.load(str)
        ::JSON.parse(str)
      end

      # @option value [untyped]
      #
      # @return [String]
      def self.dump(value)
        ::JSON.generate(value)
      end
    end
  end
end
