# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Reception
    module Workspaces
      module Team
        class Client
          def initialize(client:)
            @client = client
          end

          # The workspace's members, pending invites and team cap.
          #
          # @param workspace_id [String] ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def get(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :workspace_id' if params[:workspace_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/reception/reseller/workspaces/#{URI.encode_uri_component(params[:workspace_id].to_s)}/team",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Email an invite to join the workspace, within the plan's team limit. Returns the updated team.
          #
          # @param workspace_id [String] ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Types::CreateTeamInviteRequest}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def invite(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :workspace_id' if params[:workspace_id].to_s.empty?
            request_body = ::Elevenlabs::Types::CreateTeamInviteRequest.new(params.except(:workspace_id))
            request_body.validate! if request_body.respond_to?(:validate!)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'POST',
              path: "v1/reception/reseller/workspaces/#{URI.encode_uri_component(params[:workspace_id].to_s)}/team/invites",
              body: request_body.to_h,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Email a pending invite again. Returns the updated team.
          #
          # @param workspace_id [String] ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Reception::Workspaces::Team::Types::BodySmbResellerResendWorkspaceInvite}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def resend_invite(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :workspace_id' if params[:workspace_id].to_s.empty?
            request_body = ::Elevenlabs::Reception::Workspaces::Team::Types::BodySmbResellerResendWorkspaceInvite.new(params.except(:workspace_id))
            request_body.validate! if request_body.respond_to?(:validate!)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'POST',
              path: "v1/reception/reseller/workspaces/#{URI.encode_uri_component(params[:workspace_id].to_s)}/team/invites/resend",
              body: request_body.to_h.except('workspace_id'),
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Cancel a pending invite, freeing its seat. Returns the updated team.
          #
          # @param workspace_id [String] ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Reception::Workspaces::Team::Types::BodySmbResellerRevokeWorkspaceInvite}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def revoke_invite(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :workspace_id' if params[:workspace_id].to_s.empty?
            request_body = ::Elevenlabs::Reception::Workspaces::Team::Types::BodySmbResellerRevokeWorkspaceInvite.new(params.except(:workspace_id))
            request_body.validate! if request_body.respond_to?(:validate!)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'POST',
              path: "v1/reception/reseller/workspaces/#{URI.encode_uri_component(params[:workspace_id].to_s)}/team/invites/revoke",
              body: request_body.to_h.except('workspace_id'),
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Remove a member from the workspace. Their seat goes to a suspended member, if any. Returns the updated team.
          #
          # @param workspace_id [String] ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
          # @param user_id [String] User ID of the member to remove
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def remove_member(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :workspace_id' if params[:workspace_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :user_id' if params[:user_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'DELETE',
              path: "v1/reception/reseller/workspaces/#{URI.encode_uri_component(params[:workspace_id].to_s)}/team/members/#{URI.encode_uri_component(params[:user_id].to_s)}",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse.load(body) }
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
end
