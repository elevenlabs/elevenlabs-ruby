# frozen_string_literal: true

module Elevenlabs
  module Agents
    module OutboundCampaigns
      module Leads
        module Types
          class AddLeadsRequest < ::Elevenlabs::Internal::Types::Model
            field :campaign_id, -> { String }, optional: false, nullable: false
            # Who to add. A recipient whose `id` the campaign already has is skipped, so retrying a request with ids is safe. Recipients without an `id` are always added.
            field :recipients, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SubmitCampaignRecipient] }, optional: false, nullable: false

            def validate!
              ::Elevenlabs::Validator.validate_array!(recipients, 'recipients', min_items: 1, max_items: 10_000)
            end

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
