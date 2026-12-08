# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module OutboundCampaigns
      module Leads
        class Client
          def initialize(client:)
            @client = client
          end

          # List the leads of an outbound campaign, one per recipient.
          #
          # @param campaign_id [String]
          # @param page_size [Integer, nil] How many items to return at most.
          # @param search [String, nil] Only leads whose ID, user ID or phone number contains this text.
          # @param status [String, nil] `in_progress` for leads still being called, `finished` for leads that won't be called again.
          # @param disposition [Array<String>, nil] Only leads that finished in one of these ways.
          # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::CampaignLeadsResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def list(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :campaign_id' if params[:campaign_id].to_s.empty?
            query_params = {}
            query_params['page_size'] = params[:page_size] if params.key?(:page_size)
            query_params['search'] = params[:search] if params.key?(:search)
            query_params['status'] = params[:status] if params.key?(:status)
            query_params['disposition'] = params[:disposition] if params.key?(:disposition)
            query_params['cursor'] = params[:cursor] if params.key?(:cursor)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/convai/outbound-campaigns/campaigns/#{URI.encode_uri_component(params[:campaign_id].to_s)}/leads",
              query: query_params,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::CampaignLeadsResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Add recipients to an outbound campaign that isn't a draft, stopping, stopped or failed. Recipients whose `id` the campaign already has are skipped, and a `completed` campaign becomes `active` again.
          #
          # @param campaign_id [String]
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::OutboundCampaigns::Leads::Types::AddLeadsRequest}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::AddLeadsResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def create(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :campaign_id' if params[:campaign_id].to_s.empty?
            request_body = ::Elevenlabs::Agents::OutboundCampaigns::Leads::Types::AddLeadsRequest.new(params.except(:campaign_id))
            request_body.validate! if request_body.respond_to?(:validate!)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'POST',
              path: "v1/convai/outbound-campaigns/campaigns/#{URI.encode_uri_component(params[:campaign_id].to_s)}/leads",
              body: request_body.to_h.except('campaign_id'),
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AddLeadsResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Get one lead of an outbound campaign.
          #
          # @param campaign_id [String]
          # @param lead_id [String]
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::LeadDetailResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def get(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :campaign_id' if params[:campaign_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :lead_id' if params[:lead_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/convai/outbound-campaigns/campaigns/#{URI.encode_uri_component(params[:campaign_id].to_s)}/leads/#{URI.encode_uri_component(params[:lead_id].to_s)}",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::LeadDetailResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Remove a lead from an outbound campaign so it is never called again. Returns `202` when a call already placed may still go through.
          #
          # @param campaign_id [String]
          # @param lead_id [String]
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::SuppressLeadResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def delete(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :campaign_id' if params[:campaign_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :lead_id' if params[:lead_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'DELETE',
              path: "v1/convai/outbound-campaigns/campaigns/#{URI.encode_uri_component(params[:campaign_id].to_s)}/leads/#{URI.encode_uri_component(params[:lead_id].to_s)}",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::SuppressLeadResponse.load(body) }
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
