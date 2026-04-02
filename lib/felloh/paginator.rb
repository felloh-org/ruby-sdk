# frozen_string_literal: true

module Felloh
  # Auto-paginates through list endpoints. Implements Enumerable.
  class Paginator
    include Enumerable

    PAGE_SIZE = 25

    def initialize(http, path, params)
      @http = http
      @path = path
      @params = params
    end

    def each(&block)
      return enum_for(:each) unless block

      skip = 0

      loop do
        response = @http.request(
          method: "POST",
          path: @path,
          body: @params.merge(skip: skip, take: PAGE_SIZE)
        )

        items = response.data
        total_count = response.meta["count"] || 0

        items.each(&block)
        skip += items.length

        break if items.length < PAGE_SIZE || skip >= total_count
      end
    end

    # Collect all items into an array (convenience method matching Node SDK's toArray).
    def to_a
      entries
    end
  end
end
