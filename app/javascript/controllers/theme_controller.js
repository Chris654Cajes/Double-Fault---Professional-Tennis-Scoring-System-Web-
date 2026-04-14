import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "sunIcon", "moonIcon"]
  
  connect() {
    console.log('Theme controller connected!')
    this.updateIconVisibility()
  }
  
  toggle() {
    console.log('Theme toggle clicked!')
    const currentTheme = document.documentElement.getAttribute('data-theme') || 'light'
    const newTheme = currentTheme === 'light' ? 'dark' : 'light'
    
    console.log('Current theme:', currentTheme)
    console.log('New theme:', newTheme)
    
    // Update the theme immediately for better UX
    document.documentElement.setAttribute('data-theme', newTheme)
    console.log('Theme attribute set to:', document.documentElement.getAttribute('data-theme'))
    
    // Force inline styles to override everything
    const body = document.getElementById('main-body')
    if (newTheme === 'dark') {
      body.style.backgroundColor = '#1f2937'
      body.style.color = '#f3f4f6'
    } else {
      body.style.backgroundColor = '#f9fafb'
      body.style.color = '#111827'
    }
    
    this.updateIconVisibility()
    
    // Send request to server to persist the theme
    this.updateThemeOnServer(newTheme)
  }
  
  updateIconVisibility() {
    const currentTheme = document.documentElement.getAttribute('data-theme') || 'light'
    console.log('Updating icons for theme:', currentTheme)
    
    if (currentTheme === 'dark') {
      this.sunIconTarget.classList.add('hidden')
      this.moonIconTarget.classList.remove('hidden')
    } else {
      this.sunIconTarget.classList.remove('hidden')
      this.moonIconTarget.classList.add('hidden')
    }
  }
  
  updateThemeOnServer(theme) {
    console.log('Sending theme to server:', theme)
    fetch('/settings/theme', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'X-CSRF-Token': this.getMetaValue('csrf-token'),
        'Accept': 'application/json'
      },
      body: `theme=${theme}`
    })
    .then(response => response.json())
    .then(data => {
      console.log('Theme updated successfully:', data)
    })
    .catch(error => {
      console.error('Error updating theme:', error)
    })
  }
  
  getMetaValue(name) {
    const element = document.head.querySelector(`meta[name="${name}"]`)
    return element ? element.getAttribute('content') : null
  }
}
