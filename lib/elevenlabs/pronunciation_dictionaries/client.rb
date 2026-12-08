# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module PronunciationDictionaries
    class Client
      def initialize(client:)
        @client = client
      end

      # Creates a new pronunciation dictionary from a lexicon .PLS file
      #
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::PronunciationDictionaries::Types::AddPronunciationDictionaryRequest}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::AddPronunciationDictionaryResponseModel]
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def create_from_file(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        body = ::Elevenlabs::Internal::Multipart::FormData.new
        body.add(name: 'name', value: params[:name]) if params.key?(:name)
        body.add_file(name: 'file', file: params[:file]) if params.key?(:file)
        body.add(name: 'description', value: params[:description]) if params.key?(:description)
        body.add(name: 'workspace_access', value: params[:workspace_access]) if params.key?(:workspace_access)
        request = ::Elevenlabs::Internal::Multipart::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: 'v1/pronunciation-dictionaries/add-from-file',
          body: body,
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AddPronunciationDictionaryResponseModel.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Creates a new pronunciation dictionary from provided rules.
      #
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::PronunciationDictionaries::Types::BodyAddAPronunciationDictionaryV1PronunciationDictionariesAddFromRulesPost}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::AddPronunciationDictionaryResponseModel]
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def create_from_rules(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        request_body = ::Elevenlabs::PronunciationDictionaries::Types::BodyAddAPronunciationDictionaryV1PronunciationDictionariesAddFromRulesPost.new(params)
        request_body.validate! if request_body.respond_to?(:validate!)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: 'v1/pronunciation-dictionaries/add-from-rules',
          body: request_body.to_h,
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AddPronunciationDictionaryResponseModel.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Get metadata for a pronunciation dictionary
      #
      # @param pronunciation_dictionary_id [String] The id of the pronunciation dictionary
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::GetPronunciationDictionaryWithRulesResponseModel]
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def get(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :pronunciation_dictionary_id' if params[:pronunciation_dictionary_id].to_s.empty?
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'GET',
          path: "v1/pronunciation-dictionaries/#{URI.encode_uri_component(params[:pronunciation_dictionary_id].to_s)}",
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetPronunciationDictionaryWithRulesResponseModel.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Partially update the pronunciation dictionary without changing the version
      #
      # @param pronunciation_dictionary_id [String] The id of the pronunciation dictionary
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::PronunciationDictionaries::Types::BodyUpdatePronunciationDictionaryV1PronunciationDictionariesPronunciationDictionaryIDPatch}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::GetPronunciationDictionaryMetadataResponse]
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def update(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :pronunciation_dictionary_id' if params[:pronunciation_dictionary_id].to_s.empty?
        request_body = ::Elevenlabs::PronunciationDictionaries::Types::BodyUpdatePronunciationDictionaryV1PronunciationDictionariesPronunciationDictionaryIDPatch.new(params.except(:pronunciation_dictionary_id))
        request_body.validate! if request_body.respond_to?(:validate!)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'PATCH',
          path: "v1/pronunciation-dictionaries/#{URI.encode_uri_component(params[:pronunciation_dictionary_id].to_s)}",
          body: request_body.to_h.except('pronunciation_dictionary_id'),
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetPronunciationDictionaryMetadataResponse.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Get a PLS file with a pronunciation dictionary version rules
      #
      # Returns a lazy, single-use Enumerator of the response body as binary chunks. The request is sent
      # on the first iteration and each chunk is yielded as it arrives, so playback or a file write can
      # start before the server has finished. `read` on the Enumerator returns the whole body as one
      # binary String. A non-2xx response raises its typed error from the first iteration or `read`, not
      # from this call.
      #
      # @return [Enumerator]
      # @param dictionary_id [String] The id of the pronunciation dictionary
      # @param version_id [String] The id of the pronunciation dictionary version
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def download(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :dictionary_id' if params[:dictionary_id].to_s.empty?
        raise ArgumentError, 'missing keyword: :version_id' if params[:version_id].to_s.empty?
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'GET',
          path: "v1/pronunciation-dictionaries/#{URI.encode_uri_component(params[:dictionary_id].to_s)}/#{URI.encode_uri_component(params[:version_id].to_s)}/download",
          accept: 'text/plain',
          request_options: request_options,
        )
        ::Elevenlabs::Internal::Http::ByteStream.decode(@client, request) do |response|
          code = response.code.to_i
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Get a list of the pronunciation dictionaries you have access to and their metadata
      #
      # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
      # @param page_size [Integer, nil] How many pronunciation dictionaries to return at maximum. Can not exceed 100, defaults to 30.
      # @param sort [String, nil] Which field to sort by, one of 'created_at_unix' or 'name'.
      # @param sort_direction [String, nil] Which direction to sort the voices in. 'ascending' or 'descending'.
      # @param include_archived [Boolean, nil] Whether to include archived pronunciation dictionaries in the response.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::GetPronunciationDictionariesMetadataResponseModel]
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def list(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params['cursor'] = params[:cursor] if params.key?(:cursor)
        query_params['page_size'] = params[:page_size] if params.key?(:page_size)
        query_params['sort'] = params[:sort] if params.key?(:sort)
        query_params['sort_direction'] = params[:sort_direction] if params.key?(:sort_direction)
        query_params['include_archived'] = params[:include_archived] if params.key?(:include_archived)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'GET',
          path: 'v1/pronunciation-dictionaries',
          query: query_params,
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetPronunciationDictionariesMetadataResponseModel.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      def rules
        @rules ||= Rules::Client.new(client: @client)
      end
    end
  end
end
