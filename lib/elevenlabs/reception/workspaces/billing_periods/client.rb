# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Reception
    module Workspaces
      module BillingPeriods
        class Client
          def initialize(client:)
            @client = client
          end

          # Closed billing periods for each workspace attributed to the caller's reseller: the tier's allowance and what was used against it, as of the close. With cursor-based pagination over workspaces
          #
          # @param periods [Integer, nil] The latest N closed periods per workspace. Give this or `ended_after_unix`
          # @param ended_after_unix [Integer, nil] Closed periods that ended at or after this time, at most 366 days ago. Give this or `periods`
          # @param cursor [String, nil] Pagination cursor from previous response
          # @param page_size [Integer, nil] Number of workspaces per page
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ReceptionResellerWorkspacesBillingPeriodsResponse]
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def list(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            query_params = {}
            query_params['periods'] = params[:periods] if params.key?(:periods)
            query_params['ended_after_unix'] = params[:ended_after_unix] if params.key?(:ended_after_unix)
            query_params['cursor'] = params[:cursor] if params.key?(:cursor)
            query_params['page_size'] = params[:page_size] if params.key?(:page_size)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: 'v1/reception/reseller/workspaces/billing-periods',
              query: query_params,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionResellerWorkspacesBillingPeriodsResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Closed billing periods for one workspace
          #
          # @param workspace_id [String] ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
          # @param periods [Integer, nil] The latest N closed periods per workspace. Give this or `ended_after_unix`
          # @param ended_after_unix [Integer, nil] Closed periods that ended at or after this time, at most 366 days ago. Give this or `periods`
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ReceptionResellerWorkspaceBillingPeriods]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def get(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :workspace_id' if params[:workspace_id].to_s.empty?
            query_params = {}
            query_params['periods'] = params[:periods] if params.key?(:periods)
            query_params['ended_after_unix'] = params[:ended_after_unix] if params.key?(:ended_after_unix)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/reception/reseller/workspaces/#{URI.encode_uri_component(params[:workspace_id].to_s)}/billing-periods",
              query: query_params,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionResellerWorkspaceBillingPeriods.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end
        end
      end
    end
  end
end
