# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Productions
    module Orders
      module Items
        class Client
          def initialize(client:)
            @client = client
          end

          # Adds or updates an order item on an open order. Returns the item ID and the quoted price.
          #
          # @param order_id [String] The ID of the order.
          # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Productions::Orders::Items::Types::BodyUpsertOrderItemV1ProductionsOrdersOrderIDItemsPost}.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::UpsertOrderItemResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def upsert(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :order_id' if params[:order_id].to_s.empty?
            request_body = ::Elevenlabs::Productions::Orders::Items::Types::BodyUpsertOrderItemV1ProductionsOrdersOrderIDItemsPost.new(params.except(:order_id))
            request_body.validate! if request_body.respond_to?(:validate!)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'POST',
              path: "v1/productions/orders/#{URI.encode_uri_component(params[:order_id].to_s)}/items",
              body: request_body.to_h.except('order_id'),
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::UpsertOrderItemResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Removes an order item from an open order.
          #
          # @param order_id [String] The ID of the order.
          # @param item_id [String] The ID of the order item.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::RemoveOrderItemResponse]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def remove(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :order_id' if params[:order_id].to_s.empty?
            raise ArgumentError, 'missing keyword: :item_id' if params[:item_id].to_s.empty?
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'DELETE',
              path: "v1/productions/orders/#{URI.encode_uri_component(params[:order_id].to_s)}/items/#{URI.encode_uri_component(params[:item_id].to_s)}",
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::RemoveOrderItemResponse.load(body) }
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
