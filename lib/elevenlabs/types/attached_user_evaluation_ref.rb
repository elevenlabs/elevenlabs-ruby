# frozen_string_literal: true

module Elevenlabs
  module Types
    class AttachedUserEvaluationRef < ::Elevenlabs::Internal::Types::Model
      field :source, -> { ::Elevenlabs::Types::AttachedUserEvaluationRefSource }, optional: false, nullable: false
      # Id of the referenced user evaluation item.
      field :analysis_item_id, -> { String }, optional: false, nullable: false
      # Primary item version whose result feeds scoring. 'latest' tracks the item's latest published version.
      field :version_id, -> { String }, optional: true, nullable: false
      # Extra item versions to also run for comparison (A/B). These are executed and stored but excluded from scoring; the primary version_id is the one that scores.
      field :additional_version_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      field :scope, -> { ::Elevenlabs::Types::AnalysisScope }, optional: true, nullable: false
      # Optional relative weight for aggregate scoring.
      field :weight, -> { Float }, optional: true, nullable: true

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
