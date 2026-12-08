# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Reception
    module Services
      class Client
        def initialize(client:)
          @client = client
        end

        # Get all services for the current workspace with optional filters
        #
        # @param staff_id [String, nil] Only services this staff member performs.
        # @param asset_id [String, nil] Only services that book this asset.
        # @param is_active [Boolean, nil] Only active (`true`) or inactive (`false`) services.
        # @param kind [String, nil] Only services of this kind.
        # @param xi_workspace_id [String] The customer workspace a reseller's API key acts on.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [Array<::Elevenlabs::Types::ReceptionService>]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['staff_id'] = params[:staff_id] if params.key?(:staff_id)
          query_params['asset_id'] = params[:asset_id] if params.key?(:asset_id)
          query_params['is_active'] = params[:is_active] if params.key?(:is_active)
          query_params['kind'] = params[:kind] if params.key?(:kind)
          headers = {}
          headers['xi-workspace-id'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:xi_workspace_id]) if params.key?(:xi_workspace_id)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/reception/services',
            query: query_params,
            headers: headers,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionService].coerce(::JSON.parse(body, symbolize_names: false)) }
            result&.each { |item| item.validate! if item.respond_to?(:validate!) }
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Create a new service
        #
        # @param xi_workspace_id [String] The customer workspace a reseller's API key acts on.
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Reception::Services::Types::ReceptionCreateServiceRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ReceptionService]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def create(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          headers = {}
          headers['xi-workspace-id'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:xi_workspace_id]) if params.key?(:xi_workspace_id)
          request_body = ::Elevenlabs::Reception::Services::Types::ReceptionCreateServiceRequest.new(params.except(:xi_workspace_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: 'v1/reception/services',
            body: request_body.to_h.except('xi-workspace-id'),
            headers: headers,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionService.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get a specific service by ID
        #
        # @param service_id [String] ID of the service. Returned when you create one; list them with `GET /v1/reception/services`.
        # @param xi_workspace_id [String] The customer workspace a reseller's API key acts on.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ReceptionService]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :service_id' if params[:service_id].to_s.empty?
          headers = {}
          headers['xi-workspace-id'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:xi_workspace_id]) if params.key?(:xi_workspace_id)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/reception/services/#{URI.encode_uri_component(params[:service_id].to_s)}",
            headers: headers,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionService.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Update an existing service. Only the fields sent are changed.
        #
        # @param service_id [String] ID of the service. Returned when you create one; list them with `GET /v1/reception/services`.
        # @param xi_workspace_id [String] The customer workspace a reseller's API key acts on.
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Reception::Services::Types::ReceptionUpdateServiceRequestPatch}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ReceptionServiceUpdateResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def update(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :service_id' if params[:service_id].to_s.empty?
          headers = {}
          headers['xi-workspace-id'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:xi_workspace_id]) if params.key?(:xi_workspace_id)
          request_body = ::Elevenlabs::Reception::Services::Types::ReceptionUpdateServiceRequestPatch.new(params.except(:service_id, :xi_workspace_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'PUT',
            path: "v1/reception/services/#{URI.encode_uri_component(params[:service_id].to_s)}",
            body: request_body.to_h.except('service_id', 'xi-workspace-id'),
            headers: headers,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionServiceUpdateResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Delete a service
        #
        # @param service_id [String] ID of the service. Returned when you create one; list them with `GET /v1/reception/services`.
        # @param xi_workspace_id [String] The customer workspace a reseller's API key acts on.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [Hash{String => String}]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def delete(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :service_id' if params[:service_id].to_s.empty?
          headers = {}
          headers['xi-workspace-id'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:xi_workspace_id]) if params.key?(:xi_workspace_id)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'DELETE',
            path: "v1/reception/services/#{URI.encode_uri_component(params[:service_id].to_s)}",
            headers: headers,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Internal::Types::Hash[String, String].coerce(::JSON.parse(body, symbolize_names: false)) }
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Save a service update that changes the price of existing bookings. Optionally reprice future bookings.
        #
        # @param service_id [String] ID of the service. Returned when you create one; list them with `GET /v1/reception/services`.
        # @param reprice [Boolean, nil] Also update the price on the service's future bookings.
        # @param xi_workspace_id [String] The customer workspace a reseller's API key acts on.
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Reception::Services::Types::ReceptionConfirmServiceUpdateRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ReceptionServiceUpdateResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def confirm_update(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :service_id' if params[:service_id].to_s.empty?
          query_params = {}
          query_params['reprice'] = params[:reprice] if params.key?(:reprice)
          headers = {}
          headers['xi-workspace-id'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:xi_workspace_id]) if params.key?(:xi_workspace_id)
          request_body = ::Elevenlabs::Reception::Services::Types::ReceptionConfirmServiceUpdateRequest.new(params.except(:service_id, :reprice, :xi_workspace_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/reception/services/#{URI.encode_uri_component(params[:service_id].to_s)}/confirm-update",
            query: query_params,
            body: request_body.to_h.except('service_id', 'reprice', 'xi-workspace-id'),
            headers: headers,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionServiceUpdateResponse.load(body) }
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
