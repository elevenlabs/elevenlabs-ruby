# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'
require 'webmock/minitest'
require 'uri'

class AgentsWireTest < Minitest::Test
  # Class-scoped, not top-level: `rake test` loads every generated wire-test file into ONE Ruby
  # process, and a top-level `BASE_URL = ...` in each would redefine the same global constant
  # repeatedly (harmless here since the value never differs, but still a real
  # "already initialized constant" warning on every run after the first file).
  BASE_URL = 'https://wire-test.example.com'

  def setup
    WebMock.disable_net_connect!
  end

  def teardown
    WebMock.reset!
  end

  private

  # Preserve every value for repeated array query keys instead of collapsing to the last one.
  def wire_test_query(captured_uri)
    URI.decode_www_form(captured_uri.query.to_s).each_with_object({}) do |(key, value), query|
      (query[key] ||= []) << value
    end
  end

  # WebMock normalizes a captured request's header keys to Title-Case (`Api-Key`,
  # `Authorization`) regardless of the exact casing the SDK's own code used when it set the
  # header (e.g. `headers['api-key'] = ...`) -- confirmed against a real customer spec, where
  # every wire test asserting a non-canonically-cased header failed with `Actual: nil` despite
  # the SDK sending the header correctly. HTTP headers are case-insensitive by spec (RFC 7230
  # §3.2), so look them up that way rather than assuming any particular casing survives WebMock's
  # capture.
  def wire_test_header(headers, key)
    headers.find { |k, _| k.casecmp?(key) }&.last
  end

  public

  def test_create_sends_real_wire_request
    captured = nil
    # A `Regexp`, not a plain string: WebMock requires an EXACT URI match when the stub has no
    # query part, so a plain-string stub never matches a real request that has one (confirmed by
    # running this against a real GET with a query param -- it raised `NetConnectNotAllowedError`
    # instead of asserting anything). The query itself is asserted below via `wire_test_query`, not here.
    stub_request(:post, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/create')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 200, body: { 'agent_id' => 'test-value' }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    result = client.agents.create(enable_versioning: true, conversation_config: { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'turn_timeout' => 1, 'initial_wait_time' => 1, 'silence_end_call_timeout' => 1, 'speculative_turn' => true, 'retranscribe_on_turn_timeout' => true, 'interruption_ignore_terms' => ['test-value'], 'interruption_ignore_term_languages' => ['test-value'], 'merge_with_default_ignore_terms' => true, 'transcribe_on_disabled_interruptions' => true, 'noisy_environment_detection' => true, 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'expressive_mode' => true, 'stability' => 0, 'speed' => 0.7, 'similarity_boost' => 0, 'clone_strength' => 0, 'gain_db' => -12, 'enable_phoneme_tags' => true }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1, 'max_duration_warning_seconds' => 1, 'monitoring_enabled' => true, 'source_attribution' => true }, 'language_presets' => { 'key' => { 'overrides' => {} } }, 'vad' => {}, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'dynamic_variables' => {}, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value' } }, platform_settings: { 'evaluation' => {}, 'widget' => { 'bg_color' => 'test-value', 'text_color' => 'test-value', 'btn_color' => 'test-value', 'btn_text_color' => 'test-value', 'border_color' => 'test-value', 'focus_color' => 'test-value', 'border_radius' => 1, 'btn_radius' => 1, 'action_text' => 'test-value', 'start_call_text' => 'test-value', 'end_call_text' => 'test-value', 'expand_text' => 'test-value', 'listening_text' => 'test-value', 'speaking_text' => 'test-value', 'shareable_page_text' => 'test-value', 'shareable_page_show_terms' => true, 'terms_text' => 'test-value', 'terms_html' => 'test-value', 'terms_key' => 'test-value', 'show_avatar_when_collapsed' => true, 'disable_banner' => true, 'override_link' => 'test-value', 'markdown_link_include_www' => true, 'markdown_link_allow_http' => true, 'mic_muting_enabled' => true, 'transcript_enabled' => true, 'text_input_enabled' => true, 'conversation_mode_toggle_enabled' => true, 'default_expanded' => true, 'always_expanded' => true, 'dismissible' => true, 'show_agent_status' => true, 'show_conversation_id' => true, 'strip_audio_tags' => true, 'show_resize_button' => true, 'end_confirmation_enabled' => true, 'mobile_fullscreen' => true, 'transcript_speech_sync_enabled' => true, 'language_selector' => true, 'supports_text_only' => true, 'custom_avatar_path' => 'test-value' }, 'data_collection' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true, 'name' => 'test-value' } }, 'data_collection_scopes' => { 'key' => 'conversation' }, 'analysis_items' => {}, 'overrides' => { 'custom_llm_extra_body' => true, 'enable_conversation_initiation_client_data_from_webhook' => true, 'enable_starting_workflow_node_id_from_client' => true, 'enable_procedure_ids_from_client' => true }, 'workspace_overrides' => {}, 'testing' => {}, 'archived' => true, 'guardrails' => {}, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'auth' => { 'enable_auth' => true, 'require_origin_header' => true, 'shareable_token' => 'test-value' }, 'call_limits' => { 'agent_concurrency_limit' => 1, 'daily_limit' => 1, 'bursting_enabled' => true }, 'queueing_config' => { 'enabled' => true, 'wait_timeout_seconds' => 1800 }, 'privacy' => { 'record_voice' => true, 'retention_days' => 1, 'delete_transcript_and_pii' => true, 'delete_audio' => true, 'apply_to_existing_conversations' => true, 'zero_retention_mode' => true }, 'trust_context' => 'unknown', 'analysis_llm' => 'gpt-4o-mini', 'topic_discovery' => {}, 'sentiment_analysis' => {}, 'alerting' => { 'auto_resolve_after_inactive_minutes' => 1, 'environments' => ['test-value'] } }, workflow: { 'edges' => { 'key' => { 'source' => 'test-value', 'target' => 'test-value' } }, 'nodes' => { 'key' => { 'label' => 'test-value', 'edge_order' => ['test-value'] } }, 'prevent_subagent_loops' => true }, name: 'test-value', tags: ['test-value'])

    refute_nil(captured)
    assert_equal('POST', captured.method.to_s.upcase)
    assert_equal('/v1/convai/agents/create', captured.uri.path)
    assert_equal(['true'], wire_test_query(captured.uri)['enable_versioning'])
    assert_equal({ 'conversation_config' => { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'turn_timeout' => 1, 'initial_wait_time' => 1, 'silence_end_call_timeout' => 1, 'speculative_turn' => true, 'retranscribe_on_turn_timeout' => true, 'interruption_ignore_terms' => ['test-value'], 'interruption_ignore_term_languages' => ['test-value'], 'merge_with_default_ignore_terms' => true, 'transcribe_on_disabled_interruptions' => true, 'noisy_environment_detection' => true, 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'expressive_mode' => true, 'stability' => 0, 'speed' => 0.7, 'similarity_boost' => 0, 'clone_strength' => 0, 'gain_db' => -12, 'enable_phoneme_tags' => true }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1, 'max_duration_warning_seconds' => 1, 'monitoring_enabled' => true, 'source_attribution' => true }, 'language_presets' => { 'key' => { 'overrides' => {} } }, 'vad' => {}, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'dynamic_variables' => {}, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value' } }, 'platform_settings' => { 'evaluation' => {}, 'widget' => { 'bg_color' => 'test-value', 'text_color' => 'test-value', 'btn_color' => 'test-value', 'btn_text_color' => 'test-value', 'border_color' => 'test-value', 'focus_color' => 'test-value', 'border_radius' => 1, 'btn_radius' => 1, 'action_text' => 'test-value', 'start_call_text' => 'test-value', 'end_call_text' => 'test-value', 'expand_text' => 'test-value', 'listening_text' => 'test-value', 'speaking_text' => 'test-value', 'shareable_page_text' => 'test-value', 'shareable_page_show_terms' => true, 'terms_text' => 'test-value', 'terms_html' => 'test-value', 'terms_key' => 'test-value', 'show_avatar_when_collapsed' => true, 'disable_banner' => true, 'override_link' => 'test-value', 'markdown_link_include_www' => true, 'markdown_link_allow_http' => true, 'mic_muting_enabled' => true, 'transcript_enabled' => true, 'text_input_enabled' => true, 'conversation_mode_toggle_enabled' => true, 'default_expanded' => true, 'always_expanded' => true, 'dismissible' => true, 'show_agent_status' => true, 'show_conversation_id' => true, 'strip_audio_tags' => true, 'show_resize_button' => true, 'end_confirmation_enabled' => true, 'mobile_fullscreen' => true, 'transcript_speech_sync_enabled' => true, 'language_selector' => true, 'supports_text_only' => true, 'custom_avatar_path' => 'test-value' }, 'data_collection' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true, 'name' => 'test-value' } }, 'data_collection_scopes' => { 'key' => 'conversation' }, 'analysis_items' => {}, 'overrides' => { 'custom_llm_extra_body' => true, 'enable_conversation_initiation_client_data_from_webhook' => true, 'enable_starting_workflow_node_id_from_client' => true, 'enable_procedure_ids_from_client' => true }, 'workspace_overrides' => {}, 'testing' => {}, 'archived' => true, 'guardrails' => {}, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'auth' => { 'enable_auth' => true, 'require_origin_header' => true, 'shareable_token' => 'test-value' }, 'call_limits' => { 'agent_concurrency_limit' => 1, 'daily_limit' => 1, 'bursting_enabled' => true }, 'queueing_config' => { 'enabled' => true, 'wait_timeout_seconds' => 1800 }, 'privacy' => { 'record_voice' => true, 'retention_days' => 1, 'delete_transcript_and_pii' => true, 'delete_audio' => true, 'apply_to_existing_conversations' => true, 'zero_retention_mode' => true }, 'trust_context' => 'unknown', 'analysis_llm' => 'gpt-4o-mini', 'topic_discovery' => {}, 'sentiment_analysis' => {}, 'alerting' => { 'auto_resolve_after_inactive_minutes' => 1, 'environments' => ['test-value'] } }, 'workflow' => { 'edges' => { 'key' => { 'source' => 'test-value', 'target' => 'test-value' } }, 'nodes' => { 'key' => { 'label' => 'test-value', 'edge_order' => ['test-value'] } }, 'prevent_subagent_loops' => true }, 'name' => 'test-value', 'tags' => ['test-value'] }, JSON.parse(captured.body))
    refute_nil(result)
  end

  # `method.errorCase` is only ever set when the SDK actually raises a typed class for this
  # status -- fernMode raises for any declared 4xx/5xx (see `fernErrorClassNameForStatus`'s doc
  # comment in `wire-test-service-data.ts`), but legacy only raises a TYPED error when that status
  # declares a JSON body backed by a model; anything else is skipped rather than guessed.
  def test_create_raises_on_422
    captured = nil
    stub_request(:post, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/create')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 422, body: { 'detail' => [{ 'loc' => ['test-value'], 'msg' => 'test-value', 'type' => 'test-value' }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    assert_raises(::Elevenlabs::Errors::UnprocessableEntityError) { client.agents.create(enable_versioning: true, conversation_config: { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'turn_timeout' => 1, 'initial_wait_time' => 1, 'silence_end_call_timeout' => 1, 'speculative_turn' => true, 'retranscribe_on_turn_timeout' => true, 'interruption_ignore_terms' => ['test-value'], 'interruption_ignore_term_languages' => ['test-value'], 'merge_with_default_ignore_terms' => true, 'transcribe_on_disabled_interruptions' => true, 'noisy_environment_detection' => true, 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'expressive_mode' => true, 'stability' => 0, 'speed' => 0.7, 'similarity_boost' => 0, 'clone_strength' => 0, 'gain_db' => -12, 'enable_phoneme_tags' => true }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1, 'max_duration_warning_seconds' => 1, 'monitoring_enabled' => true, 'source_attribution' => true }, 'language_presets' => { 'key' => { 'overrides' => {} } }, 'vad' => {}, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'dynamic_variables' => {}, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value' } }, platform_settings: { 'evaluation' => {}, 'widget' => { 'bg_color' => 'test-value', 'text_color' => 'test-value', 'btn_color' => 'test-value', 'btn_text_color' => 'test-value', 'border_color' => 'test-value', 'focus_color' => 'test-value', 'border_radius' => 1, 'btn_radius' => 1, 'action_text' => 'test-value', 'start_call_text' => 'test-value', 'end_call_text' => 'test-value', 'expand_text' => 'test-value', 'listening_text' => 'test-value', 'speaking_text' => 'test-value', 'shareable_page_text' => 'test-value', 'shareable_page_show_terms' => true, 'terms_text' => 'test-value', 'terms_html' => 'test-value', 'terms_key' => 'test-value', 'show_avatar_when_collapsed' => true, 'disable_banner' => true, 'override_link' => 'test-value', 'markdown_link_include_www' => true, 'markdown_link_allow_http' => true, 'mic_muting_enabled' => true, 'transcript_enabled' => true, 'text_input_enabled' => true, 'conversation_mode_toggle_enabled' => true, 'default_expanded' => true, 'always_expanded' => true, 'dismissible' => true, 'show_agent_status' => true, 'show_conversation_id' => true, 'strip_audio_tags' => true, 'show_resize_button' => true, 'end_confirmation_enabled' => true, 'mobile_fullscreen' => true, 'transcript_speech_sync_enabled' => true, 'language_selector' => true, 'supports_text_only' => true, 'custom_avatar_path' => 'test-value' }, 'data_collection' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true, 'name' => 'test-value' } }, 'data_collection_scopes' => { 'key' => 'conversation' }, 'analysis_items' => {}, 'overrides' => { 'custom_llm_extra_body' => true, 'enable_conversation_initiation_client_data_from_webhook' => true, 'enable_starting_workflow_node_id_from_client' => true, 'enable_procedure_ids_from_client' => true }, 'workspace_overrides' => {}, 'testing' => {}, 'archived' => true, 'guardrails' => {}, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'auth' => { 'enable_auth' => true, 'require_origin_header' => true, 'shareable_token' => 'test-value' }, 'call_limits' => { 'agent_concurrency_limit' => 1, 'daily_limit' => 1, 'bursting_enabled' => true }, 'queueing_config' => { 'enabled' => true, 'wait_timeout_seconds' => 1800 }, 'privacy' => { 'record_voice' => true, 'retention_days' => 1, 'delete_transcript_and_pii' => true, 'delete_audio' => true, 'apply_to_existing_conversations' => true, 'zero_retention_mode' => true }, 'trust_context' => 'unknown', 'analysis_llm' => 'gpt-4o-mini', 'topic_discovery' => {}, 'sentiment_analysis' => {}, 'alerting' => { 'auto_resolve_after_inactive_minutes' => 1, 'environments' => ['test-value'] } }, workflow: { 'edges' => { 'key' => { 'source' => 'test-value', 'target' => 'test-value' } }, 'nodes' => { 'key' => { 'label' => 'test-value', 'edge_order' => ['test-value'] } }, 'prevent_subagent_loops' => true }, name: 'test-value', tags: ['test-value']) }
    # `assert_raises` only proves the right CLASS was raised, not that the mocked endpoint was
    # ever hit -- a bug that raises before the HTTP call (e.g. argument validation) would satisfy
    # it just as well. This is the same proof every other test in this file already requires.
    refute_nil(captured)
  end

  def test_get_sends_real_wire_request
    captured = nil
    # A `Regexp`, not a plain string: WebMock requires an EXACT URI match when the stub has no
    # query part, so a plain-string stub never matches a real request that has one (confirmed by
    # running this against a real GET with a query param -- it raised `NetConnectNotAllowedError`
    # instead of asserting anything). The query itself is asserted below via `wire_test_query`, not here.
    stub_request(:get, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/test-value')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 200, body: { 'agent_id' => 'test-value', 'name' => 'test-value', 'conversation_config' => { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'turn_timeout' => 1, 'initial_wait_time' => 1, 'silence_end_call_timeout' => 1, 'speculative_turn' => true, 'retranscribe_on_turn_timeout' => true, 'interruption_ignore_terms' => ['test-value'], 'interruption_ignore_term_languages' => ['test-value'], 'merge_with_default_ignore_terms' => true, 'transcribe_on_disabled_interruptions' => true, 'noisy_environment_detection' => true, 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'expressive_mode' => true, 'stability' => 0, 'speed' => 0.7, 'similarity_boost' => 0, 'clone_strength' => 0, 'gain_db' => -12, 'enable_phoneme_tags' => true }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1, 'max_duration_warning_seconds' => 1, 'monitoring_enabled' => true, 'source_attribution' => true }, 'language_presets' => { 'key' => { 'overrides' => {} } }, 'vad' => {}, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'dynamic_variables' => {}, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value' } }, 'metadata' => { 'created_at_unix_secs' => 1, 'updated_at_unix_secs' => 1 }, 'platform_settings' => { 'evaluation' => {}, 'widget' => { 'bg_color' => 'test-value', 'text_color' => 'test-value', 'btn_color' => 'test-value', 'btn_text_color' => 'test-value', 'border_color' => 'test-value', 'focus_color' => 'test-value', 'border_radius' => 1, 'btn_radius' => 1, 'action_text' => 'test-value', 'start_call_text' => 'test-value', 'end_call_text' => 'test-value', 'expand_text' => 'test-value', 'listening_text' => 'test-value', 'speaking_text' => 'test-value', 'shareable_page_text' => 'test-value', 'shareable_page_show_terms' => true, 'terms_text' => 'test-value', 'terms_html' => 'test-value', 'terms_key' => 'test-value', 'show_avatar_when_collapsed' => true, 'disable_banner' => true, 'override_link' => 'test-value', 'markdown_link_include_www' => true, 'markdown_link_allow_http' => true, 'mic_muting_enabled' => true, 'transcript_enabled' => true, 'text_input_enabled' => true, 'conversation_mode_toggle_enabled' => true, 'default_expanded' => true, 'always_expanded' => true, 'dismissible' => true, 'show_agent_status' => true, 'show_conversation_id' => true, 'strip_audio_tags' => true, 'show_resize_button' => true, 'end_confirmation_enabled' => true, 'mobile_fullscreen' => true, 'transcript_speech_sync_enabled' => true, 'language_selector' => true, 'supports_text_only' => true, 'custom_avatar_path' => 'test-value' }, 'data_collection' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true, 'name' => 'test-value' } }, 'data_collection_scopes' => { 'key' => 'conversation' }, 'analysis_items' => {}, 'overrides' => { 'custom_llm_extra_body' => true, 'enable_conversation_initiation_client_data_from_webhook' => true, 'enable_starting_workflow_node_id_from_client' => true, 'enable_procedure_ids_from_client' => true }, 'workspace_overrides' => {}, 'testing' => {}, 'archived' => true, 'guardrails' => {}, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'auth' => { 'enable_auth' => true, 'require_origin_header' => true, 'shareable_token' => 'test-value' }, 'call_limits' => { 'agent_concurrency_limit' => 1, 'daily_limit' => 1, 'bursting_enabled' => true }, 'queueing_config' => { 'enabled' => true, 'wait_timeout_seconds' => 1800 }, 'privacy' => { 'record_voice' => true, 'retention_days' => 1, 'delete_transcript_and_pii' => true, 'delete_audio' => true, 'apply_to_existing_conversations' => true, 'zero_retention_mode' => true }, 'trust_context' => 'unknown', 'analysis_llm' => 'gpt-4o-mini', 'topic_discovery' => {}, 'sentiment_analysis' => {}, 'alerting' => { 'auto_resolve_after_inactive_minutes' => 1, 'environments' => ['test-value'] }, 'safety' => { 'is_blocked_ivc' => true, 'is_blocked_non_ivc' => true, 'ignore_safety_evaluation' => true } }, 'phone_numbers' => [{ 'phone_number' => 'test-value', 'label' => 'test-value', 'supports_inbound' => true, 'supports_outbound' => true, 'phone_number_id' => 'test-value' }], 'whatsapp_accounts' => [{ 'business_account_id' => 'test-value', 'phone_number_id' => 'test-value', 'business_account_name' => 'test-value', 'phone_number_name' => 'test-value', 'phone_number' => 'test-value', 'account_type' => 'cloud_api', 'assigned_agent_id' => 'test-value', 'enable_messaging' => true, 'enable_audio_message_response' => true, 'enable_typing_indicator' => true, 'assigned_agent_name' => 'test-value', 'is_token_expired' => true }], 'workflow' => { 'edges' => { 'key' => { 'source' => 'test-value', 'target' => 'test-value', 'forward_condition' => { 'label' => 'test-value', 'type' => 'unconditional' }, 'backward_condition' => { 'label' => 'test-value', 'type' => 'unconditional' }, 'reroutes' => [{ 'x' => 1, 'y' => 1 }] } }, 'nodes' => { 'key' => { 'type' => 'start', 'label' => 'test-value', 'position' => { 'x' => 1, 'y' => 1 }, 'edge_order' => ['test-value'] } }, 'prevent_subagent_loops' => true }, 'access_info' => { 'is_creator' => true, 'creator_name' => 'test-value', 'creator_email' => 'test-value', 'role' => 'admin', 'anonymous_access_level_override' => 'admin', 'access_source' => 'creator' }, 'tags' => ['test-value'], 'version_id' => 'test-value', 'branch_id' => 'test-value', 'main_branch_id' => 'test-value', 'procedures' => { 'key' => { 'procedure_id' => 'test-value', 'version_id' => 'test-value', 'name' => 'test-value', 'type' => 'free_form', 'trigger' => 'test-value', 'referenced_tool_ids' => ['test-value'], 'referenced_kb_ids' => ['test-value'], 'referenced_procedure_ids' => ['test-value'], 'referenced_dynamic_variables' => ['test-value'], 'written_dynamic_variables' => ['test-value'], 'folder_parent_id' => 'test-value', 'visibility' => { 'expression' => { 'type' => 'string_literal', 'value' => 'test-value' } } } }, 'default_hold_audio_url' => 'test-value' }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    result = client.agents.get(agent_id: 'test-value', version_id: 'test-value', branch_id: 'test-value', include_procedure_generated_workflow_elements: true)

    refute_nil(captured)
    assert_equal('GET', captured.method.to_s.upcase)
    assert_equal('/v1/convai/agents/test-value', captured.uri.path)
    assert_equal(['test-value'], wire_test_query(captured.uri)['version_id'])
    assert_equal(['test-value'], wire_test_query(captured.uri)['branch_id'])
    assert_equal(['true'], wire_test_query(captured.uri)['include_procedure_generated_workflow_elements'])
    refute_nil(result)
  end

  # `method.errorCase` is only ever set when the SDK actually raises a typed class for this
  # status -- fernMode raises for any declared 4xx/5xx (see `fernErrorClassNameForStatus`'s doc
  # comment in `wire-test-service-data.ts`), but legacy only raises a TYPED error when that status
  # declares a JSON body backed by a model; anything else is skipped rather than guessed.
  def test_get_raises_on_422
    captured = nil
    stub_request(:get, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/test-value')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 422, body: { 'detail' => [{ 'loc' => ['test-value'], 'msg' => 'test-value', 'type' => 'test-value' }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    assert_raises(::Elevenlabs::Errors::UnprocessableEntityError) { client.agents.get(agent_id: 'test-value', version_id: 'test-value', branch_id: 'test-value', include_procedure_generated_workflow_elements: true) }
    # `assert_raises` only proves the right CLASS was raised, not that the mocked endpoint was
    # ever hit -- a bug that raises before the HTTP call (e.g. argument validation) would satisfy
    # it just as well. This is the same proof every other test in this file already requires.
    refute_nil(captured)
  end

  def test_update_sends_real_wire_request
    captured = nil
    # A `Regexp`, not a plain string: WebMock requires an EXACT URI match when the stub has no
    # query part, so a plain-string stub never matches a real request that has one (confirmed by
    # running this against a real GET with a query param -- it raised `NetConnectNotAllowedError`
    # instead of asserting anything). The query itself is asserted below via `wire_test_query`, not here.
    stub_request(:patch, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/test-value')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 200, body: { 'agent_id' => 'test-value', 'name' => 'test-value', 'conversation_config' => { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'turn_timeout' => 1, 'initial_wait_time' => 1, 'silence_end_call_timeout' => 1, 'speculative_turn' => true, 'retranscribe_on_turn_timeout' => true, 'interruption_ignore_terms' => ['test-value'], 'interruption_ignore_term_languages' => ['test-value'], 'merge_with_default_ignore_terms' => true, 'transcribe_on_disabled_interruptions' => true, 'noisy_environment_detection' => true, 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'expressive_mode' => true, 'stability' => 0, 'speed' => 0.7, 'similarity_boost' => 0, 'clone_strength' => 0, 'gain_db' => -12, 'enable_phoneme_tags' => true }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1, 'max_duration_warning_seconds' => 1, 'monitoring_enabled' => true, 'source_attribution' => true }, 'language_presets' => { 'key' => { 'overrides' => {} } }, 'vad' => {}, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'dynamic_variables' => {}, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value' } }, 'metadata' => { 'created_at_unix_secs' => 1, 'updated_at_unix_secs' => 1 }, 'platform_settings' => { 'evaluation' => {}, 'widget' => { 'bg_color' => 'test-value', 'text_color' => 'test-value', 'btn_color' => 'test-value', 'btn_text_color' => 'test-value', 'border_color' => 'test-value', 'focus_color' => 'test-value', 'border_radius' => 1, 'btn_radius' => 1, 'action_text' => 'test-value', 'start_call_text' => 'test-value', 'end_call_text' => 'test-value', 'expand_text' => 'test-value', 'listening_text' => 'test-value', 'speaking_text' => 'test-value', 'shareable_page_text' => 'test-value', 'shareable_page_show_terms' => true, 'terms_text' => 'test-value', 'terms_html' => 'test-value', 'terms_key' => 'test-value', 'show_avatar_when_collapsed' => true, 'disable_banner' => true, 'override_link' => 'test-value', 'markdown_link_include_www' => true, 'markdown_link_allow_http' => true, 'mic_muting_enabled' => true, 'transcript_enabled' => true, 'text_input_enabled' => true, 'conversation_mode_toggle_enabled' => true, 'default_expanded' => true, 'always_expanded' => true, 'dismissible' => true, 'show_agent_status' => true, 'show_conversation_id' => true, 'strip_audio_tags' => true, 'show_resize_button' => true, 'end_confirmation_enabled' => true, 'mobile_fullscreen' => true, 'transcript_speech_sync_enabled' => true, 'language_selector' => true, 'supports_text_only' => true, 'custom_avatar_path' => 'test-value' }, 'data_collection' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true, 'name' => 'test-value' } }, 'data_collection_scopes' => { 'key' => 'conversation' }, 'analysis_items' => {}, 'overrides' => { 'custom_llm_extra_body' => true, 'enable_conversation_initiation_client_data_from_webhook' => true, 'enable_starting_workflow_node_id_from_client' => true, 'enable_procedure_ids_from_client' => true }, 'workspace_overrides' => {}, 'testing' => {}, 'archived' => true, 'guardrails' => {}, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'auth' => { 'enable_auth' => true, 'require_origin_header' => true, 'shareable_token' => 'test-value' }, 'call_limits' => { 'agent_concurrency_limit' => 1, 'daily_limit' => 1, 'bursting_enabled' => true }, 'queueing_config' => { 'enabled' => true, 'wait_timeout_seconds' => 1800 }, 'privacy' => { 'record_voice' => true, 'retention_days' => 1, 'delete_transcript_and_pii' => true, 'delete_audio' => true, 'apply_to_existing_conversations' => true, 'zero_retention_mode' => true }, 'trust_context' => 'unknown', 'analysis_llm' => 'gpt-4o-mini', 'topic_discovery' => {}, 'sentiment_analysis' => {}, 'alerting' => { 'auto_resolve_after_inactive_minutes' => 1, 'environments' => ['test-value'] }, 'safety' => { 'is_blocked_ivc' => true, 'is_blocked_non_ivc' => true, 'ignore_safety_evaluation' => true } }, 'phone_numbers' => [{ 'phone_number' => 'test-value', 'label' => 'test-value', 'supports_inbound' => true, 'supports_outbound' => true, 'phone_number_id' => 'test-value' }], 'whatsapp_accounts' => [{ 'business_account_id' => 'test-value', 'phone_number_id' => 'test-value', 'business_account_name' => 'test-value', 'phone_number_name' => 'test-value', 'phone_number' => 'test-value', 'account_type' => 'cloud_api', 'assigned_agent_id' => 'test-value', 'enable_messaging' => true, 'enable_audio_message_response' => true, 'enable_typing_indicator' => true, 'assigned_agent_name' => 'test-value', 'is_token_expired' => true }], 'workflow' => { 'edges' => { 'key' => { 'source' => 'test-value', 'target' => 'test-value', 'forward_condition' => { 'label' => 'test-value', 'type' => 'unconditional' }, 'backward_condition' => { 'label' => 'test-value', 'type' => 'unconditional' }, 'reroutes' => [{ 'x' => 1, 'y' => 1 }] } }, 'nodes' => { 'key' => { 'type' => 'start', 'label' => 'test-value', 'position' => { 'x' => 1, 'y' => 1 }, 'edge_order' => ['test-value'] } }, 'prevent_subagent_loops' => true }, 'access_info' => { 'is_creator' => true, 'creator_name' => 'test-value', 'creator_email' => 'test-value', 'role' => 'admin', 'anonymous_access_level_override' => 'admin', 'access_source' => 'creator' }, 'tags' => ['test-value'], 'version_id' => 'test-value', 'branch_id' => 'test-value', 'main_branch_id' => 'test-value', 'procedures' => { 'key' => { 'procedure_id' => 'test-value', 'version_id' => 'test-value', 'name' => 'test-value', 'type' => 'free_form', 'trigger' => 'test-value', 'referenced_tool_ids' => ['test-value'], 'referenced_kb_ids' => ['test-value'], 'referenced_procedure_ids' => ['test-value'], 'referenced_dynamic_variables' => ['test-value'], 'written_dynamic_variables' => ['test-value'], 'folder_parent_id' => 'test-value', 'visibility' => { 'expression' => { 'type' => 'string_literal', 'value' => 'test-value' } } } }, 'default_hold_audio_url' => 'test-value' }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    result = client.agents.update(agent_id: 'test-value', enable_versioning_if_not_enabled: true, branch_id: 'test-value', include_procedure_generated_workflow_elements: true, conversation_config: { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'turn_timeout' => 1, 'initial_wait_time' => 1, 'silence_end_call_timeout' => 1, 'speculative_turn' => true, 'retranscribe_on_turn_timeout' => true, 'interruption_ignore_terms' => ['test-value'], 'interruption_ignore_term_languages' => ['test-value'], 'merge_with_default_ignore_terms' => true, 'transcribe_on_disabled_interruptions' => true, 'noisy_environment_detection' => true, 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'expressive_mode' => true, 'stability' => 0, 'speed' => 0.7, 'similarity_boost' => 0, 'clone_strength' => 0, 'gain_db' => -12, 'enable_phoneme_tags' => true }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1, 'max_duration_warning_seconds' => 1, 'monitoring_enabled' => true, 'source_attribution' => true }, 'language_presets' => { 'key' => { 'overrides' => {} } }, 'vad' => {}, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'dynamic_variables' => {}, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value' } }, platform_settings: { 'evaluation' => {}, 'widget' => { 'bg_color' => 'test-value', 'text_color' => 'test-value', 'btn_color' => 'test-value', 'btn_text_color' => 'test-value', 'border_color' => 'test-value', 'focus_color' => 'test-value', 'border_radius' => 1, 'btn_radius' => 1, 'action_text' => 'test-value', 'start_call_text' => 'test-value', 'end_call_text' => 'test-value', 'expand_text' => 'test-value', 'listening_text' => 'test-value', 'speaking_text' => 'test-value', 'shareable_page_text' => 'test-value', 'shareable_page_show_terms' => true, 'terms_text' => 'test-value', 'terms_html' => 'test-value', 'terms_key' => 'test-value', 'show_avatar_when_collapsed' => true, 'disable_banner' => true, 'override_link' => 'test-value', 'markdown_link_include_www' => true, 'markdown_link_allow_http' => true, 'mic_muting_enabled' => true, 'transcript_enabled' => true, 'text_input_enabled' => true, 'conversation_mode_toggle_enabled' => true, 'default_expanded' => true, 'always_expanded' => true, 'dismissible' => true, 'show_agent_status' => true, 'show_conversation_id' => true, 'strip_audio_tags' => true, 'show_resize_button' => true, 'end_confirmation_enabled' => true, 'mobile_fullscreen' => true, 'transcript_speech_sync_enabled' => true, 'language_selector' => true, 'supports_text_only' => true, 'custom_avatar_path' => 'test-value' }, 'data_collection' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true, 'name' => 'test-value' } }, 'data_collection_scopes' => { 'key' => 'conversation' }, 'analysis_items' => {}, 'overrides' => { 'custom_llm_extra_body' => true, 'enable_conversation_initiation_client_data_from_webhook' => true, 'enable_starting_workflow_node_id_from_client' => true, 'enable_procedure_ids_from_client' => true }, 'workspace_overrides' => {}, 'testing' => {}, 'archived' => true, 'guardrails' => {}, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'auth' => { 'enable_auth' => true, 'require_origin_header' => true, 'shareable_token' => 'test-value' }, 'call_limits' => { 'agent_concurrency_limit' => 1, 'daily_limit' => 1, 'bursting_enabled' => true }, 'queueing_config' => { 'enabled' => true, 'wait_timeout_seconds' => 1800 }, 'privacy' => { 'record_voice' => true, 'retention_days' => 1, 'delete_transcript_and_pii' => true, 'delete_audio' => true, 'apply_to_existing_conversations' => true, 'zero_retention_mode' => true }, 'trust_context' => 'unknown', 'analysis_llm' => 'gpt-4o-mini', 'topic_discovery' => {}, 'sentiment_analysis' => {}, 'alerting' => { 'auto_resolve_after_inactive_minutes' => 1, 'environments' => ['test-value'] } }, workflow: { 'edges' => { 'key' => { 'source' => 'test-value', 'target' => 'test-value' } }, 'nodes' => { 'key' => { 'label' => 'test-value', 'edge_order' => ['test-value'] } }, 'prevent_subagent_loops' => true }, name: 'test-value', tags: ['test-value'], version_description: 'test-value', procedures: { 'key' => { 'procedure_id' => 'test-value', 'version_id' => 'test-value' } })

    refute_nil(captured)
    assert_equal('PATCH', captured.method.to_s.upcase)
    assert_equal('/v1/convai/agents/test-value', captured.uri.path)
    assert_equal(['true'], wire_test_query(captured.uri)['enable_versioning_if_not_enabled'])
    assert_equal(['test-value'], wire_test_query(captured.uri)['branch_id'])
    assert_equal(['true'], wire_test_query(captured.uri)['include_procedure_generated_workflow_elements'])
    assert_equal({ 'conversation_config' => { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'turn_timeout' => 1, 'initial_wait_time' => 1, 'silence_end_call_timeout' => 1, 'speculative_turn' => true, 'retranscribe_on_turn_timeout' => true, 'interruption_ignore_terms' => ['test-value'], 'interruption_ignore_term_languages' => ['test-value'], 'merge_with_default_ignore_terms' => true, 'transcribe_on_disabled_interruptions' => true, 'noisy_environment_detection' => true, 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'expressive_mode' => true, 'stability' => 0, 'speed' => 0.7, 'similarity_boost' => 0, 'clone_strength' => 0, 'gain_db' => -12, 'enable_phoneme_tags' => true }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1, 'max_duration_warning_seconds' => 1, 'monitoring_enabled' => true, 'source_attribution' => true }, 'language_presets' => { 'key' => { 'overrides' => {} } }, 'vad' => {}, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'dynamic_variables' => {}, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value' } }, 'platform_settings' => { 'evaluation' => {}, 'widget' => { 'bg_color' => 'test-value', 'text_color' => 'test-value', 'btn_color' => 'test-value', 'btn_text_color' => 'test-value', 'border_color' => 'test-value', 'focus_color' => 'test-value', 'border_radius' => 1, 'btn_radius' => 1, 'action_text' => 'test-value', 'start_call_text' => 'test-value', 'end_call_text' => 'test-value', 'expand_text' => 'test-value', 'listening_text' => 'test-value', 'speaking_text' => 'test-value', 'shareable_page_text' => 'test-value', 'shareable_page_show_terms' => true, 'terms_text' => 'test-value', 'terms_html' => 'test-value', 'terms_key' => 'test-value', 'show_avatar_when_collapsed' => true, 'disable_banner' => true, 'override_link' => 'test-value', 'markdown_link_include_www' => true, 'markdown_link_allow_http' => true, 'mic_muting_enabled' => true, 'transcript_enabled' => true, 'text_input_enabled' => true, 'conversation_mode_toggle_enabled' => true, 'default_expanded' => true, 'always_expanded' => true, 'dismissible' => true, 'show_agent_status' => true, 'show_conversation_id' => true, 'strip_audio_tags' => true, 'show_resize_button' => true, 'end_confirmation_enabled' => true, 'mobile_fullscreen' => true, 'transcript_speech_sync_enabled' => true, 'language_selector' => true, 'supports_text_only' => true, 'custom_avatar_path' => 'test-value' }, 'data_collection' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true, 'name' => 'test-value' } }, 'data_collection_scopes' => { 'key' => 'conversation' }, 'analysis_items' => {}, 'overrides' => { 'custom_llm_extra_body' => true, 'enable_conversation_initiation_client_data_from_webhook' => true, 'enable_starting_workflow_node_id_from_client' => true, 'enable_procedure_ids_from_client' => true }, 'workspace_overrides' => {}, 'testing' => {}, 'archived' => true, 'guardrails' => {}, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'auth' => { 'enable_auth' => true, 'require_origin_header' => true, 'shareable_token' => 'test-value' }, 'call_limits' => { 'agent_concurrency_limit' => 1, 'daily_limit' => 1, 'bursting_enabled' => true }, 'queueing_config' => { 'enabled' => true, 'wait_timeout_seconds' => 1800 }, 'privacy' => { 'record_voice' => true, 'retention_days' => 1, 'delete_transcript_and_pii' => true, 'delete_audio' => true, 'apply_to_existing_conversations' => true, 'zero_retention_mode' => true }, 'trust_context' => 'unknown', 'analysis_llm' => 'gpt-4o-mini', 'topic_discovery' => {}, 'sentiment_analysis' => {}, 'alerting' => { 'auto_resolve_after_inactive_minutes' => 1, 'environments' => ['test-value'] } }, 'workflow' => { 'edges' => { 'key' => { 'source' => 'test-value', 'target' => 'test-value' } }, 'nodes' => { 'key' => { 'label' => 'test-value', 'edge_order' => ['test-value'] } }, 'prevent_subagent_loops' => true }, 'name' => 'test-value', 'tags' => ['test-value'], 'version_description' => 'test-value', 'procedures' => { 'key' => { 'procedure_id' => 'test-value', 'version_id' => 'test-value' } } }, JSON.parse(captured.body))
    refute_nil(result)
  end

  # `method.errorCase` is only ever set when the SDK actually raises a typed class for this
  # status -- fernMode raises for any declared 4xx/5xx (see `fernErrorClassNameForStatus`'s doc
  # comment in `wire-test-service-data.ts`), but legacy only raises a TYPED error when that status
  # declares a JSON body backed by a model; anything else is skipped rather than guessed.
  def test_update_raises_on_422
    captured = nil
    stub_request(:patch, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/test-value')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 422, body: { 'detail' => [{ 'loc' => ['test-value'], 'msg' => 'test-value', 'type' => 'test-value' }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    assert_raises(::Elevenlabs::Errors::UnprocessableEntityError) { client.agents.update(agent_id: 'test-value', enable_versioning_if_not_enabled: true, branch_id: 'test-value', include_procedure_generated_workflow_elements: true, conversation_config: { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'turn_timeout' => 1, 'initial_wait_time' => 1, 'silence_end_call_timeout' => 1, 'speculative_turn' => true, 'retranscribe_on_turn_timeout' => true, 'interruption_ignore_terms' => ['test-value'], 'interruption_ignore_term_languages' => ['test-value'], 'merge_with_default_ignore_terms' => true, 'transcribe_on_disabled_interruptions' => true, 'noisy_environment_detection' => true, 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'expressive_mode' => true, 'stability' => 0, 'speed' => 0.7, 'similarity_boost' => 0, 'clone_strength' => 0, 'gain_db' => -12, 'enable_phoneme_tags' => true }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1, 'max_duration_warning_seconds' => 1, 'monitoring_enabled' => true, 'source_attribution' => true }, 'language_presets' => { 'key' => { 'overrides' => {} } }, 'vad' => {}, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'dynamic_variables' => {}, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value' } }, platform_settings: { 'evaluation' => {}, 'widget' => { 'bg_color' => 'test-value', 'text_color' => 'test-value', 'btn_color' => 'test-value', 'btn_text_color' => 'test-value', 'border_color' => 'test-value', 'focus_color' => 'test-value', 'border_radius' => 1, 'btn_radius' => 1, 'action_text' => 'test-value', 'start_call_text' => 'test-value', 'end_call_text' => 'test-value', 'expand_text' => 'test-value', 'listening_text' => 'test-value', 'speaking_text' => 'test-value', 'shareable_page_text' => 'test-value', 'shareable_page_show_terms' => true, 'terms_text' => 'test-value', 'terms_html' => 'test-value', 'terms_key' => 'test-value', 'show_avatar_when_collapsed' => true, 'disable_banner' => true, 'override_link' => 'test-value', 'markdown_link_include_www' => true, 'markdown_link_allow_http' => true, 'mic_muting_enabled' => true, 'transcript_enabled' => true, 'text_input_enabled' => true, 'conversation_mode_toggle_enabled' => true, 'default_expanded' => true, 'always_expanded' => true, 'dismissible' => true, 'show_agent_status' => true, 'show_conversation_id' => true, 'strip_audio_tags' => true, 'show_resize_button' => true, 'end_confirmation_enabled' => true, 'mobile_fullscreen' => true, 'transcript_speech_sync_enabled' => true, 'language_selector' => true, 'supports_text_only' => true, 'custom_avatar_path' => 'test-value' }, 'data_collection' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true, 'name' => 'test-value' } }, 'data_collection_scopes' => { 'key' => 'conversation' }, 'analysis_items' => {}, 'overrides' => { 'custom_llm_extra_body' => true, 'enable_conversation_initiation_client_data_from_webhook' => true, 'enable_starting_workflow_node_id_from_client' => true, 'enable_procedure_ids_from_client' => true }, 'workspace_overrides' => {}, 'testing' => {}, 'archived' => true, 'guardrails' => {}, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'auth' => { 'enable_auth' => true, 'require_origin_header' => true, 'shareable_token' => 'test-value' }, 'call_limits' => { 'agent_concurrency_limit' => 1, 'daily_limit' => 1, 'bursting_enabled' => true }, 'queueing_config' => { 'enabled' => true, 'wait_timeout_seconds' => 1800 }, 'privacy' => { 'record_voice' => true, 'retention_days' => 1, 'delete_transcript_and_pii' => true, 'delete_audio' => true, 'apply_to_existing_conversations' => true, 'zero_retention_mode' => true }, 'trust_context' => 'unknown', 'analysis_llm' => 'gpt-4o-mini', 'topic_discovery' => {}, 'sentiment_analysis' => {}, 'alerting' => { 'auto_resolve_after_inactive_minutes' => 1, 'environments' => ['test-value'] } }, workflow: { 'edges' => { 'key' => { 'source' => 'test-value', 'target' => 'test-value' } }, 'nodes' => { 'key' => { 'label' => 'test-value', 'edge_order' => ['test-value'] } }, 'prevent_subagent_loops' => true }, name: 'test-value', tags: ['test-value'], version_description: 'test-value', procedures: { 'key' => { 'procedure_id' => 'test-value', 'version_id' => 'test-value' } }) }
    # `assert_raises` only proves the right CLASS was raised, not that the mocked endpoint was
    # ever hit -- a bug that raises before the HTTP call (e.g. argument validation) would satisfy
    # it just as well. This is the same proof every other test in this file already requires.
    refute_nil(captured)
  end

  def test_delete_sends_real_wire_request
    captured = nil
    # A `Regexp`, not a plain string: WebMock requires an EXACT URI match when the stub has no
    # query part, so a plain-string stub never matches a real request that has one (confirmed by
    # running this against a real GET with a query param -- it raised `NetConnectNotAllowedError`
    # instead of asserting anything). The query itself is asserted below via `wire_test_query`, not here.
    stub_request(:delete, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/test-value')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 200, body: nil.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    client.agents.delete(agent_id: 'test-value', force: true)

    refute_nil(captured)
    assert_equal('DELETE', captured.method.to_s.upcase)
    assert_equal('/v1/convai/agents/test-value', captured.uri.path)
    assert_equal(['true'], wire_test_query(captured.uri)['force'])
  end

  # `method.errorCase` is only ever set when the SDK actually raises a typed class for this
  # status -- fernMode raises for any declared 4xx/5xx (see `fernErrorClassNameForStatus`'s doc
  # comment in `wire-test-service-data.ts`), but legacy only raises a TYPED error when that status
  # declares a JSON body backed by a model; anything else is skipped rather than guessed.
  def test_delete_raises_on_422
    captured = nil
    stub_request(:delete, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/test-value')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 422, body: { 'detail' => [{ 'loc' => ['test-value'], 'msg' => 'test-value', 'type' => 'test-value' }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    assert_raises(::Elevenlabs::Errors::UnprocessableEntityError) { client.agents.delete(agent_id: 'test-value', force: true) }
    # `assert_raises` only proves the right CLASS was raised, not that the mocked endpoint was
    # ever hit -- a bug that raises before the HTTP call (e.g. argument validation) would satisfy
    # it just as well. This is the same proof every other test in this file already requires.
    refute_nil(captured)
  end

  def test_list_sends_real_wire_request
    captured = nil
    # A `Regexp`, not a plain string: WebMock requires an EXACT URI match when the stub has no
    # query part, so a plain-string stub never matches a real request that has one (confirmed by
    # running this against a real GET with a query param -- it raised `NetConnectNotAllowedError`
    # instead of asserting anything). The query itself is asserted below via `wire_test_query`, not here.
    stub_request(:get, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 200, body: { 'agents' => [{ 'agent_id' => 'test-value', 'name' => 'test-value', 'voice_id' => 'test-value', 'tags' => ['test-value'], 'created_at_unix_secs' => 1, 'updated_at_unix_secs' => 1, 'access_info' => { 'is_creator' => true, 'creator_name' => 'test-value', 'creator_email' => 'test-value', 'role' => 'admin' }, 'last_call_time_unix_secs' => 1, 'archived' => true }], 'next_cursor' => 'test-value', 'has_more' => true }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    result = client.agents.list(page_size: 1, search: 'test-value', archived: true, show_only_owned_agents: true, created_by_user_id: 'test-value', tags: ['test-value'], sort_direction: 'asc', sort_by: 'name', cursor: 'test-value')

    refute_nil(captured)
    assert_equal('GET', captured.method.to_s.upcase)
    assert_equal('/v1/convai/agents', captured.uri.path)
    assert_equal(['1'], wire_test_query(captured.uri)['page_size'])
    assert_equal(['test-value'], wire_test_query(captured.uri)['search'])
    assert_equal(['true'], wire_test_query(captured.uri)['archived'])
    assert_equal(['true'], wire_test_query(captured.uri)['show_only_owned_agents'])
    assert_equal(['test-value'], wire_test_query(captured.uri)['created_by_user_id'])
    assert_equal(['test-value'], wire_test_query(captured.uri)['tags'])
    assert_equal(['asc'], wire_test_query(captured.uri)['sort_direction'])
    assert_equal(['name'], wire_test_query(captured.uri)['sort_by'])
    assert_equal(['test-value'], wire_test_query(captured.uri)['cursor'])
    refute_nil(result)
  end

  # `method.errorCase` is only ever set when the SDK actually raises a typed class for this
  # status -- fernMode raises for any declared 4xx/5xx (see `fernErrorClassNameForStatus`'s doc
  # comment in `wire-test-service-data.ts`), but legacy only raises a TYPED error when that status
  # declares a JSON body backed by a model; anything else is skipped rather than guessed.
  def test_list_raises_on_422
    captured = nil
    stub_request(:get, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 422, body: { 'detail' => [{ 'loc' => ['test-value'], 'msg' => 'test-value', 'type' => 'test-value' }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    assert_raises(::Elevenlabs::Errors::UnprocessableEntityError) { client.agents.list(page_size: 1, search: 'test-value', archived: true, show_only_owned_agents: true, created_by_user_id: 'test-value', tags: ['test-value'], sort_direction: 'asc', sort_by: 'name', cursor: 'test-value') }
    # `assert_raises` only proves the right CLASS was raised, not that the mocked endpoint was
    # ever hit -- a bug that raises before the HTTP call (e.g. argument validation) would satisfy
    # it just as well. This is the same proof every other test in this file already requires.
    refute_nil(captured)
  end

  def test_duplicate_sends_real_wire_request
    captured = nil
    # A `Regexp`, not a plain string: WebMock requires an EXACT URI match when the stub has no
    # query part, so a plain-string stub never matches a real request that has one (confirmed by
    # running this against a real GET with a query param -- it raised `NetConnectNotAllowedError`
    # instead of asserting anything). The query itself is asserted below via `wire_test_query`, not here.
    stub_request(:post, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/test-value/duplicate')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 200, body: { 'agent_id' => 'test-value' }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    result = client.agents.duplicate(agent_id: 'test-value', name: 'test-value')

    refute_nil(captured)
    assert_equal('POST', captured.method.to_s.upcase)
    assert_equal('/v1/convai/agents/test-value/duplicate', captured.uri.path)
    assert_equal({ 'name' => 'test-value' }, JSON.parse(captured.body))
    refute_nil(result)
  end

  # `method.errorCase` is only ever set when the SDK actually raises a typed class for this
  # status -- fernMode raises for any declared 4xx/5xx (see `fernErrorClassNameForStatus`'s doc
  # comment in `wire-test-service-data.ts`), but legacy only raises a TYPED error when that status
  # declares a JSON body backed by a model; anything else is skipped rather than guessed.
  def test_duplicate_raises_on_422
    captured = nil
    stub_request(:post, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/test-value/duplicate')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 422, body: { 'detail' => [{ 'loc' => ['test-value'], 'msg' => 'test-value', 'type' => 'test-value' }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    assert_raises(::Elevenlabs::Errors::UnprocessableEntityError) { client.agents.duplicate(agent_id: 'test-value', name: 'test-value') }
    # `assert_raises` only proves the right CLASS was raised, not that the mocked endpoint was
    # ever hit -- a bug that raises before the HTTP call (e.g. argument validation) would satisfy
    # it just as well. This is the same proof every other test in this file already requires.
    refute_nil(captured)
  end

  def test_run_tests_sends_real_wire_request
    captured = nil
    # A `Regexp`, not a plain string: WebMock requires an EXACT URI match when the stub has no
    # query part, so a plain-string stub never matches a real request that has one (confirmed by
    # running this against a real GET with a query param -- it raised `NetConnectNotAllowedError`
    # instead of asserting anything). The query itself is asserted below via `wire_test_query`, not here.
    stub_request(:post, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/test-value/run-tests')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 200, body: { 'id' => 'test-value', 'name' => 'test-value', 'agent_id' => 'test-value', 'branch_id' => 'test-value', 'version_id' => 'test-value', 'ran_against_draft' => true, 'created_at' => 1, 'folder_id' => 'test-value', 'repeat_count' => 1, 'cancelled' => true, 'bucketing_status' => 'pending', 'result_groups' => [{ 'test_id' => 'test-value', 'test_name' => 'test-value', 'workflow_node_id' => 'test-value', 'buckets' => [{ 'test_run_ids' => ['test-value'], 'title' => 'test-value', 'reason' => 'test-value', 'status' => 'pending' }] }], 'test_runs' => [{ 'test_run_id' => 'test-value', 'test_info' => { 'dynamic_variables' => {}, 'environment' => 'test-value', 'success_condition' => 'test-value' }, 'test_invocation_id' => 'test-value', 'agent_id' => 'test-value', 'branch_id' => 'test-value', 'version_id' => 'test-value', 'ran_against_draft' => true, 'workflow_node_id' => 'test-value', 'status' => 'pending', 'agent_responses' => [{ 'role' => 'user', 'message' => 'test-value', 'llm_override' => 'test-value', 'producing_llm' => 'test-value', 'time_in_call_secs' => 1, 'interrupted' => true, 'ignored_as_backchannel' => true, 'original_message' => 'test-value', 'source_event_id' => 1, 'used_static_kb_document_ids' => ['test-value'], 'user_identifier' => 'test-value', 'id' => 'test-value', 'created_at_unix_ms' => 1 }], 'triggered_guardrails' => [{ 'guardrail_type' => 'custom', 'guardrail_name' => 'test-value' }], 'test_id' => 'test-value', 'test_name' => 'test-value', 'condition_result' => { 'result' => 'success' }, 'last_updated_at_unix' => 1, 'metadata' => { 'workspace_id' => 'test-value', 'test_name' => 'test-value', 'ran_by_user_email' => 'test-value' }, 'root_folder_id' => 'test-value', 'root_folder_name' => 'test-value', 'environment' => 'test-value', 'credits_used' => 1, 'charging' => { 'dev_discount' => true, 'is_burst' => true, 'tier' => 'test-value', 'llm_price' => 1, 'llm_charge' => 1, 'call_charge' => 1, 'platform_charge' => 1, 'platform_price' => 1, 'free_minutes_consumed' => 1, 'free_llm_dollars_consumed' => 1, 'voice_surcharge_charge' => 1 } }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    result = client.agents.run_tests(agent_id: 'test-value', name: 'test-value', tests: [{ 'test_id' => 'test-value', 'workflow_node_id' => 'test-value', 'root_folder_id' => 'test-value', 'root_folder_name' => 'test-value' }], agent_config_override: { 'conversation_config' => {}, 'platform_settings' => { 'archived' => true, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'topic_discovery' => {}, 'sentiment_analysis' => {} }, 'workflow' => { 'prevent_subagent_loops' => true } }, branch_id: 'test-value', repeat_count: 1)

    refute_nil(captured)
    assert_equal('POST', captured.method.to_s.upcase)
    assert_equal('/v1/convai/agents/test-value/run-tests', captured.uri.path)
    assert_equal({ 'name' => 'test-value', 'tests' => [{ 'test_id' => 'test-value', 'workflow_node_id' => 'test-value', 'root_folder_id' => 'test-value', 'root_folder_name' => 'test-value' }], 'agent_config_override' => { 'conversation_config' => {}, 'platform_settings' => { 'archived' => true, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'topic_discovery' => {}, 'sentiment_analysis' => {} }, 'workflow' => { 'prevent_subagent_loops' => true } }, 'branch_id' => 'test-value', 'repeat_count' => 1 }, JSON.parse(captured.body))
    refute_nil(result)
  end

  # `method.errorCase` is only ever set when the SDK actually raises a typed class for this
  # status -- fernMode raises for any declared 4xx/5xx (see `fernErrorClassNameForStatus`'s doc
  # comment in `wire-test-service-data.ts`), but legacy only raises a TYPED error when that status
  # declares a JSON body backed by a model; anything else is skipped rather than guessed.
  def test_run_tests_raises_on_422
    captured = nil
    stub_request(:post, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/agents/test-value/run-tests')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 422, body: { 'detail' => [{ 'loc' => ['test-value'], 'msg' => 'test-value', 'type' => 'test-value' }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    assert_raises(::Elevenlabs::Errors::UnprocessableEntityError) { client.agents.run_tests(agent_id: 'test-value', name: 'test-value', tests: [{ 'test_id' => 'test-value', 'workflow_node_id' => 'test-value', 'root_folder_id' => 'test-value', 'root_folder_name' => 'test-value' }], agent_config_override: { 'conversation_config' => {}, 'platform_settings' => { 'archived' => true, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'topic_discovery' => {}, 'sentiment_analysis' => {} }, 'workflow' => { 'prevent_subagent_loops' => true } }, branch_id: 'test-value', repeat_count: 1) }
    # `assert_raises` only proves the right CLASS was raised, not that the mocked endpoint was
    # ever hit -- a bug that raises before the HTTP call (e.g. argument validation) would satisfy
    # it just as well. This is the same proof every other test in this file already requires.
    refute_nil(captured)
  end

  def test_rag_index_overview_sends_real_wire_request
    captured = nil
    # A `Regexp`, not a plain string: WebMock requires an EXACT URI match when the stub has no
    # query part, so a plain-string stub never matches a real request that has one (confirmed by
    # running this against a real GET with a query param -- it raised `NetConnectNotAllowedError`
    # instead of asserting anything). The query itself is asserted below via `wire_test_query`, not here.
    stub_request(:get, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/knowledge-base/rag-index')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 200, body: { 'total_used_bytes' => 1, 'total_max_bytes' => 1, 'models' => [{ 'model' => 'e5_mistral_7b_instruct', 'used_bytes' => 1 }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    result = client.agents.rag_index_overview

    refute_nil(captured)
    assert_equal('GET', captured.method.to_s.upcase)
    assert_equal('/v1/convai/knowledge-base/rag-index', captured.uri.path)
    refute_nil(result)
  end

  # `method.errorCase` is only ever set when the SDK actually raises a typed class for this
  # status -- fernMode raises for any declared 4xx/5xx (see `fernErrorClassNameForStatus`'s doc
  # comment in `wire-test-service-data.ts`), but legacy only raises a TYPED error when that status
  # declares a JSON body backed by a model; anything else is skipped rather than guessed.
  def test_rag_index_overview_raises_on_422
    captured = nil
    stub_request(:get, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/knowledge-base/rag-index')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 422, body: { 'detail' => [{ 'loc' => ['test-value'], 'msg' => 'test-value', 'type' => 'test-value' }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    assert_raises(::Elevenlabs::Errors::UnprocessableEntityError) { client.agents.rag_index_overview }
    # `assert_raises` only proves the right CLASS was raised, not that the mocked endpoint was
    # ever hit -- a bug that raises before the HTTP call (e.g. argument validation) would satisfy
    # it just as well. This is the same proof every other test in this file already requires.
    refute_nil(captured)
  end

  def test_get_document_rag_indexes_sends_real_wire_request
    captured = nil
    # A `Regexp`, not a plain string: WebMock requires an EXACT URI match when the stub has no
    # query part, so a plain-string stub never matches a real request that has one (confirmed by
    # running this against a real GET with a query param -- it raised `NetConnectNotAllowedError`
    # instead of asserting anything). The query itself is asserted below via `wire_test_query`, not here.
    stub_request(:get, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/knowledge-base/test-value/rag-index')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 200, body: { 'indexes' => [{ 'id' => 'test-value', 'model' => 'e5_mistral_7b_instruct', 'status' => 'new', 'progress_percentage' => 1, 'document_model_index_usage' => { 'used_bytes' => 1 } }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    result = client.agents.get_document_rag_indexes(documentation_id: 'test-value')

    refute_nil(captured)
    assert_equal('GET', captured.method.to_s.upcase)
    assert_equal('/v1/convai/knowledge-base/test-value/rag-index', captured.uri.path)
    refute_nil(result)
  end

  # `method.errorCase` is only ever set when the SDK actually raises a typed class for this
  # status -- fernMode raises for any declared 4xx/5xx (see `fernErrorClassNameForStatus`'s doc
  # comment in `wire-test-service-data.ts`), but legacy only raises a TYPED error when that status
  # declares a JSON body backed by a model; anything else is skipped rather than guessed.
  def test_get_document_rag_indexes_raises_on_422
    captured = nil
    stub_request(:get, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/knowledge-base/test-value/rag-index')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 422, body: { 'detail' => [{ 'loc' => ['test-value'], 'msg' => 'test-value', 'type' => 'test-value' }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    assert_raises(::Elevenlabs::Errors::UnprocessableEntityError) { client.agents.get_document_rag_indexes(documentation_id: 'test-value') }
    # `assert_raises` only proves the right CLASS was raised, not that the mocked endpoint was
    # ever hit -- a bug that raises before the HTTP call (e.g. argument validation) would satisfy
    # it just as well. This is the same proof every other test in this file already requires.
    refute_nil(captured)
  end

  def test_delete_document_rag_index_sends_real_wire_request
    captured = nil
    # A `Regexp`, not a plain string: WebMock requires an EXACT URI match when the stub has no
    # query part, so a plain-string stub never matches a real request that has one (confirmed by
    # running this against a real GET with a query param -- it raised `NetConnectNotAllowedError`
    # instead of asserting anything). The query itself is asserted below via `wire_test_query`, not here.
    stub_request(:delete, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/knowledge-base/test-value/rag-index/test-value')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 200, body: { 'id' => 'test-value', 'model' => 'e5_mistral_7b_instruct', 'status' => 'new', 'progress_percentage' => 1, 'document_model_index_usage' => { 'used_bytes' => 1 } }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    result = client.agents.delete_document_rag_index(documentation_id: 'test-value', rag_index_id: 'test-value')

    refute_nil(captured)
    assert_equal('DELETE', captured.method.to_s.upcase)
    assert_equal('/v1/convai/knowledge-base/test-value/rag-index/test-value', captured.uri.path)
    refute_nil(result)
  end

  # `method.errorCase` is only ever set when the SDK actually raises a typed class for this
  # status -- fernMode raises for any declared 4xx/5xx (see `fernErrorClassNameForStatus`'s doc
  # comment in `wire-test-service-data.ts`), but legacy only raises a TYPED error when that status
  # declares a JSON body backed by a model; anything else is skipped rather than guessed.
  def test_delete_document_rag_index_raises_on_422
    captured = nil
    stub_request(:delete, %r{\A#{Regexp.escape(BASE_URL)}#{Regexp.escape('/v1/convai/knowledge-base/test-value/rag-index/test-value')}(\?|\z)}).to_return do |request|
      captured = request
      { status: 422, body: { 'detail' => [{ 'loc' => ['test-value'], 'msg' => 'test-value', 'type' => 'test-value' }] }.to_json, headers: { 'Content-Type' => 'application/json' } }
    end

    client = ::Elevenlabs::Client.new(base_url: BASE_URL)
    assert_raises(::Elevenlabs::Errors::UnprocessableEntityError) { client.agents.delete_document_rag_index(documentation_id: 'test-value', rag_index_id: 'test-value') }
    # `assert_raises` only proves the right CLASS was raised, not that the mocked endpoint was
    # ever hit -- a bug that raises before the HTTP call (e.g. argument validation) would satisfy
    # it just as well. This is the same proof every other test in this file already requires.
    refute_nil(captured)
  end
end
