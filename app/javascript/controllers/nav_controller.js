import { Controller } from "@hotwired/stimulus"

// Handles the mobile menu toggle and the header's on-scroll background.
// Markup: <header data-controller="nav" data-action="scroll@window->nav#onScroll">
export default class extends Controller {
  static targets = ["menu", "burger"]

  connect() {
    this.menuTarget.querySelectorAll("a").forEach((a) => {
      a.addEventListener("click", () => this.close())
    })
  }

  toggle() {
    const open = this.menuTarget.classList.toggle("open")
    this.burgerTarget.setAttribute("aria-expanded", open)
  }

  close() {
    this.menuTarget.classList.remove("open")
    this.burgerTarget.setAttribute("aria-expanded", "false")
  }

  onScroll() {
    const scrolled = window.scrollY > 20
    this.element.style.background = scrolled ? "rgba(20,17,13,.95)" : "rgba(20,17,13,.82)"
  }
}
