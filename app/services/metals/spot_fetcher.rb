require "net/http"
require "json"

module Metals
  # Returns current precious-metal spot prices in USD per troy ounce.
  #
  # Out of the box this returns INDICATIVE placeholder values (live: false) so
  # the site renders honestly without a paid data feed. The hero ticker labels
  # these "Indicative · confirm live in-store" — do not present them to
  # customers as authoritative live prices until a real provider is wired in.
  #
  # To go live: set a provider API key in Rails credentials
  #   $ bin/rails credentials:edit
  #   metals:
  #     provider_api_key: xxxxxxxx
  # then fill in #fetch_live below for your provider (metals.dev, GoldAPI,
  # MetalpriceAPI, etc.). Results are cached for CACHE_TTL so we don't hammer
  # the API (and stay within rate limits) on every page load.
  class SpotFetcher
    Quote = Data.define(:prices, :live, :as_of)

    INDICATIVE = { "gold" => 2680.00, "silver" => 31.50, "platinum" => 980.00 }.freeze
    CACHE_TTL  = 5.minutes

    def self.call
      new.call
    end

    def call
      Rails.cache.fetch("metals/spot", expires_in: CACHE_TTL) { build_quote }
    rescue StandardError => e
      Rails.logger.warn("[Metals::SpotFetcher] falling back to indicative: #{e.class}: #{e.message}")
      indicative_quote
    end

    private

    def build_quote
      api_key = Rails.application.credentials.dig(:metals, :provider_api_key)
      return indicative_quote if api_key.blank?

      fetch_live(api_key)
    end

    # Replace the body with a real call to your chosen provider, mapping the
    # response to USD-per-troy-ounce for each metal. Many APIs quote the
    # inverse (ounces per USD); invert if so. Keep the Quote shape identical.
    def fetch_live(_api_key)
      # Example shape (provider-specific):
      #   uri = URI("https://api.example.com/v1/latest?base=USD&currencies=XAU,XAG,XPT")
      #   uri.query += "&api_key=#{_api_key}"
      #   data = JSON.parse(Net::HTTP.get(uri))
      #   prices = {
      #     "gold"     => (1.0 / data.dig("rates", "XAU")).round(2),
      #     "silver"   => (1.0 / data.dig("rates", "XAG")).round(2),
      #     "platinum" => (1.0 / data.dig("rates", "XPT")).round(2)
      #   }
      #   return Quote.new(prices: prices, live: true, as_of: Time.current)
      indicative_quote
    end

    def indicative_quote
      Quote.new(prices: INDICATIVE.dup, live: false, as_of: Time.current)
    end
  end
end
