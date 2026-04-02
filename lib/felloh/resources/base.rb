# frozen_string_literal: true

module Felloh
  module Resources
    class Base
      def initialize(http)
        @http = http
      end

      private

      def _list(path, params)
        @http.request(method: "POST", path: path, body: params)
      end

      def _get(path)
        @http.request(method: "GET", path: path)
      end

      def _get_with_query(path, query)
        @http.request(method: "GET", path: path, query: query)
      end

      def _create(path, body)
        @http.request(method: "PUT", path: path, body: body)
      end

      def _update(path, body)
        @http.request(method: "POST", path: path, body: body)
      end

      def _remove(path)
        @http.request(method: "DELETE", path: path)
      end

      def _paginate(path, params)
        Paginator.new(@http, path, params)
      end
    end
  end
end
