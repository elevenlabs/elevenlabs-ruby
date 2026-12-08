# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Voices
    module Pvc
      module Samples
        module Speakers
          class Client
            def initialize(client:)
              @client = client
            end

            # Retrieve the status of the speaker separation process and the list of detected speakers if complete.
            #
            # @param voice_id [String] Voice ID to be used, you can use https://api.elevenlabs.io/v1/voices to list all the available voices.
            # @param sample_id [String] Sample ID to be used
            # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
            # @return [::Elevenlabs::Types::SpeakerSeparationResponseModel]
            # @raise [ArgumentError] A required path parameter is missing or empty.
            # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
            def get(request_options: {}, **params)
              params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
              raise ArgumentError, 'missing keyword: :voice_id' if params[:voice_id].to_s.empty?
              raise ArgumentError, 'missing keyword: :sample_id' if params[:sample_id].to_s.empty?
              request = ::Elevenlabs::Internal::JSON::Request.new(
                base_url: request_options[:base_url],
                method: 'GET',
                path: "v1/voices/pvc/#{URI.encode_uri_component(params[:voice_id].to_s)}/samples/#{URI.encode_uri_component(params[:sample_id].to_s)}/speakers",
                request_options: request_options,
              )
              response = @client.send(request)
              code = response.code.to_i
              if code.between?(200, 299)
                result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::SpeakerSeparationResponseModel.load(body) }
                result.validate! if result.respond_to?(:validate!)
                result
              else
                error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
                error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
                raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
              end
            end

            # Start speaker separation process for a sample
            #
            # @param voice_id [String] Voice ID to be used, you can use https://api.elevenlabs.io/v1/voices to list all the available voices.
            # @param sample_id [String] Sample ID to be used
            # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
            # @return [::Elevenlabs::Types::StartSpeakerSeparationResponseModel]
            # @raise [ArgumentError] A required path parameter is missing or empty.
            # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
            def separate(request_options: {}, **params)
              params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
              raise ArgumentError, 'missing keyword: :voice_id' if params[:voice_id].to_s.empty?
              raise ArgumentError, 'missing keyword: :sample_id' if params[:sample_id].to_s.empty?
              request = ::Elevenlabs::Internal::JSON::Request.new(
                base_url: request_options[:base_url],
                method: 'POST',
                path: "v1/voices/pvc/#{URI.encode_uri_component(params[:voice_id].to_s)}/samples/#{URI.encode_uri_component(params[:sample_id].to_s)}/separate-speakers",
                request_options: request_options,
              )
              response = @client.send(request)
              code = response.code.to_i
              if code.between?(200, 299)
                result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::StartSpeakerSeparationResponseModel.load(body) }
                result.validate! if result.respond_to?(:validate!)
                result
              else
                error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
                error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
                raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
              end
            end

            def audio
              @audio ||= Audio::Client.new(client: @client)
            end
          end
        end
      end
    end
  end
end
