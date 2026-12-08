# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Voices
    module Samples
      module Audio
        class Client
          def initialize(client:)
            @client = client
          end

          # Returns the audio corresponding to a sample attached to a voice.
          #
          # Returns a lazy, single-use Enumerator of the response body as binary chunks. The request is sent
          # on the first iteration and each chunk is yielded as it arrives, so playback or a file write can
          # start before the server has finished. `read` on the Enumerator returns the whole body as one
          # binary String. A non-2xx response raises its typed error from the first iteration or `read`, not
          # from this call.
          #
          # @return [Enumerator]
          # @param voice_id [String] ID of the voice to be used. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
          # @param sample_id [String] ID of the sample to be used. You can use the [Get voices](/docs/api-reference/voices/get) endpoint list all the available samples for a voice.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def get(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :voice_id' if params[:voice_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :sample_id' if params[:sample_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/voices/#{URI.encode_uri_component(params[:voice_id].to_s)}/samples/#{URI.encode_uri_component(params[:sample_id].to_s)}/audio",
              accept: 'audio/*',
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
end
