import { Controller } from "@hotwired/stimulus"

// Updates the hero "assay card" with spot prices from /spot_prices.json.
// Markup:
//   <div data-controller="spot-ticker" data-spot-ticker-url-value="/spot_prices.json">
//     <span class="pill" data-spot-ticker-target="badge">Indicative</span>
//     <span class="val" data-spot="gold" data-spot-ticker-target="price">$2,680.00</span>
//     <span data-spot-ticker-target="time">—</span>
//     <button data-action="click->spot-ticker#refresh">Refresh</button>
export default class extends Controller {
  static targets = ["price", "time", "badge"]
  static values = { url: String }

  connect() {
    this.load()
  }

  refresh() {
    this.load()
  }

  async load() {
    try {
      const res = await fetch(this.urlValue, { headers: { Accept: "application/json" } })
      if (!res.ok) throw new Error(`HTTP ${res.status}`)
      const data = await res.json()
      this.render(data)
    } catch (err) {
      // Leave the server-rendered fallback values in place; just timestamp the attempt.
      console.warn("[spot-ticker] could not refresh prices:", err)
      this.stamp(new Date())
    }
  }

  render(data) {
    this.priceTargets.forEach((el) => {
      const metal = el.dataset.spot
      const price = data.prices?.[metal]
      if (price != null) el.textContent = this.format(price)
    })

    if (this.hasBadgeTarget) {
      this.badgeTarget.textContent = data.live ? "Live" : "Indicative"
    }

    this.stamp(data.as_of ? new Date(data.as_of) : new Date())
  }

  stamp(date) {
    if (this.hasTimeTarget) {
      this.timeTarget.textContent = date.toLocaleTimeString("en-US", {
        hour: "numeric",
        minute: "2-digit"
      })
    }
  }

  format(value) {
    return (
      "$" +
      Number(value).toLocaleString("en-US", {
        minimumFractionDigits: 2,
        maximumFractionDigits: 2
      })
    )
  }
}
