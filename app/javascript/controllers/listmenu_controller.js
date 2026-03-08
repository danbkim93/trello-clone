import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  toggle(event) {
    const listId = event.currentTarget.dataset.listmenuListId
    const menu = document.getElementById(`list_menu_${listId}`)
    if (menu) {
      menu.classList.toggle("hidden")
    }
  }

  hideOnClickOutside(event) {
    if (!this.element.contains(event.target)) {
      this.element.querySelectorAll('[id^="list_menu_"]').forEach(m => m.classList.add("hidden"))
    }
  }
}
