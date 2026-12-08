# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Flows
    module Templates
      module Runs
        class Client
          def initialize(client:)
            @client = client
          end

          # List this template's runs created through this API, newest first.
          #
          # @param template_id [String] The ID of the template, as shown in the ElevenLabs app or by `GET /v1/flows/templates`.
          # @param cursor [String, nil] Pagination cursor: the `next_cursor` value of the previous page's response. Omit it for the first page.
          # @param page_size [Integer, nil] How many runs to return per page.
          # @param version_id [String, nil] Only return runs of this template version id.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::TemplateRunListResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def list(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :template_id' if params[:template_id].to_s.empty?
            query_params = {}
            query_params['cursor'] = params[:cursor] if params.key?(:cursor)
            query_params['page_size'] = params[:page_size] if params.key?(:page_size)
            query_params['version_id'] = params[:version_id] if params.key?(:version_id)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/flows/templates/#{URI.encode_uri_component(params[:template_id].to_s)}/runs",
              query: query_params,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::TemplateRunListResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Start a run of a flows template. Pass `version_id` to pin a snapshot, or omit it / pass `latest` to run the latest published version. Set input values under `inputs`, keyed by input port id. The response is the run in its initial state, with every output already listed under its port id in `outputs`. Include `webhook` to receive a `flows_template_run` event carrying the finished run once its `status` is `completed` or `failed`; this is the recommended way to wait. Without one, fetch `GET /v1/flows/templates/{template_id}/runs/{run_id}` at a modest interval until the `status` is terminal.
          #
          # @param template_id [String] The ID of the template, as shown in the ElevenLabs app or by `GET /v1/flows/templates`.
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Flows::Templates::Runs::Types::TemplateRunCreateRequest}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::TemplateRunResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def create(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :template_id' if params[:template_id].to_s.empty?
            request_body = ::Elevenlabs::Flows::Templates::Runs::Types::TemplateRunCreateRequest.new(params.except(:template_id))
            request_body.validate! if request_body.respond_to?(:validate!)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'POST',
              path: "v1/flows/templates/#{URI.encode_uri_component(params[:template_id].to_s)}/runs",
              body: request_body.to_h.except('template_id'),
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::TemplateRunResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Retrieve a template run: its `status`, rolled up from its outputs, and each output's own status and download URL once completed.
          #
          # @param template_id [String] The ID of the template, as shown in the ElevenLabs app or by `GET /v1/flows/templates`.
          # @param run_id [String]
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::TemplateRunResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def get(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :template_id' if params[:template_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :run_id' if params[:run_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/flows/templates/#{URI.encode_uri_component(params[:template_id].to_s)}/runs/#{URI.encode_uri_component(params[:run_id].to_s)}",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::TemplateRunResponse.load(body) }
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
end
