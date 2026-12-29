# frozen_string_literal: true

# Workload identity federation (WIF): authenticate with a short-lived token exchanged for a workload's own
# identity token (AWS, GCP, Azure, GitHub Actions, a file, an env var or a callback) instead of an API key.
#
# Not loaded by +require 'elevenlabs'+; require it explicitly:
#
#   require 'elevenlabs'
#   require 'elevenlabs/workload_identity'
#
#   client = Elevenlabs::Client.new(workload_identity: Elevenlabs::WorkloadIdentity::Credentials.from_file('wif.json'))
#
# Once required, Elevenlabs::Client.new also uses the file ELEVENLABS_WIF_CONFIG names when no API key is
# passed and ELEVENLABS_API_KEY is unset.
#
# Hand-written (see .fernignore). It prepends modules to the generated client, HTTP transport and WebSocket
# connection, so no generated file changes.

require_relative 'workload_identity/error'
require_relative 'workload_identity/support'
require_relative 'workload_identity/sources'
require_relative 'workload_identity/credentials'
require_relative 'workload_identity/exchange'
require_relative 'workload_identity/auth'
require_relative 'workload_identity/hooks'

module Elevenlabs
  module WorkloadIdentity
    ::Elevenlabs::Client.prepend(ClientHook)
    ::Elevenlabs::Internal::Http::RawClient.prepend(RawClientHook)
    ::Elevenlabs::Internal::WebSocket::Connection.prepend(ConnectionHook)
  end
end
