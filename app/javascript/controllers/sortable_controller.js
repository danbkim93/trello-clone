import { Controller } from "@hotwired/stimulus"
import Sortable from "sortablejs"

export default class extends Controller {
  static values = {
    url: String,
    group: String,
    listId: Number,
    moveUrl: String
  }

  connect() {
    this.sortable = new Sortable(this.element, {
      group: this.groupValue,
      animation: 150,
      ghostClass: "opacity-50",
      dragClass: "shadow-xl",
      onEnd: this.onEnd.bind(this)
    })
  }

  disconnect() {
    this.sortable.destroy()
  }

  onEnd(event) {
    const item = event.item
    const cardId = item.dataset.cardId
    const listId = item.dataset.listId

    if (cardId) {
      // Card moved
      const newListContainer = event.to
      const newListId = newListContainer.dataset.sortableListIdValue

      if (event.from !== event.to) {
        // Card moved between lists
        const position = event.newIndex + 1
        const moveUrl = this.moveUrlValue.replace(":id", cardId)
        this.patch(moveUrl, { list_id: newListId, position })
      } else {
        // Card reordered within same list
        const ids = Array.from(event.from.children).map(el => el.dataset.cardId).filter(Boolean)
        this.patch(this.urlValue, { ids })
      }
    } else {
      // List reordered
      const ids = Array.from(this.element.children)
        .map(el => el.dataset.listId)
        .filter(Boolean)
      this.patch(this.urlValue, { ids })
    }
  }

  patch(url, data) {
    const csrfToken = document.querySelector('meta[name="csrf-token"]').content
    fetch(url, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": csrfToken
      },
      body: JSON.stringify(data)
    })
  }
}
