# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Document
        class Client
          def initialize(client:)
            @client = client
          end

          # Update the source file of a file document. The document name, content, and metadata are updated to reflect the new file. Any manual content edits will be overwritten.
          #
          # @param documentation_id [String] The id of a document from the knowledge base. This is returned on document addition.
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::KnowledgeBase::Document::Types::BodyUpdateFileDocumentV1ConvaiKnowledgeBaseDocumentationIDUpdateFilePatch}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Agents::KnowledgeBase::Document::Types::UpdateFileDocumentResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def update_file(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :documentation_id' if params[:documentation_id].to_s.empty?
            body = ::Elevenlabs::Internal::Multipart::FormData.new
            body.add_file(name: 'file', file: params[:file]) if params.key?(:file)
            request = ::Elevenlabs::Internal::Multipart::Request.new(
              base_url: request_options[:base_url],
              method: 'PATCH',
              path: "v1/convai/knowledge-base/#{URI.encode_uri_component(params[:documentation_id].to_s)}/update-file",
              body: body,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Agents::KnowledgeBase::Document::Types::UpdateFileDocumentResponse.load!(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Manually refresh a URL document by re-fetching its content from the source URL.
          #
          # @param documentation_id [String] The id of a document from the knowledge base. This is returned on document addition.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Agents::KnowledgeBase::Document::Types::RefreshDocumentResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def refresh(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :documentation_id' if params[:documentation_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'POST',
              path: "v1/convai/knowledge-base/#{URI.encode_uri_component(params[:documentation_id].to_s)}/refresh",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Agents::KnowledgeBase::Document::Types::RefreshDocumentResponse.load!(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # In case the document is not RAG indexed, it triggers rag indexing task, otherwise it just returns the current status.
          #
          # @param documentation_id [String] The id of a document from the knowledge base. This is returned on document addition.
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::KnowledgeBase::Document::Types::RagIndexRequestModel}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::RagDocumentIndexResponseModel]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def compute_rag_index(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :documentation_id' if params[:documentation_id].to_s.empty?
            request_body = ::Elevenlabs::Agents::KnowledgeBase::Document::Types::RagIndexRequestModel.new(params.except(:documentation_id))
            request_body.validate! if request_body.respond_to?(:validate!)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'POST',
              path: "v1/convai/knowledge-base/#{URI.encode_uri_component(params[:documentation_id].to_s)}/rag-index",
              body: request_body.to_h.except('documentation_id'),
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::RagDocumentIndexResponseModel.load(body) }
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
