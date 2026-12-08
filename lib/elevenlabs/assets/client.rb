# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Assets
    class Client
      def initialize(client:)
        @client = client
      end

      # List assets in the workspace, most recently created first.
      #
      # @param page_size [Integer, nil] Number of assets to return.
      # @param cursor [String, nil] Token from a previous response's `next_cursor`. Omit to fetch the first page.
      # @param search [String, nil] Optional free-text search filter over asset names.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::AssetListResponse]
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def list(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params['page_size'] = params[:page_size] if params.key?(:page_size)
        query_params['cursor'] = params[:cursor] if params.key?(:cursor)
        query_params['search'] = params[:search] if params.key?(:search)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'GET',
          path: 'v1/assets',
          query: query_params,
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AssetListResponse.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Upload a new asset.
      #
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Assets::Types::BodyUploadAssetV1AssetsPost}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::AssetResponse]
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def create(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        body = ::Elevenlabs::Internal::Multipart::FormData.new
        body.add_file(name: 'asset', file: params[:asset]) if params.key?(:asset)
        body.add(name: 'name', value: params[:name]) if params.key?(:name)
        request = ::Elevenlabs::Internal::Multipart::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: 'v1/assets',
          body: body,
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AssetResponse.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Retrieve a single asset by ID.
      #
      # @param asset_id [String] ID of the asset.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::AssetResponse]
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def get(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :asset_id' if params[:asset_id].to_s.empty?
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'GET',
          path: "v1/assets/#{URI.encode_uri_component(params[:asset_id].to_s)}",
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AssetResponse.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Delete an asset by ID.
      #
      # @param asset_id [String] ID of the asset.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [nil]
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def delete(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :asset_id' if params[:asset_id].to_s.empty?
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'DELETE',
          path: "v1/assets/#{URI.encode_uri_component(params[:asset_id].to_s)}",
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
        error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
        raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
      end
    end
  end
end
