# frozen_string_literal: true

module Elevenlabs
  module Agents
    module OutboundCampaigns
      module Types
        class SubmitCampaignRequest < ::Elevenlabs::Internal::Types::Model
          # The campaign's name.
          field :call_name, -> { String }, optional: false, nullable: false
          # The agent that places the calls.
          field :agent_id, -> { String }, optional: false, nullable: false
          # Who to call. Each recipient becomes a lead of the campaign.
          field :recipients, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SubmitCampaignRecipient] }, optional: false, nullable: false
          # When to start calling; omit to start now. Calls still wait for the next calling window.
          field :scheduled_time_unix, -> { Integer }, optional: true, nullable: true
          # IANA timezone to read the calling windows in, overriding the policy's.
          field :timezone, -> { String }, optional: true, nullable: true
          # The agent branch to call with.
          field :branch_id, -> { String }, optional: true, nullable: true
          # The environment to resolve the agent's environment variables in.
          field :environment, -> { String }, optional: true, nullable: true
          # The most calls to place at once.
          field :target_concurrency_limit, -> { Integer }, optional: true, nullable: true
          # Makes the request safe to retry: a repeat with the same key returns the campaign it created.
          field :idempotency_key, -> { String }, optional: true, nullable: true
          # Policy to snapshot onto the campaign. When set, it wins over the workspace default and any per-agent override; when omitted, the workspace configuration must exist and supplies the policy.
          field :policy, -> { ::Elevenlabs::Types::PolicyConfigInput }, optional: true, nullable: false
          # `simple` runs one attempt per recipient with always-on calling windows and nothing collected, and cannot be combined with `policy`. `advanced` uses `policy` or the workspace configuration, and is the default for phone campaigns.
          field :variant, -> { ::Elevenlabs::Types::CampaignVariant }, optional: true, nullable: false
          field :channel_config, -> { ::Elevenlabs::Agents::OutboundCampaigns::Types::SubmitCampaignRequestChannelConfig }, optional: false, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_string!(call_name, 'call_name', min_length: 1, max_length: 256)
            ::Elevenlabs::Validator.validate_string!(agent_id, 'agent_id', min_length: 1, max_length: 256)
            ::Elevenlabs::Validator.validate_array!(recipients, 'recipients', min_items: 1, max_items: 10_000)
            ::Elevenlabs::Validator.validate_integer!(scheduled_time_unix, 'scheduled_time_unix', min: 0)
            ::Elevenlabs::Validator.validate_string!(branch_id, 'branch_id', max_length: 256)
            ::Elevenlabs::Validator.validate_string!(environment, 'environment', max_length: 256)
            ::Elevenlabs::Validator.validate_integer!(target_concurrency_limit, 'target_concurrency_limit', min: 1)
            ::Elevenlabs::Validator.validate_string!(idempotency_key, 'idempotency_key', min_length: 1, max_length: 256)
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
