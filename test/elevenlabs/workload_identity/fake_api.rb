# frozen_string_literal: true

require_relative 'loopback_server'

module Elevenlabs
  module WorkloadIdentity
    # A loopback API with a token exchange that issues tok-1, tok-2, ... and scripted API answers.
    class FakeApi
      POOL = 'urn:elevenlabs-xi:workload_identity_federation:pool-1'
      RESOURCE = 'urn:elevenlabs-xi:api_key:key-1'
      USER = { 'user_id' => 'service_account_1' }.freeze
      INVALID = { 'detail' => { 'status' => 'invalid_wif_token' } }.freeze

      attr_reader :server, :exchanges
      attr_accessor :api_answers, :exchange_answer, :ws_frames

      def self.jwt(claims = { 'iss' => 'https://issuer.test', 'aud' => POOL, 'sub' => 'workload-1' })
        encode = ->(value) { [JSON.generate(value)].pack('m0').tr('+/', '-_').delete('=') }
        "#{encode.call({ 'alg' => 'RS256' })}.#{encode.call(claims)}.c2ln"
      end

      def initialize
        @exchanges = 0
        @api_answers = []
        @ws_frames = []
        @lock = Mutex.new
        @server = LoopbackServer.new { |request| answer(request) }
      end

      def url = @server.url
      def stop = @server.stop

      def exchange_requests = @server.requests_to('/v1/oidc/token')

      def api_requests = @server.requests.reject { |r| r.path.start_with?('/v1/oidc/token') }

      def credentials(source: -> { FakeApi.jwt }, scope: nil)
        Credentials.new(pool: POOL, resource: RESOURCE, token_source: source, scope: scope)
      end

      private

      def answer(request)
        if request.path.start_with?('/v1/oidc/token')
          n = @lock.synchronize { @exchanges += 1 }
          return exchange_answer.call(n, request) if exchange_answer

          return [200, { 'Content-Type' => 'application/json' },
                  { 'access_token' => "tok-#{n}", 'issued_token_type' => 'urn:ietf:params:oauth:token-type:access_token',
                    'token_type' => 'Bearer', 'expires_in' => 3600, 'scope' => 'user_read' }]
        end
        return [:websocket, ws_frames] if request.header('upgrade').to_s.casecmp?('websocket')

        scripted = @lock.synchronize { @api_answers.shift }
        scripted || [200, { 'Content-Type' => 'application/json' }, USER]
      end
    end
  end
end
