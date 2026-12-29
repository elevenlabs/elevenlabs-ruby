# frozen_string_literal: true

require 'openssl'
require 'time'

module Elevenlabs
  module WorkloadIdentity
    # Built-in token sources; any object with `#call` returning a JWT also works as a source.
    module TokenSources
      module_function

      def file(path, format: 'text', json_field: nil) = FileSource.new(path, format, json_field)
      def env(name) = EnvSource.new(name)
      def github_actions(audience: nil) = GitHubActionsSource.new(audience)
      def gcp(audience: nil) = GcpSource.new(audience)
      def azure(audience: nil, client_id: nil) = AzureSource.new(audience, client_id)
      def aws(audience: nil) = AwsSource.new(audience)
    end

    # @api private
    class BuiltInSource
      def with_default_audience(_pool) = self
    end

    # @api private
    class FileSource < BuiltInSource
      attr_reader :path, :format, :json_field

      def initialize(path, format, json_field)
        super()
        raise Error.config_invalid('token_source.path is required') if path.to_s.empty?
        raise Error.config_invalid('token_source.format must be text or json') unless %w[text json].include?(format)
        raise Error.config_invalid('token_source.json_field is required') if format == 'json' && json_field.to_s.empty?

        @path = path.to_s
        @format = format
        @json_field = json_field
      end

      def describe = "file source #{@path}"

      def fetch
        raise Error.source_unavailable("#{describe}: no such file or directory") unless File.exist?(@path)
        raise Error.source_unavailable("#{describe} is not a regular file") unless File.file?(@path)

        data = Files.read_at_most(@path, SourceHttp::MAX_SOURCE_TOKEN_BYTES + 1)
        raise Error.source_unavailable("#{describe}: #{Files.reason(@path)}") if data.nil?
        raise Error.source_unavailable("#{describe} is over 16 KB") if data.bytesize > SourceHttp::MAX_SOURCE_TOKEN_BYTES
        return data if @format == 'text'

        value = SourceHttp.json_string(data, @json_field)
        raise Error.source_unavailable("#{describe} has no string field #{@json_field}") if value.nil?

        value
      end
    end

    # @api private
    class EnvSource < BuiltInSource
      def initialize(name)
        super()
        raise Error.config_invalid('token_source.name is required') if name.to_s.empty?

        @name = name
      end

      def describe = "env source #{@name}"

      def fetch
        Env.get(@name) || raise(Error.source_misconfigured("#{@name} is unset or empty"))
      end
    end

    # @api private
    class AudienceSource < BuiltInSource
      attr_reader :audience

      def initialize(audience)
        super()
        @audience = audience
      end

      def with_default_audience(pool)
        return self unless @audience.to_s.empty?

        copy = dup
        copy.instance_variable_set(:@audience, pool)
        copy
      end
    end

    # @api private
    class GitHubActionsSource < AudienceSource
      URL_ENV = 'ACTIONS_ID_TOKEN_REQUEST_URL'
      TOKEN_ENV = 'ACTIONS_ID_TOKEN_REQUEST_TOKEN'

      def describe = 'github_actions source'

      def fetch
        url = Env.get(URL_ENV)
        token = Env.get(TOKEN_ENV)
        if url.nil? || token.nil?
          missing = [(URL_ENV if url.nil?), (TOKEN_ENV if token.nil?)].compact.join(' and ')
          raise Error.source_misconfigured("#{missing} not set")
        end
        raise Error.source_misconfigured("#{URL_ENV} must be https (plain http only on loopback)") unless Urls.https_or_loopback?(url)

        body = SourceHttp.send(:GET, Urls.with_query(url, 'audience' => @audience.to_s), { 'Authorization' => "Bearer #{token}" }, nil,
                               metadata: false, where: describe, what: describe)
        SourceHttp.json_string(body, 'value') || raise(Error.source_unavailable("#{describe} response has no value"))
      end
    end

    # @api private
    class GcpSource < AudienceSource
      HOST_ENV = 'GCE_METADATA_HOST'
      HOST_AND_PORT = /\A(?:[A-Za-z0-9.-]+|\[[0-9A-Fa-f:.]+\])(?::[0-9]{1,5})?\z/

      def describe = 'gcp source'

      def fetch
        host = Env.get(HOST_ENV) || 'metadata.google.internal'
        raise Error.source_misconfigured("#{HOST_ENV} is not a host") unless host.match?(HOST_AND_PORT)

        url = Urls.with_query("http://#{host}/computeMetadata/v1/instance/service-accounts/default/identity",
                              'audience' => @audience.to_s, 'format' => 'full')
        SourceHttp.send(:GET, url, { 'Metadata-Flavor' => 'Google' }, nil, metadata: true, where: describe, what: describe)
      end
    end

    # @api private
    class AzureSource < AudienceSource
      IMDS_ENV = 'AZURE_POD_IDENTITY_AUTHORITY_HOST'
      APP_IDENTITY_ENV = 'IDENTITY_ENDPOINT'

      def initialize(audience, client_id)
        super(audience)
        @client_id = client_id
      end

      def describe = 'azure source'

      def fetch
        override = Env.get(IMDS_ENV)
        if override.nil? && Env.get(APP_IDENTITY_ENV)
          raise Error.source_misconfigured("#{APP_IDENTITY_ENV} is set: App Service, Functions and Container Apps " \
                                           'are not supported by the azure source; use a callback source')
        end
        base = (override || 'http://169.254.169.254').sub(%r{/+\z}, '')
        uri = begin
          URI.parse(base)
        rescue URI::Error
          nil
        end
        raise Error.source_misconfigured("#{IMDS_ENV} is not a URL") unless uri && %w[http https].include?(uri.scheme.to_s.downcase) && !uri.host.to_s.empty?

        origin = "#{uri.scheme}://#{uri.host}#{":#{uri.port}" unless uri.port == uri.default_port}"
        params = { 'api-version' => '2018-02-01', 'resource' => @audience.to_s }
        params['client_id'] = @client_id unless @client_id.to_s.empty?
        url = Urls.with_query("#{origin}#{uri.path}/metadata/identity/oauth2/token", params)
        body = SourceHttp.send(:GET, url, { 'Metadata' => 'true' }, nil, metadata: true, where: describe, what: describe)
        SourceHttp.json_string(body, 'access_token') || raise(Error.source_unavailable("#{describe} response has no access_token"))
      end
    end

    # @api private
    class AwsSource < AudienceSource
      FORM_TYPE = 'application/x-www-form-urlencoded; charset=utf-8'
      CONTAINER_HOSTS = %w[169.254.170.2 169.254.170.23 [fd00:ec2::23]].freeze
      ECS_RELATIVE_HOST = '169.254.170.2'
      TOKEN_FILE_ENV = 'AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE'

      def describe = 'aws source'

      def fetch
        self.class.reject_irsa
        @imds_token = nil
        imds = "#{(Env.get('AWS_EC2_METADATA_SERVICE_ENDPOINT') || 'http://169.254.169.254/').sub(%r{/+\z}, '')}/latest/"
        region = Env.get('AWS_REGION') || Env.get('AWS_DEFAULT_REGION') || imds_get(imds, 'meta-data/placement/region')
        credentials = resolve_credentials(imds)
        endpoint = Env.get('AWS_ENDPOINT_URL_STS') || "https://sts.#{region}.amazonaws.com"
        raise Error.source_misconfigured('AWS_ENDPOINT_URL_STS must be https (plain http only on loopback)') unless Urls.https_or_loopback?(endpoint)
        raise Error.source_misconfigured('AWS_ENDPOINT_URL_STS must not have a query') if endpoint.include?('?')

        body = URI.encode_www_form(
          'Action' => 'GetWebIdentityToken', 'Version' => '2011-06-15', 'Audience.member.1' => @audience.to_s,
          'SigningAlgorithm' => 'RS256', 'DurationSeconds' => '300'
        ).gsub('+', '%20')
        headers = self.class.sign(endpoint, body, credentials, region, Time.now.to_i)
        self.class.web_identity_token(SourceHttp.send(:POST, endpoint, headers, body, metadata: false, where: describe, what: 'STS'))
      end

      def self.web_identity_token(answer)
        text = answer.to_s
        raise Error.source_unavailable('STS response is not XML') if text.match?(/<!DOCTYPE|<!ENTITY/i) || !text.lstrip.start_with?('<')

        match = text.match(%r{<(?:[\w.-]+:)?WebIdentityToken(?:\s[^>]*)?>\s*([^<]*?)\s*</(?:[\w.-]+:)?WebIdentityToken>})
        raise Error.source_unavailable('STS response has no WebIdentityToken') if match.nil? || match[1].empty?

        match[1]
      end

      def self.reject_irsa
        other = (Env.get('AWS_ACCESS_KEY_ID') && Env.get('AWS_SECRET_ACCESS_KEY')) ||
                Env.get('AWS_CONTAINER_CREDENTIALS_FULL_URI') || Env.get('AWS_CONTAINER_CREDENTIALS_RELATIVE_URI')
        return unless Env.get('AWS_WEB_IDENTITY_TOKEN_FILE') && !other

        raise Error.source_misconfigured('AWS_WEB_IDENTITY_TOKEN_FILE is set: IRSA is not supported by the aws source; ' \
                                         'use a file source on that token file')
      end

      def self.require_container_uri(uri)
        origin = Urls.origin(uri)
        ok = origin && !uri.downcase.start_with?('ws') &&
             (origin[0] == 'https' || Urls.loopback?(origin[1]) || CONTAINER_HOSTS.include?(origin[1]))
        raise Error.source_misconfigured('AWS_CONTAINER_CREDENTIALS_FULL_URI must be https, loopback, or an ECS or EKS container address') unless ok

        uri
      end

      def self.container_relative_url(relative)
        url = "http://#{ECS_RELATIVE_HOST}#{relative}"
        parsed = begin
          relative.start_with?('/') ? URI.parse(url) : nil
        rescue URI::Error
          nil
        end
        raise Error.source_misconfigured('AWS_CONTAINER_CREDENTIALS_RELATIVE_URI must be a path starting with /') unless parsed && parsed.host == ECS_RELATIVE_HOST && parsed.port == 80 && !url.match?(%r{\Ahttp://[^/]*:}) && parsed.userinfo.nil?

        url
      end

      def self.container_authorization
        file = Env.get(TOKEN_FILE_ENV)
        return Env.get('AWS_CONTAINER_AUTHORIZATION_TOKEN') if file.nil?

        data = Files.read_at_most(file, SourceHttp::MAX_SOURCE_TOKEN_BYTES + 1)
        raise Error.source_unavailable("#{TOKEN_FILE_ENV} #{file}: #{Files.reason(file)}") if data.nil?
        raise Error.source_unavailable("#{TOKEN_FILE_ENV} is over 16 KB") if data.bytesize > SourceHttp::MAX_SOURCE_TOKEN_BYTES

        token = data.strip
        raise Error.source_unavailable("#{TOKEN_FILE_ENV} is empty") if token.empty?

        token
      end

      def self.sign(endpoint, body, credentials, region, at)
        key_id, secret, session_token = credentials
        amz_date = Time.at(at).utc.strftime('%Y%m%dT%H%M%SZ')
        date = amz_date[0, 8]
        headers = { 'content-type' => FORM_TYPE, 'host' => host_header(endpoint), 'x-amz-date' => amz_date }
        headers['x-amz-security-token'] = session_token if session_token
        headers = headers.sort.to_h
        canonical_headers = headers.map { |name, value| "#{name}:#{value.strip.gsub(/\s+/, ' ')}\n" }.join
        signed = headers.keys.join(';')
        path = URI.parse(endpoint).path.to_s
        canonical = ['POST', path.empty? ? '/' : path, '', canonical_headers, signed, OpenSSL::Digest::SHA256.hexdigest(body)].join("\n")
        scope = "#{date}/#{region}/sts/aws4_request"
        to_sign = ['AWS4-HMAC-SHA256', amz_date, scope, OpenSSL::Digest::SHA256.hexdigest(canonical)].join("\n")
        key = [date, region, 'sts', 'aws4_request'].reduce("AWS4#{secret}") { |k, part| OpenSSL::HMAC.digest('SHA256', k, part) }
        out = {
          'Content-Type' => FORM_TYPE, 'Host' => headers['host'], 'X-Amz-Date' => amz_date,
          'Authorization' => "AWS4-HMAC-SHA256 Credential=#{key_id}/#{scope}, SignedHeaders=#{signed}, " \
                             "Signature=#{OpenSSL::HMAC.hexdigest('SHA256', key, to_sign)}"
        }
        out['X-Amz-Security-Token'] = session_token if session_token
        out
      end

      def self.host_header(url)
        uri = URI.parse(url)
        host = uri.host.to_s.downcase
        host = "[#{host}]" if host.include?(':') && !host.start_with?('[')
        default = uri.scheme.to_s.downcase == 'https' ? 443 : 80
        uri.port && uri.port != default ? "#{host}:#{uri.port}" : host
      end

      private

      def imds_get(base, path)
        check = ->(url) do
          raise Error.source_misconfigured('AWS_EC2_METADATA_SERVICE_ENDPOINT is not a URL') if Urls.origin(url).nil?

          url
        end
        @imds_token ||= SourceHttp.send(:PUT, check.call("#{base}api/token"), { 'X-aws-ec2-metadata-token-ttl-seconds' => '300' }, nil,
                                        metadata: true, where: describe, what: 'IMDS session token request')
        SourceHttp.send(:GET, check.call(base + path), { 'X-aws-ec2-metadata-token' => @imds_token }, nil,
                        metadata: true, where: describe, what: "IMDS #{path}").strip
      end

      def resolve_credentials(imds)
        key_id = Env.get('AWS_ACCESS_KEY_ID')
        secret = Env.get('AWS_SECRET_ACCESS_KEY')
        return [key_id, secret, Env.get('AWS_SESSION_TOKEN')] if key_id && secret

        full = Env.get('AWS_CONTAINER_CREDENTIALS_FULL_URI')
        relative = Env.get('AWS_CONTAINER_CREDENTIALS_RELATIVE_URI')
        if full || relative
          target = relative ? self.class.container_relative_url(relative) : self.class.require_container_uri(full)
          authorization = self.class.container_authorization
          headers = authorization ? { 'Authorization' => authorization } : {}
          body = SourceHttp.send(:GET, target, headers, nil, metadata: true, where: describe, what: 'ECS credentials endpoint')
          return parse_credentials(body, 'ECS credentials')
        end
        role = imds_get(imds, 'meta-data/iam/security-credentials/').split("\n", 2).first.to_s.strip
        raise Error.source_unavailable('IMDS lists no instance role') if role.empty?

        parse_credentials(imds_get(imds, "meta-data/iam/security-credentials/#{role}"), 'IMDS credentials')
      end

      def parse_credentials(body, where)
        node = SourceHttp.decode(body)
        text = ->(field) { node.is_a?(Hash) && node[field].is_a?(String) && !node[field].empty? ? node[field] : nil }
        key_id = text.call('AccessKeyId')
        secret = text.call('SecretAccessKey')
        raise Error.source_unavailable("#{where} response is malformed") if key_id.nil? || secret.nil?

        [key_id, secret, text.call('Token')]
      end
    end
  end
end
