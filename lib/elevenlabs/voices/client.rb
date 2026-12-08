# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Voices
    class Client
      def initialize(client:)
        @client = client
      end

      # Returns metadata about a specific voice.
      #
      # @param voice_id [String] ID of the voice to be used. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
      # @param with_settings [Boolean, nil] This parameter is now deprecated. It is ignored and will be removed in a future version.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::Voice]
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def get(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :voice_id' if params[:voice_id].to_s.empty?
        query_params = {}
        query_params['with_settings'] = params[:with_settings] if params.key?(:with_settings)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'GET',
          path: "v1/voices/#{URI.encode_uri_component(params[:voice_id].to_s)}",
          query: query_params,
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::Voice.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Deletes a voice by its ID.
      #
      # @param voice_id [String] ID of the voice to be used. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::DeleteVoiceResponseModel]
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def delete(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :voice_id' if params[:voice_id].to_s.empty?
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'DELETE',
          path: "v1/voices/#{URI.encode_uri_component(params[:voice_id].to_s)}",
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::DeleteVoiceResponseModel.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Edit a voice created by you.
      #
      # @param voice_id [String] ID of the voice to be used. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Voices::Types::EditVoiceRequest}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::EditVoiceResponseModel]
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def update(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :voice_id' if params[:voice_id].to_s.empty?
        body = ::Elevenlabs::Internal::Multipart::FormData.new
        body.add(name: 'name', value: params[:name]) if params.key?(:name)
        params[:files]&.each { |item| body.add_file(name: 'files', file: item) }
        body.add(name: 'remove_background_noise', value: params[:remove_background_noise]) if params.key?(:remove_background_noise)
        body.add(name: 'description', value: params[:description]) if params.key?(:description)
        body.add(name: 'labels', value: params[:labels]) if params.key?(:labels)
        body.add(name: 'moderate_metadata', value: params[:moderate_metadata]) if params.key?(:moderate_metadata)
        request = ::Elevenlabs::Internal::Multipart::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: "v1/voices/#{URI.encode_uri_component(params[:voice_id].to_s)}/edit",
          body: body,
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::EditVoiceResponseModel.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Gets a list of all available voices for a user with search, filtering and pagination.
      #
      # @param next_page_token [String, nil] The next page token to use for pagination. Returned from the previous request. Use this in combination with the has_more flag for reliable pagination.
      # @param page_size [Integer, nil] How many voices to return at maximum. Can not exceed 100, defaults to 10. Page 0 may include more voices due to default voices being included.
      # @param search [String, nil] Search term to filter voices by. Searches in name, description, labels, category.
      # @param sort [String, nil] Which field to sort by, one of 'created_at_unix' or 'name'. 'created_at_unix' may not be available for older voices.
      # @param sort_direction [String, nil] Which direction to sort the voices in. 'asc' or 'desc'.
      # @param voice_type [String, nil] Type of the voice to filter by. One of 'personal', 'community', 'default', 'workspace', 'non-default', 'non-community', 'saved'. 'non-default' is equal to all but 'default'. 'non-community' is equal to 'personal' and 'workspace' combined (excludes library copies). 'saved' is equal to non-default, but includes default voices if they have been added to a collection.
      # @param category [String, nil] Category of the voice to filter by. One of 'premade', 'cloned', 'generated', 'professional'
      # @param fine_tuning_state [String, nil] State of the voice's fine tuning to filter by. Applicable only to professional voices clones. One of 'draft', 'not_verified', 'not_started', 'queued', 'fine_tuning', 'fine_tuned', 'failed', 'delayed'
      # @param collection_id [String, nil] Collection ID to filter voices by.
      # @param gender [String, nil] Gender used for filtering, based on the voice's 'gender' label.
      # @param age [String, nil] Age used for filtering, based on the voice's 'age' label.
      # @param language [Array<String>, nil] Languages used for filtering, based on the voice's 'language' label. Voices matching any of the given languages are returned.
      # @param accent [String, nil] Accent used for filtering, based on the voice's 'accent' label.
      # @param use_cases [Array<String>, nil] Use cases used for filtering, based on the voice's 'use_case' label. Voices matching any of the given use cases are returned.
      # @param min_notice_period_days [Integer, nil] Filter to voices whose sharing notice period is at least the given number of days.
      # @param include_custom_rates [Boolean, nil] Whether to include voices that have a custom sharing rate. Defaults to including them.
      # @param include_live_moderated [Boolean, nil] Whether to include voices that have live moderation enabled. Defaults to including them.
      # @param high_quality [Boolean, nil] When true, only return studio-quality voices (those whose category is 'high_quality').
      # @param include_total_count [Boolean, nil] Whether to include the total count of voices found in the response. NOTE: The total_count value is a live snapshot and may change between requests as users create, modify, or delete voices. For pagination, rely on the has_more flag instead. Only enable this when you actually need the total count (e.g., for display purposes), as it incurs a performance cost.
      # @param voice_ids [Array<String>, nil] Voice IDs to lookup by. Maximum 100 voice IDs.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::GetVoicesV2Response]
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def search(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params['next_page_token'] = params[:next_page_token] if params.key?(:next_page_token)
        query_params['page_size'] = params[:page_size] if params.key?(:page_size)
        query_params['search'] = params[:search] if params.key?(:search)
        query_params['sort'] = params[:sort] if params.key?(:sort)
        query_params['sort_direction'] = params[:sort_direction] if params.key?(:sort_direction)
        query_params['voice_type'] = params[:voice_type] if params.key?(:voice_type)
        query_params['category'] = params[:category] if params.key?(:category)
        query_params['fine_tuning_state'] = params[:fine_tuning_state] if params.key?(:fine_tuning_state)
        query_params['collection_id'] = params[:collection_id] if params.key?(:collection_id)
        query_params['gender'] = params[:gender] if params.key?(:gender)
        query_params['age'] = params[:age] if params.key?(:age)
        query_params['language'] = params[:language] if params.key?(:language)
        query_params['accent'] = params[:accent] if params.key?(:accent)
        query_params['use_cases'] = params[:use_cases] if params.key?(:use_cases)
        query_params['min_notice_period_days'] = params[:min_notice_period_days] if params.key?(:min_notice_period_days)
        query_params['include_custom_rates'] = params[:include_custom_rates] if params.key?(:include_custom_rates)
        query_params['include_live_moderated'] = params[:include_live_moderated] if params.key?(:include_live_moderated)
        query_params['high_quality'] = params[:high_quality] if params.key?(:high_quality)
        query_params['include_total_count'] = params[:include_total_count] if params.key?(:include_total_count)
        query_params['voice_ids'] = params[:voice_ids] if params.key?(:voice_ids)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'GET',
          path: 'v2/voices',
          query: query_params,
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetVoicesV2Response.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Replicates an Instant Voice Clone or Voice Design voice to a workspace in a different data residency. The target workspace must belong to the same consolidated billing group. The user must have VOICES_WRITE in the source workspace, and be an admin on the source voice. Human users (i.e. not service accounts) must also have VOICES_WRITE in the target workspace. This endpoint is available on the central environment only.
      #
      # @param voice_id [String] Voice ID to be used, you can use https://api.elevenlabs.io/v1/voices to list all the available voices.
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Voices::Types::ReplicateVoiceToIsolatedEnvironmentRequestModel}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::ReplicateVoiceToIsolatedEnvironmentResponseModel]
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def replicate_to_isolated_environment(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :voice_id' if params[:voice_id].to_s.empty?
        request_body = ::Elevenlabs::Voices::Types::ReplicateVoiceToIsolatedEnvironmentRequestModel.new(params.except(:voice_id))
        request_body.validate! if request_body.respond_to?(:validate!)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: "v1/voices/#{URI.encode_uri_component(params[:voice_id].to_s)}/replicate-to-isolated-environment",
          body: request_body.to_h.except('voice_id'),
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReplicateVoiceToIsolatedEnvironmentResponseModel.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Add a shared voice to your collection of Voices
      #
      # @param public_user_id [String] Public user ID used to publicly identify ElevenLabs users.
      # @param voice_id [String] ID of the voice to be used. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Voices::Types::BodyAddSharedVoiceV1VoicesAddPublicUserIDVoiceIDPost}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::AddVoiceResponseModel]
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def share(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :public_user_id' if params[:public_user_id].to_s.empty?
        raise ArgumentError, 'missing keyword: :voice_id' if params[:voice_id].to_s.empty?
        request_body = ::Elevenlabs::Voices::Types::BodyAddSharedVoiceV1VoicesAddPublicUserIDVoiceIDPost.new(params.except(:public_user_id, :voice_id))
        request_body.validate! if request_body.respond_to?(:validate!)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: "v1/voices/add/#{URI.encode_uri_component(params[:public_user_id].to_s)}/#{URI.encode_uri_component(params[:voice_id].to_s)}",
          body: request_body.to_h.except('public_user_id', 'voice_id'),
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AddVoiceResponseModel.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Returns a list of shared voices similar to the provided audio sample. If neither similarity_threshold nor top_k is provided, we will apply default values.
      #
      # @param category [String, nil] Voice category used for filtering
      # @param gender [String, nil] Gender used for filtering
      # @param age [String, nil] Age used for filtering
      # @param use_cases [Array<String>, nil] Use-case used for filtering
      # @param min_notice_period_days [Integer, nil] Filter voices with a minimum notice period of the given number of days.
      # @param include_custom_rates [Boolean, nil] Include/exclude voices with custom rates
      # @param include_live_moderated [Boolean, nil] Include/exclude voices that are live moderated
      # @param owner_id [String, nil] Filter voices by public owner ID
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Voices::Types::ListSimilarVoicesRequest}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::GetLibraryVoicesResponse]
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def find_similar_voices(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params['category'] = params[:category] if params.key?(:category)
        query_params['gender'] = params[:gender] if params.key?(:gender)
        query_params['age'] = params[:age] if params.key?(:age)
        query_params['use_cases'] = params[:use_cases] if params.key?(:use_cases)
        query_params['min_notice_period_days'] = params[:min_notice_period_days] if params.key?(:min_notice_period_days)
        query_params['include_custom_rates'] = params[:include_custom_rates] if params.key?(:include_custom_rates)
        query_params['include_live_moderated'] = params[:include_live_moderated] if params.key?(:include_live_moderated)
        query_params['owner_id'] = params[:owner_id] if params.key?(:owner_id)
        body = ::Elevenlabs::Internal::Multipart::FormData.new
        body.add_file(name: 'audio_file', file: params[:audio_file]) if params.key?(:audio_file)
        body.add(name: 'similarity_threshold', value: params[:similarity_threshold]) if params.key?(:similarity_threshold)
        body.add(name: 'top_k', value: params[:top_k]) if params.key?(:top_k)
        request = ::Elevenlabs::Internal::Multipart::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: 'v1/similar-voices',
          query: query_params,
          body: body,
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetLibraryVoicesResponse.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Retrieves a list of shared voices.
      #
      # @param page_size [Integer, nil] How many shared voices to return at maximum. Can not exceed 100, defaults to 30.
      # @param category [String, nil] Voice category used for filtering
      # @param gender [String, nil] Gender used for filtering
      # @param age [String, nil] Age used for filtering
      # @param accent [String, nil] Accent used for filtering
      # @param language [String, nil] Language used for filtering
      # @param locale [String, nil] Locale used for filtering
      # @param search [String, nil] Search term used for filtering
      # @param use_cases [Array<String>, nil] Use-case used for filtering
      # @param descriptives [Array<String>, nil] Search term used for filtering
      # @param featured [Boolean, nil] Filter featured voices
      # @param min_notice_period_days [Integer, nil] Filter voices with a minimum notice period of the given number of days.
      # @param include_custom_rates [Boolean, nil] Include/exclude voices with custom rates
      # @param include_live_moderated [Boolean, nil] Include/exclude voices that are live moderated
      # @param reader_app_enabled [Boolean, nil] Filter voices that are enabled for the reader app
      # @param owner_id [String, nil] Filter voices by public owner ID
      # @param sort [String, nil] Sort criteria. Must be one of: created_date, usage_character_count_1y, trending, cloned_by_count.
      # @param page [Integer, nil]
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::GetLibraryVoicesResponse]
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def get_shared(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params['page_size'] = params[:page_size] if params.key?(:page_size)
        query_params['category'] = params[:category] if params.key?(:category)
        query_params['gender'] = params[:gender] if params.key?(:gender)
        query_params['age'] = params[:age] if params.key?(:age)
        query_params['accent'] = params[:accent] if params.key?(:accent)
        query_params['language'] = params[:language] if params.key?(:language)
        query_params['locale'] = params[:locale] if params.key?(:locale)
        query_params['search'] = params[:search] if params.key?(:search)
        query_params['use_cases'] = params[:use_cases] if params.key?(:use_cases)
        query_params['descriptives'] = params[:descriptives] if params.key?(:descriptives)
        query_params['featured'] = params[:featured] if params.key?(:featured)
        query_params['min_notice_period_days'] = params[:min_notice_period_days] if params.key?(:min_notice_period_days)
        query_params['include_custom_rates'] = params[:include_custom_rates] if params.key?(:include_custom_rates)
        query_params['include_live_moderated'] = params[:include_live_moderated] if params.key?(:include_live_moderated)
        query_params['reader_app_enabled'] = params[:reader_app_enabled] if params.key?(:reader_app_enabled)
        query_params['owner_id'] = params[:owner_id] if params.key?(:owner_id)
        query_params['sort'] = params[:sort] if params.key?(:sort)
        query_params['page'] = params[:page] if params.key?(:page)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'GET',
          path: 'v1/shared-voices',
          query: query_params,
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetLibraryVoicesResponse.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      def samples
        @samples ||= Samples::Client.new(client: @client)
      end

      def collections
        @collections ||= Collections::Client.new(client: @client)
      end

      def settings
        @settings ||= Settings::Client.new(client: @client)
      end

      def accents
        @accents ||= Accents::Client.new(client: @client)
      end

      def ivc
        @ivc ||= Ivc::Client.new(client: @client)
      end

      def pvc
        @pvc ||= Pvc::Client.new(client: @client)
      end
    end
  end
end
