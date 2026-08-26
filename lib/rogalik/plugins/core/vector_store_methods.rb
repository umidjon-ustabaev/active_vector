# frozen_string_literal: true

module Rogalik
  module Plugins
    module Core
      # Instance methods mixed into {Rogalik::Pipeline::VectorStore}.
      module VectorStoreMethods
        # Persists embedded documents to the vector store.
        #
        # @return [void]
        def add_documents
          print("VectorStore...")
        end
      end
    end
  end
end
