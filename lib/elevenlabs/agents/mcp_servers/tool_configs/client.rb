# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module McpServers
      module ToolConfigs
        class Client
          def initialize(client:)
            @client = client
          end

          # Create configuration overrides for a specific MCP tool.
          #
          # @param mcp_server_id [String] ID of the MCP Server.
          # @param environment [String, nil] Environment whose values are used when the MCP server URL, headers, or auth connection reference environment variables. Mirrors the environment a conversation would run in; defaults to production.
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::McpServers::ToolConfigs::Types::McpToolConfigOverrideCreateRequestModel}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::McpServerResponseModel]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def create(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :mcp_server_id' if params[:mcp_server_id].to_s.empty?
            query_params = {}
            query_params['environment'] = params[:environment] if params.key?(:environment)
            request_body = ::Elevenlabs::Agents::McpServers::ToolConfigs::Types::McpToolConfigOverrideCreateRequestModel.new(params.except(:mcp_server_id, :environment))
            request_body.validate! if request_body.respond_to?(:validate!)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'POST',
              path: "v1/convai/mcp-servers/#{URI.encode_uri_component(params[:mcp_server_id].to_s)}/tool-configs",
              query: query_params,
              body: request_body.to_h.except('mcp_server_id', 'environment'),
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::McpServerResponseModel.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Retrieve configuration overrides for a specific MCP tool.
          #
          # @param mcp_server_id [String] ID of the MCP Server.
          # @param tool_name [String] Name of the MCP tool to retrieve config overrides for.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::McpToolConfigOverrideOutput]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def get(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :mcp_server_id' if params[:mcp_server_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :tool_name' if params[:tool_name].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/convai/mcp-servers/#{URI.encode_uri_component(params[:mcp_server_id].to_s)}/tool-configs/#{URI.encode_uri_component(params[:tool_name].to_s)}",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::McpToolConfigOverrideOutput.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Update configuration overrides for a specific MCP tool.
          #
          # @param mcp_server_id [String] ID of the MCP Server.
          # @param tool_name [String] Name of the MCP tool to update config overrides for.
          # @param environment [String, nil] Environment whose values are used when the MCP server URL, headers, or auth connection reference environment variables. Mirrors the environment a conversation would run in; defaults to production.
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::McpServers::ToolConfigs::Types::McpToolConfigOverrideUpdateRequestModel}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::McpServerResponseModel]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def update(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :mcp_server_id' if params[:mcp_server_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :tool_name' if params[:tool_name].to_s.empty?
            query_params = {}
            query_params['environment'] = params[:environment] if params.key?(:environment)
            request_body = ::Elevenlabs::Agents::McpServers::ToolConfigs::Types::McpToolConfigOverrideUpdateRequestModel.new(params.except(:mcp_server_id, :tool_name, :environment))
            request_body.validate! if request_body.respond_to?(:validate!)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'PATCH',
              path: "v1/convai/mcp-servers/#{URI.encode_uri_component(params[:mcp_server_id].to_s)}/tool-configs/#{URI.encode_uri_component(params[:tool_name].to_s)}",
              query: query_params,
              body: request_body.to_h.except('mcp_server_id', 'tool_name', 'environment'),
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::McpServerResponseModel.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Remove configuration overrides for a specific MCP tool.
          #
          # @param mcp_server_id [String] ID of the MCP Server.
          # @param tool_name [String] Name of the MCP tool to remove config overrides for.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::McpServerResponseModel]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def delete(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :mcp_server_id' if params[:mcp_server_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :tool_name' if params[:tool_name].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'DELETE',
              path: "v1/convai/mcp-servers/#{URI.encode_uri_component(params[:mcp_server_id].to_s)}/tool-configs/#{URI.encode_uri_component(params[:tool_name].to_s)}",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::McpServerResponseModel.load(body) }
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
