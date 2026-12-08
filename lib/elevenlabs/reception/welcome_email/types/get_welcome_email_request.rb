# frozen_string_literal: true

module Elevenlabs
  module Reception
    module WelcomeEmail
      module Types
        class GetWelcomeEmailRequest < ::Elevenlabs::Internal::Types::Model
          field :language, -> { ::Elevenlabs::Reception::WelcomeEmail::Types::GetWelcomeEmailRequestLanguage }, optional: true, nullable: true
        end
      end
    end
  end
end
