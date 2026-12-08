# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Dubbing
    module Transcripts
      class Client
        def initialize(client:)
          @client = client
        end

        # Fetch the transcript for one of the languages in a dub.
        # @deprecated
        #
        # @param dubbing_id [String] ID of the dubbing project.
        # @param language_code [String] ISO-693 language code to retrieve the transcript for. Use 'source' to fetch the transcript of the original media.
        # @param format_type [String] Format to return transcript in. For subtitles use either 'srt' or 'webvtt', and for a full transcript use 'json'. The 'json' format is not yet supported for Dubbing Studio.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::DubbingTranscriptsResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :dubbing_id' if params[:dubbing_id].to_s.empty?
          raise ArgumentError, 'missing keyword: :language_code' if params[:language_code].to_s.empty?
          raise ArgumentError, 'missing keyword: :format_type' if params[:format_type].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/dubbing/#{URI.encode_uri_component(params[:dubbing_id].to_s)}/transcripts/#{URI.encode_uri_component(params[:language_code].to_s)}/format/#{URI.encode_uri_component(params[:format_type].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::DubbingTranscriptsResponseModel.load(body) }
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
