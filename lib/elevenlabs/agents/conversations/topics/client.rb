# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module Conversations
      module Topics
        class Client
          def initialize(client:)
            @client = client
          end

          # Returns the latest topic discovery run results for a given agent.
          #
          # @param agent_id [String] ID of the agent
          # @param page_size [Integer, nil] Number of top-level topic groups to return.
          # @param sort_by [String, nil] Column to rank topics by. Use conversations for volume, sentiment with sort_direction=asc for the most negative topics, and frustration with sort_direction=desc for the most frustrated ones. Topics with no score are always ranked last.
          # @param sort_direction [String, nil] Direction to sort topics.
          # @param from_unix_secs [Integer, nil] Start of the window to view topics for. When set with to_unix_secs, the completed daily topic-discovery runs in the range are aggregated together, so the window scopes the metrics as well as the topic set. Floored to the start of its UTC day because runs cover whole UTC days; aggregated_run_count reports how many runs were summed. Omit both bounds to get the single latest run.
          # @param to_unix_secs [Integer, nil] End of the window to view topics for.
          # @param include_evaluation_criteria [Boolean, nil] Include the per-criteria evaluation breakdown on each topic's metrics. Pass false to drop it: it dominates the payload and the weighted success_rate is returned either way.
          # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::GetAgentTopicsResponseModel]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def get(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :agent_id' if params[:agent_id].to_s.empty?
            query_params = {}
            query_params['page_size'] = params[:page_size] if params.key?(:page_size)
            query_params['sort_by'] = params[:sort_by] if params.key?(:sort_by)
            query_params['sort_direction'] = params[:sort_direction] if params.key?(:sort_direction)
            query_params['from_unix_secs'] = params[:from_unix_secs] if params.key?(:from_unix_secs)
            query_params['to_unix_secs'] = params[:to_unix_secs] if params.key?(:to_unix_secs)
            query_params['include_evaluation_criteria'] = params[:include_evaluation_criteria] if params.key?(:include_evaluation_criteria)
            query_params['cursor'] = params[:cursor] if params.key?(:cursor)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/convai/agents/#{URI.encode_uri_component(params[:agent_id].to_s)}/topics",
              query: query_params,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetAgentTopicsResponseModel.load(body) }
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
