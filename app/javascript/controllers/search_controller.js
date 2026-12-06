import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input"]

  disconnect() {
    clearTimeout(this.timeout)
  }

  queue() {
    clearTimeout(this.timeout)
    this.timeout = setTimeout(() => this.element.requestSubmit(), 250)
  }

  submit() {
    clearTimeout(this.timeout)
    this.element.requestSubmit()
  }
}
