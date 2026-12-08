# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module CustomerSupport
    module Tickets
      class Client
        def initialize(client:)
          @client = client
        end

        # List tickets
        #
        # @param page_size [Integer, nil]
        # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
        # @param search [String, nil]
        # @param status [Array<String>, nil]
        # @param priority [Array<String>, nil]
        # @param sla_status [Array<String>, nil]
        # @param deadline_status [Array<String>, nil]
        # @param requester_user_id [Array<String>, nil]
        # @param assignee_id [Array<String>, nil]
        # @param tag_ids [Array<String>, nil] Only return tickets with any of these tag IDs.
        # @param unassigned [Boolean, nil]
        # @param sort_by [String, nil] The field to sort the results by
        # @param sort_direction [String, nil] The direction to sort the results
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::PaginatedResultTicketListItemResponse]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['page_size'] = params[:page_size] if params.key?(:page_size)
          query_params['cursor'] = params[:cursor] if params.key?(:cursor)
          query_params['search'] = params[:search] if params.key?(:search)
          query_params['status'] = params[:status] if params.key?(:status)
          query_params['priority'] = params[:priority] if params.key?(:priority)
          query_params['sla_status'] = params[:sla_status] if params.key?(:sla_status)
          query_params['deadline_status'] = params[:deadline_status] if params.key?(:deadline_status)
          query_params['requester_user_id'] = params[:requester_user_id] if params.key?(:requester_user_id)
          query_params['assignee_id'] = params[:assignee_id] if params.key?(:assignee_id)
          query_params['tag_ids'] = params[:tag_ids] if params.key?(:tag_ids)
          query_params['unassigned'] = params[:unassigned] if params.key?(:unassigned)
          query_params['sort_by'] = params[:sort_by] if params.key?(:sort_by)
          query_params['sort_direction'] = params[:sort_direction] if params.key?(:sort_direction)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/support/tickets',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::PaginatedResultTicketListItemResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Create ticket
        #
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::CustomerSupport::Tickets::Types::CreateTicketRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetTicketResponse]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def create(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          request_body = ::Elevenlabs::CustomerSupport::Tickets::Types::CreateTicketRequest.new(params)
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: 'v1/support/tickets',
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetTicketResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Create ticket message
        #
        # @param ticket_id [String]
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::CustomerSupport::Tickets::Types::CreateTicketMessageRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::CreateTicketMessageResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def create_message(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :ticket_id' if params[:ticket_id].to_s.empty?
          request_body = ::Elevenlabs::CustomerSupport::Tickets::Types::CreateTicketMessageRequest.new(params.except(:ticket_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/support/tickets/#{URI.encode_uri_component(params[:ticket_id].to_s)}/messages",
            body: request_body.to_h.except('ticket_id'),
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::CreateTicketMessageResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get ticket
        #
        # @param ticket_id [String]
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetTicketResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :ticket_id' if params[:ticket_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/support/tickets/#{URI.encode_uri_component(params[:ticket_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetTicketResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Update ticket
        #
        # @param ticket_id [String]
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::CustomerSupport::Tickets::Types::UpdateTicketRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetTicketResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def update(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :ticket_id' if params[:ticket_id].to_s.empty?
          request_body = ::Elevenlabs::CustomerSupport::Tickets::Types::UpdateTicketRequest.new(params.except(:ticket_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'PATCH',
            path: "v1/support/tickets/#{URI.encode_uri_component(params[:ticket_id].to_s)}",
            body: request_body.to_h.except('ticket_id'),
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetTicketResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Delete ticket
        #
        # @param ticket_id [String]
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [nil]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def delete(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :ticket_id' if params[:ticket_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'DELETE',
            path: "v1/support/tickets/#{URI.encode_uri_component(params[:ticket_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          return if code.between?(200, 299)

          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end
    end
  end
end
