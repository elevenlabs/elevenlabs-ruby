# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module SpeechToSpeech
    class Client
      def initialize(client:)
        @client = client
      end

      # Transform audio from one voice to another. Maintain full control over emotion, timing and delivery.
      #
      # Returns a lazy, single-use Enumerator of the response body as binary chunks. The request is sent
      # on the first iteration and each chunk is yielded as it arrives, so playback or a file write can
      # start before the server has finished. `read` on the Enumerator returns the whole body as one
      # binary String. A non-2xx response raises its typed error from the first iteration or `read`, not
      # from this call.
      #
      # @return [Enumerator]
      # @param voice_id [String] ID of the voice to be used. Use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
      # @param enable_logging [Boolean, nil] When enable_logging is set to false zero retention mode will be used for the request. This will mean history features are unavailable for this request, including request stitching. Zero retention mode may only be used by enterprise customers.
      # @param optimize_streaming_latency [Integer, nil] You can turn on latency optimizations at some cost of quality. The best possible final latency varies by model. Possible values:
      #   0 - default mode (no latency optimizations)
      #   1 - normal latency optimizations (about 50% of possible latency improvement of option 3)
      #   2 - strong latency optimizations (about 75% of possible latency improvement of option 3)
      #   3 - max latency optimizations
      #   4 - max latency optimizations, but also with text normalizer turned off for even more latency savings (best latency, but can mispronounce eg numbers and dates).
      #
      #   Defaults to None.
      # @param output_format [String, nil] Output format of the generated audio. Formatted as codec_sample_rate_bitrate. So an mp3 with 22.05kHz sample rate at 32kbs is represented as mp3_22050_32. MP3 with 192kbps bitrate requires you to be subscribed to Creator tier or above. PCM and WAV formats with 44.1kHz sample rate requires you to be subscribed to Pro tier or above. Note that the μ-law format (sometimes written mu-law, often approximated as u-law) is commonly used for Twilio audio inputs.
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::SpeechToSpeech::Types::SpeechToSpeechRequest}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def convert(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :voice_id' if params[:voice_id].to_s.empty?
        query_params = {}
        query_params['enable_logging'] = params[:enable_logging] if params.key?(:enable_logging)
        query_params['optimize_streaming_latency'] = params[:optimize_streaming_latency] if params.key?(:optimize_streaming_latency)
        query_params['output_format'] = params[:output_format] if params.key?(:output_format)
        body = ::Elevenlabs::Internal::Multipart::FormData.new
        body.add_file(name: 'audio', file: params[:audio]) if params.key?(:audio)
        body.add(name: 'model_id', value: params[:model_id]) if params.key?(:model_id)
        body.add(name: 'voice_settings', value: params[:voice_settings]) if params.key?(:voice_settings)
        body.add(name: 'seed', value: params[:seed]) if params.key?(:seed)
        body.add(name: 'remove_background_noise', value: params[:remove_background_noise]) if params.key?(:remove_background_noise)
        body.add(name: 'file_format', value: params[:file_format]) if params.key?(:file_format)
        body.add(name: 'voice_changer_mode', value: params[:voice_changer_mode]) if params.key?(:voice_changer_mode)
        body.add(name: 'pitch_shift_semitones', value: params[:pitch_shift_semitones]) if params.key?(:pitch_shift_semitones)
        body.add(name: 'accent_strength', value: params[:accent_strength]) if params.key?(:accent_strength)
        body.add(name: 'melody_strength', value: params[:melody_strength]) if params.key?(:melody_strength)
        body.add(name: 'cadence_strength', value: params[:cadence_strength]) if params.key?(:cadence_strength)
        body.add(name: 'target_accent', value: params[:target_accent]) if params.key?(:target_accent)
        request = ::Elevenlabs::Internal::Multipart::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: "v1/voice-changer/#{URI.encode_uri_component(params[:voice_id].to_s)}",
          query: query_params,
          body: body,
          request_options: request_options,
        )
        ::Elevenlabs::Internal::Http::ByteStream.decode(@client, request) do |response|
          code = response.code.to_i
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Stream audio from one voice to another. Maintain full control over emotion, timing and delivery.
      #
      # Returns a lazy, single-use Enumerator of the response body as binary chunks. The request is sent
      # on the first iteration and each chunk is yielded as it arrives, so playback or a file write can
      # start before the server has finished. `read` on the Enumerator returns the whole body as one
      # binary String. A non-2xx response raises its typed error from the first iteration or `read`, not
      # from this call.
      #
      # @return [Enumerator]
      # @param voice_id [String] ID of the voice to be used. Use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
      # @param enable_logging [Boolean, nil] When enable_logging is set to false zero retention mode will be used for the request. This will mean history features are unavailable for this request, including request stitching. Zero retention mode may only be used by enterprise customers.
      # @param optimize_streaming_latency [Integer, nil] You can turn on latency optimizations at some cost of quality. The best possible final latency varies by model. Possible values:
      #   0 - default mode (no latency optimizations)
      #   1 - normal latency optimizations (about 50% of possible latency improvement of option 3)
      #   2 - strong latency optimizations (about 75% of possible latency improvement of option 3)
      #   3 - max latency optimizations
      #   4 - max latency optimizations, but also with text normalizer turned off for even more latency savings (best latency, but can mispronounce eg numbers and dates).
      #
      #   Defaults to None.
      # @param output_format [String, nil] Output format of the generated audio. Formatted as codec_sample_rate_bitrate. So an mp3 with 22.05kHz sample rate at 32kbs is represented as mp3_22050_32. MP3 with 192kbps bitrate requires you to be subscribed to Creator tier or above. PCM with 44.1kHz sample rate requires you to be subscribed to Pro tier or above. Note that the μ-law format (sometimes written mu-law, often approximated as u-law) is commonly used for Twilio audio inputs.
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::SpeechToSpeech::Types::SpeechToSpeechStreamRequest}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @raise [ArgumentError] A required path parameter is missing or empty.
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def stream(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        raise ArgumentError, 'missing keyword: :voice_id' if params[:voice_id].to_s.empty?
        query_params = {}
        query_params['enable_logging'] = params[:enable_logging] if params.key?(:enable_logging)
        query_params['optimize_streaming_latency'] = params[:optimize_streaming_latency] if params.key?(:optimize_streaming_latency)
        query_params['output_format'] = params[:output_format] if params.key?(:output_format)
        body = ::Elevenlabs::Internal::Multipart::FormData.new
        body.add_file(name: 'audio', file: params[:audio]) if params.key?(:audio)
        body.add(name: 'model_id', value: params[:model_id]) if params.key?(:model_id)
        body.add(name: 'voice_settings', value: params[:voice_settings]) if params.key?(:voice_settings)
        body.add(name: 'seed', value: params[:seed]) if params.key?(:seed)
        body.add(name: 'remove_background_noise', value: params[:remove_background_noise]) if params.key?(:remove_background_noise)
        body.add(name: 'file_format', value: params[:file_format]) if params.key?(:file_format)
        body.add(name: 'voice_changer_mode', value: params[:voice_changer_mode]) if params.key?(:voice_changer_mode)
        body.add(name: 'pitch_shift_semitones', value: params[:pitch_shift_semitones]) if params.key?(:pitch_shift_semitones)
        body.add(name: 'accent_strength', value: params[:accent_strength]) if params.key?(:accent_strength)
        body.add(name: 'melody_strength', value: params[:melody_strength]) if params.key?(:melody_strength)
        body.add(name: 'cadence_strength', value: params[:cadence_strength]) if params.key?(:cadence_strength)
        body.add(name: 'target_accent', value: params[:target_accent]) if params.key?(:target_accent)
        request = ::Elevenlabs::Internal::Multipart::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: "v1/voice-changer/#{URI.encode_uri_component(params[:voice_id].to_s)}/stream",
          query: query_params,
          body: body,
          request_options: request_options,
        )
        ::Elevenlabs::Internal::Http::ByteStream.decode(@client, request) do |response|
          code = response.code.to_i
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end
    end
  end
end
