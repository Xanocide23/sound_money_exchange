class SpotPricesController < ApplicationController
  # Feeds the hero ticker (app/javascript/controllers/spot_ticker_controller.js).
  # Returns JSON so the page can refresh prices without a full reload.
  def index
    quote = Metals::SpotFetcher.call

    render json: {
      prices: quote.prices,        # { "gold" => 2680.0, "silver" => 31.5, "platinum" => 980.0 }
      live: quote.live,            # false until a real provider is wired in
      as_of: quote.as_of.iso8601
    }
  end
end
