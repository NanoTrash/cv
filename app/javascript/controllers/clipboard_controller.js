import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["source", "button"]

  async copy() {
    const source = this.sourceTarget
    const text = "value" in source ? source.value : source.textContent

    try {
      if (navigator.clipboard && window.isSecureContext) {
        await navigator.clipboard.writeText(text)
      } else {
        const field = document.createElement("textarea")
        field.value = text
        field.style.position = "fixed"
        field.style.opacity = "0"
        document.body.appendChild(field)
        field.select()
        document.execCommand("copy")
        field.remove()
      }
      this.confirm()
    } catch {
      this.buttonTarget.textContent = "Не удалось скопировать"
    }
  }

  confirm() {
    const button = this.buttonTarget
    const original = button.textContent
    button.textContent = "Скопировано"
    button.classList.add("is-saved")
    setTimeout(() => {
      button.textContent = original
      button.classList.remove("is-saved")
    }, 1600)
  }
}
