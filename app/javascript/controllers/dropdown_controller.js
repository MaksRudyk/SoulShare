import { Controller } from "@hotwired/stimulus";
import { enter, leave } from "el-transition";

export default class extends Controller {
  static targets = ["menu", "button"];

  connect() {
    document.addEventListener("click", this.closeOnClickOutside.bind(this));
  }

  disconnect() {
    document.removeEventListener("click", this.closeOnClickOutside.bind(this));
  }

  toggleMenu(event) {
    event.stopPropagation();

    if (this.menuTarget.classList.contains("hidden")) {
      enter(this.menuTarget);
    } else {
      leave(this.menuTarget);
    }
  }

  closeOnClickOutside(event) {
    if (!this.element.contains(event.target) && !this.menuTarget.classList.contains("hidden")) {
      leave(this.menuTarget);
    }
  }
}
