# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Tokens
    module SingleUse
      class Client
        def initialize(client:)
          @client = client
        end

        # Generate a time limited single-use token with embedded authentication for frontend clients.
        #
        # @param token_type [String]
        # @param max_session_duration_seconds [Integer, nil] Closes the realtime transcription session opened with this token after this many seconds. Only for realtime_scribe tokens.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::SingleUseTokenResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def create(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :token_type' if params[:token_type].to_s.empty?
          query_params = {}
          query_params['max_session_duration_seconds'] = params[:max_session_duration_seconds] if params.key?(:max_session_duration_seconds)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/single-use-token/#{URI.encode_uri_component(params[:token_type].to_s)}",
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::SingleUseTokenResponseModel.load(body) }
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
