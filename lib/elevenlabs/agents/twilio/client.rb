# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Twilio
      class Client
        def initialize(client:)
          @client = client
        end

        # Handle an outbound call via Twilio
        #
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::Twilio::Types::BodyHandleAnOutboundCallViaTwilioV1ConvaiTwilioOutboundCallPost}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::TwilioOutboundCallResponse]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def outbound_call(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          request_body = ::Elevenlabs::Agents::Twilio::Types::BodyHandleAnOutboundCallViaTwilioV1ConvaiTwilioOutboundCallPost.new(params)
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: 'v1/convai/twilio/outbound-call',
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::TwilioOutboundCallResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Register a Twilio call and return TwiML to connect the call
        #
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::Twilio::Types::BodyRegisterATwilioCallAndReturnTwiMlV1ConvaiTwilioRegisterCallPost}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [Object]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def register_call(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          request_body = ::Elevenlabs::Agents::Twilio::Types::BodyRegisterATwilioCallAndReturnTwiMlV1ConvaiTwilioRegisterCallPost.new(params)
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: 'v1/convai/twilio/register-call',
            body: request_body.to_h,
            accept: 'text/html',
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            response.body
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
