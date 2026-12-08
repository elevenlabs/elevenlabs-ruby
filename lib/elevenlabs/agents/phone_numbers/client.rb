# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module PhoneNumbers
      class Client
        def initialize(client:)
          @client = client
        end

        # Retrieve all Phone Numbers
        #
        # @param provider [String, nil] Filter by telephony provider
        # @param agent_id [String, nil] Filter by assigned agent ID
        # @param branch_id [String, nil] Filter by assigned branch ID
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [Array<::Elevenlabs::Agents::PhoneNumbers::Types::ListPhoneNumbersResponseItem>]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['provider'] = params[:provider] if params.key?(:provider)
          query_params['agent_id'] = params[:agent_id] if params.key?(:agent_id)
          query_params['branch_id'] = params[:branch_id] if params.key?(:branch_id)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/convai/phone-numbers',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Agents::PhoneNumbers::Types::ListPhoneNumbersResponseItem].coerce(::JSON.parse(body, symbolize_names: false)) }
            result&.each { |item| item.validate! if item.respond_to?(:validate!) }
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Import Phone Number from provider configuration (Twilio, Exotel, or SIP trunk)
        #
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::PhoneNumbers::Types::CreatePhoneNumbersRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::CreatePhoneNumberResponseModel]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def create(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: 'v1/convai/phone-numbers',
            body: ::Elevenlabs::Agents::PhoneNumbers::Types::CreatePhoneNumbersRequest.coerce(params).then { |c| !c.nil? && !c.is_a?(::Array) && c.respond_to?(:to_h) ? c.to_h : c },
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::CreatePhoneNumberResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Retrieve Phone Number details by ID
        #
        # @param phone_number_id [String] The phone number ID. This is returned when a phone number is imported.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Agents::PhoneNumbers::Types::GetPhoneNumbersResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :phone_number_id' if params[:phone_number_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/phone-numbers/#{URI.encode_uri_component(params[:phone_number_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Agents::PhoneNumbers::Types::GetPhoneNumbersResponse.load!(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Update assigned agent of a phone number
        #
        # @param phone_number_id [String] The phone number ID. This is returned when a phone number is imported.
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::PhoneNumbers::Types::UpdatePhoneNumberRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Agents::PhoneNumbers::Types::UpdatePhoneNumbersResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def update(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :phone_number_id' if params[:phone_number_id].to_s.empty?
          request_body = ::Elevenlabs::Agents::PhoneNumbers::Types::UpdatePhoneNumberRequest.new(params.except(:phone_number_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'PATCH',
            path: "v1/convai/phone-numbers/#{URI.encode_uri_component(params[:phone_number_id].to_s)}",
            body: request_body.to_h.except('phone_number_id'),
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Agents::PhoneNumbers::Types::UpdatePhoneNumbersResponse.load!(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Delete Phone Number by ID
        #
        # @param phone_number_id [String] The phone number ID. This is returned when a phone number is imported.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [Object]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def delete(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :phone_number_id' if params[:phone_number_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'DELETE',
            path: "v1/convai/phone-numbers/#{URI.encode_uri_component(params[:phone_number_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::JSON.parse(body) }
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Retrieve a page of Phone Numbers
        #
        # @param page_size [Integer, nil] Number of phone numbers per page
        # @param search [String, nil] Filter by phone number ID, label, or phone number. A phone number ID must match exactly; label and phone number matching is a case-insensitive substring.
        # @param label [String, nil] Filter by label. Matching is a case-insensitive substring.
        # @param phone_number [String, nil] Filter by phone number
        # @param provider [String, nil] Filter by telephony provider
        # @param supports_outbound [Boolean, nil] Filter by whether the phone number can place outbound calls
        # @param agent_id [String, nil] Filter by assigned agent ID
        # @param branch_id [String, nil] Filter by assigned branch ID
        # @param sort_by [String, nil] The field to sort the results by
        # @param sort_direction [String, nil] The direction to sort the results
        # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetPhoneNumbersPageResponseModel]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list_v2(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['page_size'] = params[:page_size] if params.key?(:page_size)
          query_params['search'] = params[:search] if params.key?(:search)
          query_params['label'] = params[:label] if params.key?(:label)
          query_params['phone_number'] = params[:phone_number] if params.key?(:phone_number)
          query_params['provider'] = params[:provider] if params.key?(:provider)
          query_params['supports_outbound'] = params[:supports_outbound] if params.key?(:supports_outbound)
          query_params['agent_id'] = params[:agent_id] if params.key?(:agent_id)
          query_params['branch_id'] = params[:branch_id] if params.key?(:branch_id)
          query_params['sort_by'] = params[:sort_by] if params.key?(:sort_by)
          query_params['sort_direction'] = params[:sort_direction] if params.key?(:sort_direction)
          query_params['cursor'] = params[:cursor] if params.key?(:cursor)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/convai/v2/phone-numbers',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetPhoneNumbersPageResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get SIP messages for a phone number
        #
        # @param phone_number_id [String] The phone number ID. This is returned when a phone number is imported.
        # @param page_size [Integer, nil]
        # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetSipLogMessagesResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get_sip_messages(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :phone_number_id' if params[:phone_number_id].to_s.empty?
          query_params = {}
          query_params['page_size'] = params[:page_size] if params.key?(:page_size)
          query_params['cursor'] = params[:cursor] if params.key?(:cursor)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/phone-numbers/#{URI.encode_uri_component(params[:phone_number_id].to_s)}/sip-messages",
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetSipLogMessagesResponse.load(body) }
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
