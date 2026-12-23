
/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],

  theme: {
    extend: {
      colors: {
        // Design Tokens untuk Status Sensor
        tech: {
          primary: '#3b82f6',
          warning: '#f59e0b',
          danger: '#ef4444',
          bg: '#f8fafc',
        },
      },

      spacing: {
        'safe-area': '1.25rem',
      },
    },
  },

  plugins: [],
};