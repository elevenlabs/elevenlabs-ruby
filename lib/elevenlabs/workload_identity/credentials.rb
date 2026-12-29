# frozen_string_literal: true

require 'json'

module Elevenlabs
  module WorkloadIdentity
    # Workload identity federation credentials: a pool, an API key resource and a token source.
    class Credentials
      CONFIG_ENV = 'ELEVENLABS_WIF_CONFIG'
      CONFIG_TYPE = 'elevenlabs_workload_identity_federation'
      POOL_PREFIX = 'urn:elevenlabs-xi:workload_identity_federation:'
      RESOURCE_PREFIX = 'urn:elevenlabs-xi:api_key:'
      TOP_LEVEL_FIELDS = %w[type version pool resource scope token_source].freeze
      SOURCE_FIELDS = {
        'aws' => %w[type audience],
        'azure' => %w[type audience client_id],
        'env' => %w[type name],
        'file' => %w[type path format json_field],
        'gcp' => %w[type audience],
        'github_actions' => %w[type audience],
      }.freeze

      attr_reader :pool, :resource, :scope, :token_source, :origin

      # `token_source` is a TokenSources source or any object with `#call` returning the source JWT.
      def initialize(pool:, resource:, token_source:, scope: nil, origin: 'argument')
        raise Error.config_invalid("pool must start with #{POOL_PREFIX}") unless prefixed?(pool, POOL_PREFIX)
        raise Error.config_invalid("resource must start with #{RESOURCE_PREFIX}") unless prefixed?(resource, RESOURCE_PREFIX)
        raise Error.config_invalid('token_source must be a built-in source or respond to call') unless token_source.is_a?(BuiltInSource) || token_source.respond_to?(:call)

        @pool = pool
        @resource = resource
        @scope = scope.nil? || scope.empty? ? nil : scope
        @token_source = token_source.is_a?(BuiltInSource) ? token_source.with_default_audience(pool) : token_source
        @origin = origin
        @callback_runner = CallbackRunner.new(token_source) unless token_source.is_a?(BuiltInSource)
      end

      # @api private
      attr_reader :callback_runner

      def to_s = "WorkloadIdentityCredentials{pool=#{@pool} resource=#{@resource}}"
      alias inspect to_s

      class << self
        def from_file(path)
          data = begin
            File.file?(path) ? File.read(path) : nil
          rescue SystemCallError, IOError
            nil
          end
          raise Error.config_invalid("cannot read #{path}: #{Files.reason(path)}") if data.nil?

          parse(data, File.dirname(File.expand_path(path)), "WIF config #{path}", "#{path} is not valid JSON")
        end

        # Parses a config given as a JSON string; relative file paths resolve against `base_dir`.
        def from_config(config, base_dir: nil)
          parse(config, base_dir, 'WIF config object', 'the config is not valid JSON')
        end

        # Credentials from the file ELEVENLABS_WIF_CONFIG names, or nil when it is unset.
        def from_env
          path = Env.get(CONFIG_ENV)
          path.nil? ? nil : from_file(path)
        end

        private

        def parse(data, base_dir, origin, not_json)
          config = begin
            JSON.parse(data.to_s)
          rescue JSON::ParserError, EncodingError
            raise Error.config_invalid(not_json)
          end
          raise Error.config_invalid('the config must be a JSON object') unless config.is_a?(Hash)

          reject_unknown(config, TOP_LEVEL_FIELDS, 'config')
          raise Error.config_invalid("type must be #{CONFIG_TYPE}") unless config['type'] == CONFIG_TYPE

          version = config['version']
          raise Error.config_invalid('version must be 1') unless version.is_a?(Numeric) && version == 1

          pool = string_field(config, 'pool', '', required: true)
          resource = string_field(config, 'resource', '', required: true)
          scope = string_field(config, 'scope', '', required: false)
          source = config['token_source']
          raise Error.config_invalid('token_source is required') unless source.is_a?(Hash)

          new(pool: pool, resource: resource, token_source: source_from(source, pool, base_dir), scope: scope, origin: origin)
        end

        def source_from(source, pool, base_dir)
          kind = source['type'].is_a?(String) ? source['type'] : ''
          raise Error.config_invalid("token_source.type must be one of #{SOURCE_FIELDS.keys.join(', ')}") unless SOURCE_FIELDS.key?(kind)

          reject_unknown(source, SOURCE_FIELDS[kind], 'token_source')
          p = 'token_source.'
          audience = string_field(source, 'audience', p, required: false) || pool
          case kind
          when 'file'
            path = string_field(source, 'path', p, required: true)
            path = File.join(base_dir, path) if base_dir && !absolute?(path)
            format = string_field(source, 'format', p, required: false) || 'text'
            raise Error.config_invalid('token_source.format must be text or json') unless %w[text json].include?(format)

            FileSource.new(path, format, string_field(source, 'json_field', p, required: format == 'json'))
          when 'env' then EnvSource.new(string_field(source, 'name', p, required: true))
          when 'github_actions' then GitHubActionsSource.new(audience)
          when 'gcp' then GcpSource.new(audience)
          when 'azure' then AzureSource.new(audience, string_field(source, 'client_id', p, required: false))
          else AwsSource.new(audience)
          end
        end

        def absolute?(path)
          path.start_with?('/', '\\') || path.match?(%r{\A[A-Za-z]:[\\/]})
        end

        def reject_unknown(object, allowed, where)
          unknown = object.keys.map(&:to_s) - allowed
          raise Error.config_invalid("unknown field #{where}.#{unknown.min}") unless unknown.empty?
        end

        def string_field(object, key, prefix, required:)
          value = object[key]
          if value.nil?
            raise Error.config_invalid("#{prefix}#{key} is required") if required

            return nil
          end
          raise Error.config_invalid("#{prefix}#{key} must be a non-empty string") unless value.is_a?(String) && !value.empty?

          value
        end
      end

      private

      def prefixed?(value, prefix)
        value.is_a?(String) && value.start_with?(prefix) && value != prefix
      end
    end
  end
end
