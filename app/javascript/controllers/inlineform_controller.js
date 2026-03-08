import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["trigger", "form"]

  show() {
    this.triggerTargets.forEach(t => t.classList.add("hidden"))
    this.formTargets.forEach(f => {
      f.classList.remove("hidden")
      const input = f.querySelector("input[type=text], textarea")
      if (input) input.focus()
    })
  }

  hide() {
    this.triggerTargets.forEach(t => t.classList.remove("hidden"))
    this.formTargets.forEach(f => f.classList.add("hidden"))
  }
}
