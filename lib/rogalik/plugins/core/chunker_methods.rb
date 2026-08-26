# frozen_string_literal: true

module Rogalik
  module Plugins
    module Core
      # Instance methods mixed into {Rogalik::Pipeline::Chunker}.
      module ChunkerMethods
        # Splits documents into smaller chunks suitable for embedding.
        #
        # @return [void]
        def chunk
          print("Chunker...")
        end
      end
    end
  end
end
