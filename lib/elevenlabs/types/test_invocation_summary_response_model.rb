# frozen_string_literal: true

module Elevenlabs
  module Types
    class TestInvocationSummaryResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the test invocation
      field :id, -> { String }, optional: false, nullable: false
      # The user-provided name of the test invocation, if one was set.
      field :name, -> { String }, optional: true, nullable: true
      # The ID of the agent this test invocation belongs to
      field :agent_id, -> { String }, optional: true, nullable: true
      # The ID of the branch this test invocation was run on
      field :branch_id, -> { String }, optional: true, nullable: true
      # The ID of the agent version this test invocation ran against. For draft or config-override runs this is the version those uncommitted changes were applied on top of. None only for runs recorded before this field existed.
      field :version_id, -> { String }, optional: true, nullable: true
      # Whether the run included uncommitted changes (a saved draft or an ad-hoc config override) layered on top of version_id.
      field :ran_against_draft, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the test runs in this invocation did not all execute against the same version, which happens when a subset of runs was resubmitted after the original run. When true, version_id describes the most recent resubmit rather than every run.
      field :runs_diverged_from_version, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Creation time of the test invocation in unix seconds
      field :created_at_unix_secs, -> { Integer }, optional: false, nullable: false
      # Number of test runs in this invocation
      field :test_run_count, -> { Integer }, optional: false, nullable: false
      # Number of test runs that passed
      field :passed_count, -> { Integer }, optional: false, nullable: false
      # Number of test runs that failed
      field :failed_count, -> { Integer }, optional: false, nullable: false
      # Number of test runs that are pending
      field :pending_count, -> { Integer }, optional: false, nullable: false
      # Number of test runs that were cancelled
      field :cancelled_count, -> { Integer }, optional: false, nullable: false
      # Display title of the test invocation: the user-provided name when set, otherwise the folder name, single test name, or test count.
      field :title, -> { String }, optional: false, nullable: false
      # The access information of the test invocation
      field :access_info, -> { ::Elevenlabs::Types::ResourceAccessInfo }, optional: true, nullable: false
      # Number of times each test was repeated in this invocation
      field :repeat_count, -> { Integer }, optional: true, nullable: false
      # Whether this test invocation was cancelled
      field :cancelled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Total credits billed across test runs in this invocation. None when no run has cost data.
      field :credits_used, -> { Integer }, optional: true, nullable: true
      # Total USD price across test runs in this invocation. None when no run has price data.
      field :total_price, -> { Float }, optional: true, nullable: true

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
