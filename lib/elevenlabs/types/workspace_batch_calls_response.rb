# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkspaceBatchCallsResponse < ::Elevenlabs::Internal::Types::Model
      field :batch_calls, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::BatchCallResponse] }, optional: false, nullable: false
      # The next document, used to paginate through the batch calls
      field :next_doc, -> { String }, optional: true, nullable: true
      # Whether there are more batch calls to paginate through
      field :has_more, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
