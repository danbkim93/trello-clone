import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input"]

  select(event) {
    const color = event.currentTarget.dataset.color
    this.inputTarget.value = color
    // Update visual selection
    this.element.querySelectorAll("[data-color]").forEach(el => {
      el.classList.toggle("ring-2", el.dataset.color === color)
      el.classList.toggle("ring-offset-1", el.dataset.color === color)
      el.classList.toggle("ring-gray-600", el.dataset.color === color)
    })
  }
}
