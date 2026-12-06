import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["variable", "output"]
  static values = { template: String }

  connect() {
    this.render()
  }

  render() {
    let rendered = this.templateValue
    this.variableTargets.forEach((input) => {
      const name = input.dataset.variableName
      const value = input.value.trim() || `{{ ${name} }}`
      const pattern = new RegExp(`{{\\s*${name}\\s*}}`, "g")
      rendered = rendered.replace(pattern, () => value)
    })
    this.outputTarget.textContent = rendered
  }
}
