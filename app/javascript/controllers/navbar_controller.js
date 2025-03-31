import { Controller } from "@hotwired/stimulus"

import { enter, leave } from 'el-transition'

export default class extends Controller {
  static targets = ["menu", "button", "closed", "opened"]
  static classes = ["hidden"]

  toggleMenu() {
    if (this.menuTarget.classList.contains(this.hiddenClass)) {
      enter(this.menuTarget)
      this.closedTarget.classList.add(this.hiddenClass)
      this.openedTarget.classList.remove(this.hiddenClass)
    } else {
      leave(this.menuTarget)
      this.openedTarget.classList.add(this.hiddenClass)
      this.closedTarget.classList.remove(this.hiddenClass)
    }
  }
}
