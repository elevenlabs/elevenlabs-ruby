# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module PronunciationDictionaries
    module Rules
      class Client
        def initialize(client:)
          @client = client
        end

        # Replaces all existing rules on the pronunciation dictionary with the provided ones.
        #
        # @param pronunciation_dictionary_id [String] The id of the pronunciation dictionary
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::PronunciationDictionaries::Rules::Types::BodySetRulesOnThePronunciationDictionaryV1PronunciationDictionariesPronunciationDictionaryIDSetRulesPost}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::PronunciationDictionaryRulesResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def set(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :pronunciation_dictionary_id' if params[:pronunciation_dictionary_id].to_s.empty?
          request_body = ::Elevenlabs::PronunciationDictionaries::Rules::Types::BodySetRulesOnThePronunciationDictionaryV1PronunciationDictionariesPronunciationDictionaryIDSetRulesPost.new(params.except(:pronunciation_dictionary_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/pronunciation-dictionaries/#{URI.encode_uri_component(params[:pronunciation_dictionary_id].to_s)}/set-rules",
            body: request_body.to_h.except('pronunciation_dictionary_id'),
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::PronunciationDictionaryRulesResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Add rules to the pronunciation dictionary. If a rule with the same string_to_replace already exists, it will be replaced.
        #
        # @param pronunciation_dictionary_id [String] The id of the pronunciation dictionary
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::PronunciationDictionaries::Rules::Types::PronunciationDictionary}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::PronunciationDictionaryRulesResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def add(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :pronunciation_dictionary_id' if params[:pronunciation_dictionary_id].to_s.empty?
          request_body = ::Elevenlabs::PronunciationDictionaries::Rules::Types::PronunciationDictionary.new(params.except(:pronunciation_dictionary_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/pronunciation-dictionaries/#{URI.encode_uri_component(params[:pronunciation_dictionary_id].to_s)}/add-rules",
            body: request_body.to_h.except('pronunciation_dictionary_id'),
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::PronunciationDictionaryRulesResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Remove rules from the pronunciation dictionary
        #
        # @param pronunciation_dictionary_id [String] The id of the pronunciation dictionary
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::PronunciationDictionaries::Rules::Types::RemovePronunciationDictionaryRulesRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::PronunciationDictionaryRulesResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def remove(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :pronunciation_dictionary_id' if params[:pronunciation_dictionary_id].to_s.empty?
          request_body = ::Elevenlabs::PronunciationDictionaries::Rules::Types::RemovePronunciationDictionaryRulesRequest.new(params.except(:pronunciation_dictionary_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/pronunciation-dictionaries/#{URI.encode_uri_component(params[:pronunciation_dictionary_id].to_s)}/remove-rules",
            body: request_body.to_h.except('pronunciation_dictionary_id'),
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::PronunciationDictionaryRulesResponseModel.load(body) }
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
