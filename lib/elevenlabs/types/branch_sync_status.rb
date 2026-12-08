# frozen_string_literal: true

module Elevenlabs
  module Types
    class BranchSyncStatus < ::Elevenlabs::Internal::Types::Model
      # ID of the branch this branch is kept in sync with: while `auto_rebase` is on, its new versions are pulled in automatically and commit counts compare against it. The main branch unless another was chosen. While the chosen branch is archived this still names it, and main is used in its place.
      field :branch_id, -> { String }, optional: false, nullable: false
      # Latest automatic attempt to pull the synced branch's new versions in, run after each of them. Null when none has run since sync was turned on.
      field :last_attempt, -> { ::Elevenlabs::Types::AutoRebaseAttempt }, optional: true, nullable: true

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
