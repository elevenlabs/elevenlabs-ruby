# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module BatchCalls
      class Client
        def initialize(client:)
          @client = client
        end

        # Submit a batch call request to schedule calls for multiple recipients.
        #
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::BatchCalls::Types::BodySubmitABatchCallRequestV1ConvaiBatchCallingSubmitPost}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::BatchCallResponse]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def create(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          request_body = ::Elevenlabs::Agents::BatchCalls::Types::BodySubmitABatchCallRequestV1ConvaiBatchCallingSubmitPost.new(params)
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: 'v1/convai/batch-calling/submit',
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::BatchCallResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get all batch calls for the current workspace.
        #
        # @param limit [Integer, nil]
        # @param last_doc [String, nil]
        # @param agent_id [String, nil] Filter batch calls to a single agent.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::WorkspaceBatchCallsResponse]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['limit'] = params[:limit] if params.key?(:limit)
          query_params['last_doc'] = params[:last_doc] if params.key?(:last_doc)
          query_params['agent_id'] = params[:agent_id] if params.key?(:agent_id)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/convai/batch-calling/workspace',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::WorkspaceBatchCallsResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get detailed information about a batch call including all recipients.
        #
        # @param batch_id [String]
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::BatchCallDetailedResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :batch_id' if params[:batch_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/batch-calling/#{URI.encode_uri_component(params[:batch_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::BatchCallDetailedResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Permanently delete a batch call and all recipient records. Conversations remain in history.
        #
        # @param batch_id [String]
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [nil]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def delete(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :batch_id' if params[:batch_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'DELETE',
            path: "v1/convai/batch-calling/#{URI.encode_uri_component(params[:batch_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          return if code.between?(200, 299)

          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end

        # Cancel a running batch call and set all recipients to cancelled status.
        #
        # @param batch_id [String]
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::BatchCallResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def cancel(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :batch_id' if params[:batch_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/convai/batch-calling/#{URI.encode_uri_component(params[:batch_id].to_s)}/cancel",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::BatchCallResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Retry a batch call, calling failed and no-response recipients again.
        #
        # @param batch_id [String]
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::BatchCallResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def retry_(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :batch_id' if params[:batch_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/convai/batch-calling/#{URI.encode_uri_component(params[:batch_id].to_s)}/retry",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::BatchCallResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Download all recipients and conversation results for a batch call as CSV, including calls that are still in progress.
        #
        # Returns a lazy, single-use Enumerator of the response body as binary chunks. The request is sent
        # on the first iteration and each chunk is yielded as it arrives, so playback or a file write can
        # start before the server has finished. `read` on the Enumerator returns the whole body as one
        # binary String. A non-2xx response raises its typed error from the first iteration or `read`, not
        # from this call.
        #
        # @return [Enumerator]
        # @param batch_id [String]
        # @param limit [Integer, nil] Only export the first N recipients; used to preview the columns. Omit to export every recipient.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def export(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :batch_id' if params[:batch_id].to_s.empty?
          query_params = {}
          query_params['limit'] = params[:limit] if params.key?(:limit)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/batch-calling/#{URI.encode_uri_component(params[:batch_id].to_s)}/export",
            query: query_params,
            accept: 'text/csv',
            request_options: request_options,
          )
          ::Elevenlabs::Internal::Http::ByteStream.decode(@client, request) do |response|
            code = response.code.to_i
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end
      end
    end
  end
end
