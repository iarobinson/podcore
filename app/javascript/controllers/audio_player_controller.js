import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["audio"]

  play() {
    this.audioTarget.play()
  }

  pause() {
    this.audioTarget.pause()
  }
}