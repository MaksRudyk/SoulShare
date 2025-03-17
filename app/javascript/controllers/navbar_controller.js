import { Controller } from "@hotwired/stimulus"

import { enter, leave } from 'el-transition'

export default class extends Controller {
  static targets = ["menu", "button", "closed", "opened"]

  // call the enter and leave functions
  toggleMenu() {
    if (this.menuTarget.classList.contains('hidden')) {
      enter(this.menuTarget)
      this.closedTarget.classList.add('hidden')
      this.openedTarget.classList.remove('hidden')
    } else {
      leave(this.menuTarget)
      this.openedTarget.classList.add('hidden')
      this.closedTarget.classList.remove('hidden')
    }
  }
}