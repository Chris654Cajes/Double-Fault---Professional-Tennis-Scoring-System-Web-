/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./app/**/*.html.erb",
    "./app/**/*.js",
    "./app/**/*.json",
    "./config/**/*.rb",
    "./db/**/*.rb"
  ],
  darkMode: 'data-theme',
  theme: {
    extend: {},
  },
  plugins: [],
}
