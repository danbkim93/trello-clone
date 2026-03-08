import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  open(event) {
    event.preventDefault()
    const url = event.currentTarget.dataset.url
    if (url) {
      const frame = document.getElementById("modal-content")
      frame.src = url
    }
    document.getElementById("modal-overlay").classList.remove("hidden")
    document.body.style.overflow = "hidden"
  }

  openFrame(event) {
    // Called when a turbo-frame link is clicked (card link)
    document.getElementById("modal-overlay").classList.remove("hidden")
    document.body.style.overflow = "hidden"
  }

  close(event) {
    document.getElementById("modal-overlay").classList.add("hidden")
    document.body.style.overflow = ""
    const frame = document.getElementById("modal-content")
    frame.innerHTML = ""
    frame.removeAttribute("src")
  }
}
