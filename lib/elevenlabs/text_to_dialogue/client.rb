# frozen_string_literal: true

module Elevenlabs
  module TextToDialogue
    class Client
      def initialize(client:)
        @client = client
      end

      # Converts a list of text and voice ID pairs into speech (dialogue) and returns audio.
      #
      # Returns a lazy, single-use Enumerator of the response body as binary chunks. The request is sent
      # on the first iteration and each chunk is yielded as it arrives, so playback or a file write can
      # start before the server has finished. `read` on the Enumerator returns the whole body as one
      # binary String. A non-2xx response raises its typed error from the first iteration or `read`, not
      # from this call.
      #
      # @return [Enumerator]
      # @param output_format [String, nil] Output format of the generated audio. Formatted as codec_sample_rate_bitrate. So an mp3 with 22.05kHz sample rate at 32kbs is represented as mp3_22050_32. MP3 with 192kbps bitrate requires you to be subscribed to Creator tier or above. PCM and WAV formats with 44.1kHz sample rate requires you to be subscribed to Pro tier or above. Note that the μ-law format (sometimes written mu-law, often approximated as u-law) is commonly used for Twilio audio inputs.
      # @param enable_logging [Boolean, nil] When enable_logging is set to false zero retention mode will be used for the request. This will mean history features are unavailable for this request, including request stitching. Zero retention mode may only be used by enterprise customers.
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::TextToDialogue::Types::BodyTextToDialogueMultiVoiceV1TextToDialoguePost}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def convert(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params['output_format'] = params[:output_format] if params.key?(:output_format)
        query_params['enable_logging'] = params[:enable_logging] if params.key?(:enable_logging)
        request_body = ::Elevenlabs::TextToDialogue::Types::BodyTextToDialogueMultiVoiceV1TextToDialoguePost.new(params.except(:output_format, :enable_logging))
        request_body.validate! if request_body.respond_to?(:validate!)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: 'v1/text-to-dialogue',
          query: query_params,
          body: request_body.to_h.except('output_format', 'enable_logging'),
          accept: 'audio/mpeg',
          request_options: request_options,
        )
        ::Elevenlabs::Internal::Http::ByteStream.decode(@client, request) do |response|
          code = response.code.to_i
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Converts a list of text and voice ID pairs into speech (dialogue) and returns an audio stream.
      #
      # Returns a lazy, single-use Enumerator of the response body as binary chunks. The request is sent
      # on the first iteration and each chunk is yielded as it arrives, so playback or a file write can
      # start before the server has finished. `read` on the Enumerator returns the whole body as one
      # binary String. A non-2xx response raises its typed error from the first iteration or `read`, not
      # from this call.
      #
      # @return [Enumerator]
      # @param output_format [String, nil] Output format of the generated audio. Formatted as codec_sample_rate_bitrate. So an mp3 with 22.05kHz sample rate at 32kbs is represented as mp3_22050_32. MP3 with 192kbps bitrate requires you to be subscribed to Creator tier or above. PCM with 44.1kHz sample rate requires you to be subscribed to Pro tier or above. Note that the μ-law format (sometimes written mu-law, often approximated as u-law) is commonly used for Twilio audio inputs.
      # @param enable_logging [Boolean, nil] When enable_logging is set to false zero retention mode will be used for the request. This will mean history features are unavailable for this request, including request stitching. Zero retention mode may only be used by enterprise customers.
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::TextToDialogue::Types::BodyTextToDialogueMultiVoiceStreamingV1TextToDialogueStreamPost}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def stream(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params['output_format'] = params[:output_format] if params.key?(:output_format)
        query_params['enable_logging'] = params[:enable_logging] if params.key?(:enable_logging)
        request_body = ::Elevenlabs::TextToDialogue::Types::BodyTextToDialogueMultiVoiceStreamingV1TextToDialogueStreamPost.new(params.except(:output_format, :enable_logging))
        request_body.validate! if request_body.respond_to?(:validate!)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: 'v1/text-to-dialogue/stream',
          query: query_params,
          body: request_body.to_h.except('output_format', 'enable_logging'),
          accept: 'audio/mpeg',
          request_options: request_options,
        )
        ::Elevenlabs::Internal::Http::ByteStream.decode(@client, request) do |response|
          code = response.code.to_i
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Converts a list of text and voice ID pairs into speech (dialogue) and returns a stream of JSON blobs containing audio as a base64 encoded string and timestamps
      #
      # @param output_format [String, nil] Output format of the generated audio. Formatted as codec_sample_rate_bitrate. So an mp3 with 22.05kHz sample rate at 32kbs is represented as mp3_22050_32. MP3 with 192kbps bitrate requires you to be subscribed to Creator tier or above. PCM with 44.1kHz sample rate requires you to be subscribed to Pro tier or above. Note that the μ-law format (sometimes written mu-law, often approximated as u-law) is commonly used for Twilio audio inputs.
      # @param enable_logging [Boolean, nil] When enable_logging is set to false zero retention mode will be used for the request. This will mean history features are unavailable for this request, including request stitching. Zero retention mode may only be used by enterprise customers.
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::TextToDialogue::Types::BodyTextToDialogueStreamWithTimestamps}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::StreamingAudioChunkWithTimestampsAndVoiceSegmentsResponseModel]
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def stream_with_timestamps(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params['output_format'] = params[:output_format] if params.key?(:output_format)
        query_params['enable_logging'] = params[:enable_logging] if params.key?(:enable_logging)
        request_body = ::Elevenlabs::TextToDialogue::Types::BodyTextToDialogueStreamWithTimestamps.new(params.except(:output_format, :enable_logging))
        request_body.validate! if request_body.respond_to?(:validate!)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: 'v1/text-to-dialogue/stream/with-timestamps',
          query: query_params,
          body: request_body.to_h.except('output_format', 'enable_logging'),
          request_options: request_options,
        )
        chunks = ::Elevenlabs::Internal::Http::ByteStream.decode(@client, request) do |response|
          code = response.code.to_i
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
        ::Elevenlabs::Internal::Http::JsonStream.decode(chunks) do |message|
          result = ::Elevenlabs::Types::StreamingAudioChunkWithTimestampsAndVoiceSegmentsResponseModel.load(message)
          result.validate! if result.respond_to?(:validate!)
          result
        end
      end

      # Generate dialogue from text with precise character-level timing information for audio-text synchronization.
      #
      # @param output_format [String, nil] Output format of the generated audio. Formatted as codec_sample_rate_bitrate. So an mp3 with 22.05kHz sample rate at 32kbs is represented as mp3_22050_32. MP3 with 192kbps bitrate requires you to be subscribed to Creator tier or above. PCM and WAV formats with 44.1kHz sample rate requires you to be subscribed to Pro tier or above. Note that the μ-law format (sometimes written mu-law, often approximated as u-law) is commonly used for Twilio audio inputs.
      # @param enable_logging [Boolean, nil] When enable_logging is set to false zero retention mode will be used for the request. This will mean history features are unavailable for this request, including request stitching. Zero retention mode may only be used by enterprise customers.
      # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::TextToDialogue::Types::BodyTextToDialogueFullWithTimestamps}.
      # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
      # @return [::Elevenlabs::Types::AudioWithTimestampsAndVoiceSegmentsResponseModel]
      # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
      def convert_with_timestamps(request_options: {}, **params)
        params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params['output_format'] = params[:output_format] if params.key?(:output_format)
        query_params['enable_logging'] = params[:enable_logging] if params.key?(:enable_logging)
        request_body = ::Elevenlabs::TextToDialogue::Types::BodyTextToDialogueFullWithTimestamps.new(params.except(:output_format, :enable_logging))
        request_body.validate! if request_body.respond_to?(:validate!)
        request = ::Elevenlabs::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: 'POST',
          path: 'v1/text-to-dialogue/with-timestamps',
          query: query_params,
          body: request_body.to_h.except('output_format', 'enable_logging'),
          request_options: request_options,
        )
        response = @client.send(request)
        code = response.code.to_i
        if code.between?(200, 299)
          result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AudioWithTimestampsAndVoiceSegmentsResponseModel.load(body) }
          result.validate! if result.respond_to?(:validate!)
          result
        else
          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Opens a WebSocket connection to the `text_to_dialogue` channel.
      #
      # @param model_id [String, nil]
      # @param output_format [String, nil]
      # @param language_code [String, nil]
      # @param sync_alignment [Elevenlabs::Internal::Types::Boolean, nil]
      # @param apply_text_normalization [Elevenlabs::V1TextToDialogueStreamInput::Types::TextToDialogueRealtimeApplyTextNormalization, nil]
      # @param seed [Integer, nil]
      # @param enable_logging [Elevenlabs::Internal::Types::Boolean, nil]
      # @param reconnect [Hash, true, nil] Reopens the connection after the server closes or drops it:
      #   `:max_retries` (default 5) and `:backoff`, the first delay in seconds (default 1.0, doubling
      #   each retry). Off unless given.
      # @param connect_timeout [Numeric, nil] Seconds to wait for the handshake; 5 when nil.
      # @param request_options [Hash] `:base_url` replaces the server URL for this connection;
      #   `:additional_headers` and `:additional_query_parameters` are added to the handshake.
      # @yieldparam socket [TextToDialogueSocket] The connected socket; it is closed when the block returns.
      # @return [TextToDialogueSocket, Object] The connected socket, or the block's value when a block is given.
      def realtime(model_id: nil, output_format: nil, language_code: nil, sync_alignment: nil, apply_text_normalization: nil, seed: nil, enable_logging: nil, reconnect: nil, connect_timeout: nil, request_options: {}, &block)
        TextToDialogueSocket.connect(
          url: ::Elevenlabs::Internal::WebSocket::Handshake.url(
            base_url: request_options[:base_url] || @client.websocket_base_url || @client.base_url || '',
            path: '/v1/text-to-dialogue/stream-input',
            query: { 'model_id' => model_id, 'output_format' => output_format, 'language_code' => language_code, 'sync_alignment' => sync_alignment, 'apply_text_normalization' => apply_text_normalization, 'seed' => seed, 'enable_logging' => enable_logging },
            client_query: @client.websocket_query,
            request_options: request_options,
          ),
          headers: -> { ::Elevenlabs::Internal::WebSocket::Handshake.headers(client_headers: @client.websocket_headers, credentials: -> { @client.websocket_credentials }, request_options: request_options) },
          reconnect: reconnect,
          connect_timeout: connect_timeout,
          &block
        )
      end
    end
  end
end
