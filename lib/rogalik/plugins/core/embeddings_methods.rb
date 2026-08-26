# frozen_string_literal: true

module Rogalik
  module Plugins
    module Core
      # Mixin that wires the configured embeddings provider into any class that includes it.
      #
      # When included, {.included} reads the active provider from
      # {Rogalik.configuration} and delegates to {Rogalik::Embeddings.load},
      # which requires the provider file and mixes in its +ProviderMethods+.
      # The including class therefore gains the full embedding interface
      # (+embed_text+, +embed_documents+, etc.) without knowing which
      # provider is in use.
      #
      # @example
      #   # config/initializer
      #   Rogalik.configure { |c| c.embeddings.provider = :open_ai }
      #
      #   class MyEmbedder
      #     include Rogalik::Plugins::Core::EmbeddingsMethods
      #     # => now has #embed_text, #embed_documents from OpenAIEmbeddings::ProviderMethods
      #   end
      module EmbeddingsMethods
        def embed_documents(_documents)
          raise NotImplementedError, "Embeddings plugins must be included"
        end

        def embed_text(_text)
          raise NotImplementedError, "Embeddings plugins must be included"
        end
      end
    end
  end
end
