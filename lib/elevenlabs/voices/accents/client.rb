# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Accents
      class Client
        def initialize(client:)
          @client = client
        end

        # Gets the list of available accents in the shared voice library.
        #
        # @param language [String, nil] If provided, only accents for this language code are returned.
        # @param model_id [String, nil] If provided, returns the accents available for this model. Defaults to the most complete accent list when omitted.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetVoiceAccentsResponseModel]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['language'] = params[:language] if params.key?(:language)
          query_params['model_id'] = params[:model_id] if params.key?(:model_id)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/voices/accents',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetVoiceAccentsResponseModel.load(body) }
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
