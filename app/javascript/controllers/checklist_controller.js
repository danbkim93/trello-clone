import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  toggle(event) {
    event.target.closest("form").requestSubmit()
  }
}
