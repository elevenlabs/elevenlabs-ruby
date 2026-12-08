# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module Versions
      class Client
        def initialize(client:)
          @client = client
        end

        # Get metadata for a specific agent version
        #
        # @param agent_id [String] The id of an agent. This is returned on agent creation.
        # @param version_id [String] Unique identifier for the version.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::AgentVersionMetadata]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :agent_id' if params[:agent_id].to_s.empty?
          raise ArgumentError, 'missing keyword: :version_id' if params[:version_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/agents/#{URI.encode_uri_component(params[:agent_id].to_s)}/versions/#{URI.encode_uri_component(params[:version_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AgentVersionMetadata.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end
      end
    end
  end
end
