# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Exotel
      class Client
        def initialize(client:)
          @client = client
        end

        # Handle an outbound call via Exotel Connect API
        #
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::Exotel::Types::BodyHandleAnOutboundCallViaExotelV1ConvaiExotelOutboundCallPost}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ExotelOutboundCallResponse]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def outbound_call(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          request_body = ::Elevenlabs::Agents::Exotel::Types::BodyHandleAnOutboundCallViaExotelV1ConvaiExotelOutboundCallPost.new(params)
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: 'v1/convai/exotel/outbound-call',
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ExotelOutboundCallResponse.load(body) }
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
