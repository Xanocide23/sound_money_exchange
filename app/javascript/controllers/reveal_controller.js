import { Controller } from "@hotwired/stimulus"

// Fades in .reveal elements as they scroll into view.
// Markup: a wrapper with data-controller="reveal" around the page content.
export default class extends Controller {
  connect() {
    const items = this.element.querySelectorAll(".reveal")

    // Honor reduced-motion: show everything immediately, no observer.
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
      items.forEach((el) => el.classList.add("in"))
      return
    }

    this.observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            entry.target.classList.add("in")
            this.observer.unobserve(entry.target)
          }
        })
      },
      { threshold: 0.12 }
    )

    items.forEach((el) => this.observer.observe(el))
  }

  disconnect() {
    this.observer?.disconnect()
  }
}
