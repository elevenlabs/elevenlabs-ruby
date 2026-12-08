# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module Procedures
      module Drafts
        class Client
          def initialize(client:)
            @client = client
          end

          # Get user's draft for a procedure
          #
          # @param agent_id [String] Agent ID to get the procedure draft from
          # @param branch_id [String] Branch ID to get the procedure draft from
          # @param procedure_id [String] The procedure ID
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ProcedureDraftResponseModel]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def get(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :agent_id' if params[:agent_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :branch_id' if params[:branch_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :procedure_id' if params[:procedure_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/convai/agents/#{URI.encode_uri_component(params[:agent_id].to_s)}/branches/#{URI.encode_uri_component(params[:branch_id].to_s)}/procedures/#{URI.encode_uri_component(params[:procedure_id].to_s)}/draft",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ProcedureDraftResponseModel.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Create or update user's draft for a procedure
          #
          # @param agent_id [String] Agent ID to get the procedure draft from
          # @param branch_id [String] Branch ID to get the procedure draft from
          # @param procedure_id [String] The procedure ID
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::Procedures::Drafts::Types::UpdateProcedureDraftRequestModel}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ProcedureDraftResponseModel]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def update(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :agent_id' if params[:agent_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :branch_id' if params[:branch_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :procedure_id' if params[:procedure_id].to_s.empty?
            request_body = ::Elevenlabs::Agents::Procedures::Drafts::Types::UpdateProcedureDraftRequestModel.new(params.except(:agent_id, :branch_id, :procedure_id))
            request_body.validate! if request_body.respond_to?(:validate!)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'PATCH',
              path: "v1/convai/agents/#{URI.encode_uri_component(params[:agent_id].to_s)}/branches/#{URI.encode_uri_component(params[:branch_id].to_s)}/procedures/#{URI.encode_uri_component(params[:procedure_id].to_s)}/draft",
              body: request_body.to_h.except('agent_id', 'branch_id', 'procedure_id'),
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ProcedureDraftResponseModel.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Delete user's draft for a procedure, resetting to the committed version
          #
          # @param agent_id [String] Agent ID to get the procedure draft from
          # @param branch_id [String] Branch ID to get the procedure draft from
          # @param procedure_id [String] The procedure ID
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [Object]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def delete(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :agent_id' if params[:agent_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :branch_id' if params[:branch_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :procedure_id' if params[:procedure_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'DELETE',
              path: "v1/convai/agents/#{URI.encode_uri_component(params[:agent_id].to_s)}/branches/#{URI.encode_uri_component(params[:branch_id].to_s)}/procedures/#{URI.encode_uri_component(params[:procedure_id].to_s)}/draft",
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
        end
      end
    end
  end
end
