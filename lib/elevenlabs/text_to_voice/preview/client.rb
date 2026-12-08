# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module TextToVoice
    module Preview
      class Client
        def initialize(client:)
          @client = client
        end

        # Stream a voice preview that was created via the /v1/text-to-voice/design endpoint.
        #
        # Returns a lazy, single-use Enumerator of the response body as binary chunks. The request is sent
        # on the first iteration and each chunk is yielded as it arrives, so playback or a file write can
        # start before the server has finished. `read` on the Enumerator returns the whole body as one
        # binary String. A non-2xx response raises its typed error from the first iteration or `read`, not
        # from this call.
        #
        # @return [Enumerator]
        # @param generated_voice_id [String] The generated_voice_id to stream.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def stream(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :generated_voice_id' if params[:generated_voice_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/text-to-voice/#{URI.encode_uri_component(params[:generated_voice_id].to_s)}/stream",
            accept: 'audio/mpeg',
            request_options: request_options,
          )
          ::Elevenlabs::Internal::Http::ByteStream.decode(@client, request) do |response|
            code = response.code.to_i
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end
      end
    end
  end
end
