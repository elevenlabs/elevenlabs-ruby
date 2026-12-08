# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module UserMemory
      module Facts
        class Client
          def initialize(client:)
            @client = client
          end

          # Delete one thing this agent remembers about an end user, e.g. because it is wrong. Earlier and later values of the same fact are kept and listed separately in Export User Memory. The agent still reads the user's recent conversations verbatim, so it can come across it there until those conversations are erased with Erase User Memory or deleted with Delete Conversation.
          #
          # @param agent_id [String] The id of an agent.
          # @param fact_id [String] ID of the fact, as listed by Export User Memory.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [nil]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def delete(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :agent_id' if params[:agent_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :fact_id' if params[:fact_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'DELETE',
              path: "v1/convai/agents/#{URI.encode_uri_component(params[:agent_id].to_s)}/user-memory/facts/#{URI.encode_uri_component(params[:fact_id].to_s)}",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            return if code.between?(200, 299)

            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end
      end
    end
  end
end
