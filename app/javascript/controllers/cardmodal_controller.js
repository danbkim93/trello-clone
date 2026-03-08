import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  submitDueDate(event) {
    event.target.closest("form").requestSubmit()
  }

  submitForm(event) {
    event.target.closest("form").requestSubmit()
  }
}
