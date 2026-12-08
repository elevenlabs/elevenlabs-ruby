# frozen_string_literal: true

module Elevenlabs
  module Types
    class WidgetStyles < ::Elevenlabs::Internal::Types::Model
      # The base background color.
      field :base, -> { String }, optional: true, nullable: true
      # The color of the base background when hovered.
      field :base_hover, -> { String }, optional: true, nullable: true
      # The color of the base background when active (clicked).
      field :base_active, -> { String }, optional: true, nullable: true
      # The color of the border against the base background.
      field :base_border, -> { String }, optional: true, nullable: true
      # The color of subtle text against the base background.
      field :base_subtle, -> { String }, optional: true, nullable: true
      # The color of primary text against the base background.
      field :base_primary, -> { String }, optional: true, nullable: true
      # The color of error text against the base background.
      field :base_error, -> { String }, optional: true, nullable: true
      # The accent background color.
      field :accent, -> { String }, optional: true, nullable: true
      # The color of the accent background when hovered.
      field :accent_hover, -> { String }, optional: true, nullable: true
      # The color of the accent background when active (clicked).
      field :accent_active, -> { String }, optional: true, nullable: true
      # The color of the border against the accent background.
      field :accent_border, -> { String }, optional: true, nullable: true
      # The color of subtle text against the accent background.
      field :accent_subtle, -> { String }, optional: true, nullable: true
      # The color of primary text against the accent background.
      field :accent_primary, -> { String }, optional: true, nullable: true
      # The launcher background color. Defaults to base.
      field :launcher_base, -> { String }, optional: true, nullable: true
      # The color of the launcher background when hovered. Defaults to base_hover.
      field :launcher_base_hover, -> { String }, optional: true, nullable: true
      # The color of the launcher background when active (clicked). Defaults to base_active.
      field :launcher_base_active, -> { String }, optional: true, nullable: true
      # The color of the border against the launcher background. Defaults to base_border.
      field :launcher_base_border, -> { String }, optional: true, nullable: true
      # The color of subtle text against the launcher background. Defaults to base_subtle.
      field :launcher_base_subtle, -> { String }, optional: true, nullable: true
      # The color of primary text against the launcher background. Defaults to base_primary.
      field :launcher_base_primary, -> { String }, optional: true, nullable: true
      # The launcher accent background color. Defaults to accent.
      field :launcher_accent, -> { String }, optional: true, nullable: true
      # The color of the launcher accent background when hovered. Defaults to accent_hover.
      field :launcher_accent_hover, -> { String }, optional: true, nullable: true
      # The color of the launcher accent background when active (clicked). Defaults to accent_active.
      field :launcher_accent_active, -> { String }, optional: true, nullable: true
      # The color of primary text against the launcher accent background. Defaults to accent_primary.
      field :launcher_accent_primary, -> { String }, optional: true, nullable: true
      # The padding around the edges of the viewport.
      field :overlay_padding, -> { Float }, optional: true, nullable: true
      # The radius of the buttons.
      field :button_radius, -> { Float }, optional: true, nullable: true
      # The radius of the input fields.
      field :input_radius, -> { Float }, optional: true, nullable: true
      # The radius of the chat bubbles.
      field :bubble_radius, -> { Float }, optional: true, nullable: true
      # The default radius of sheets.
      field :sheet_radius, -> { Float }, optional: true, nullable: true
      # The radius of the sheet in compact mode.
      field :compact_sheet_radius, -> { Float }, optional: true, nullable: true
      # The radius of the dropdown sheet.
      field :dropdown_sheet_radius, -> { Float }, optional: true, nullable: true

      def self.load(str)
        coerce(::JSON.parse(str, symbolize_names: true))
      end

      def self.dump(value)
        coerced = coerce(value)
        ::JSON.generate(coerced.nil? || !coerced.respond_to?(:to_h) ? coerced : coerced.to_h)
      end
    end
  end
end
