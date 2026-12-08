# frozen_string_literal: true

module Elevenlabs
  module Types
    class LeadsProgress < ::Elevenlabs::Internal::Types::Model
      field :total, -> { Integer }, optional: false, nullable: false
      # Unfinished leads whose first call hasn't been placed yet.
      field :uncalled, -> { Integer }, optional: false, nullable: false
      # Unfinished leads whose next call an attention item holds back.
      field :leads_needing_attention, -> { Integer }, optional: false, nullable: false
      # Other unfinished leads: a call under way, awaiting analysis or a follow-up.
      field :active, -> { Integer }, optional: false, nullable: false
      # Leads that won't be called again.
      field :finished, -> { Integer }, optional: false, nullable: false
      # Finished leads by why they finished. Missing keys mean none.
      field :finished_by_disposition, -> { ::Elevenlabs::Internal::Types::Hash[String, Integer] }, optional: false, nullable: false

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
