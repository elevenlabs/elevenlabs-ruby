# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Documents
        module Chunk
          class Client
            def initialize(client:)
              @client = client
            end

            # Get details about a specific documentation part used by RAG.
            #
            # @param documentation_id [String] The id of a document from the knowledge base. This is returned on document addition.
            # @param chunk_id [String] The id of a document RAG chunk from the knowledge base.
            # @param embedding_model [String, nil] The embedding model used to retrieve the chunk.
            # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
            # @return [::Elevenlabs::Types::KnowledgeBaseDocumentChunkResponseModel]
            # @raise [ArgumentError] A required path parameter is missing or empty.
            # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
            def get(request_options: {}, **params)
              params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
              raise ArgumentError, 'missing keyword: :documentation_id' if params[:documentation_id].to_s.empty?
              raise ArgumentError, 'missing keyword: :chunk_id' if params[:chunk_id].to_s.empty?
              query_params = {}
              query_params['embedding_model'] = params[:embedding_model] if params.key?(:embedding_model)
              request = ::Elevenlabs::Internal::JSON::Request.new(
                base_url: request_options[:base_url],
                method: 'GET',
                path: "v1/convai/knowledge-base/#{URI.encode_uri_component(params[:documentation_id].to_s)}/chunk/#{URI.encode_uri_component(params[:chunk_id].to_s)}",
                query: query_params,
                request_options: request_options,
              )
              response = @client.send(request)
              code = response.code.to_i
              if code.between?(200, 299)
                result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::KnowledgeBaseDocumentChunkResponseModel.load(body) }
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
end
