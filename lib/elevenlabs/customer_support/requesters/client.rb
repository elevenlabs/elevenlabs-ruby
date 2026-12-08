# frozen_string_literal: true

module Elevenlabs
  module CustomerSupport
    module Requesters
      class Client
        def initialize(client:)
          @client = client
        end

        # List active Agents Users for the workspace as support requesters. Requires support read permission.
        #
        # @param ids [Array<String>, nil] Only return requesters with these IDs.
        # @param page_size [Integer, nil] Number of requesters to return.
        # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::PaginatedResultTicketRequesterResponse]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['ids'] = params[:ids] if params.key?(:ids)
          query_params['page_size'] = params[:page_size] if params.key?(:page_size)
          query_params['cursor'] = params[:cursor] if params.key?(:cursor)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/support/requesters',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::PaginatedResultTicketRequesterResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Import the members of a connected Slack workspace as support requesters. Requires support write permission.
        #
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::CustomerSupport::Requesters::Types::SyncSlackRequestersRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::SyncSlackRequestersResponse]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def sync_slack(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          request_body = ::Elevenlabs::CustomerSupport::Requesters::Types::SyncSlackRequestersRequest.new(params)
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: 'v1/support/requesters/sync/slack',
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::SyncSlackRequestersResponse.load(body) }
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
