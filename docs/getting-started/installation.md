---
layout: docs
title: Installation
description: Get started with DesignKit by following these installation steps
---

# Installation

DesignKit is a powerful UI component library that combines the structure of Web Components with the styling flexibility of Tailwind CSS. This guide will walk you through the different ways to install and set up DesignKit in your project.

## Quick Start

The fastest way to get started with DesignKit is using the CDN:

```html
<!-- Include Tailwind CSS -->
<script src="https://cdn.tailwindcss.com"></script>

<!-- Include Shoelace Web Components -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@shoelace-style/shoelace@{{ site.shoelace_version }}/dist/themes/light.css" />
<script type="module" src="https://cdn.jsdelivr.net/npm/@shoelace-style/shoelace@{{ site.shoelace_version }}/dist/shoelace.js"></script>

<!-- Include DesignKit CSS Variables -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/designkit/dist/themes/light.css" />
```

## NPM Installation

For most projects, we recommend installing DesignKit via npm:

```bash
# Install DesignKit core
npm install @designkit/core

# Install Tailwind CSS
npm install tailwindcss

# Install Shoelace (if needed)
npm install @shoelace-style/shoelace
```

## Setting Up Tailwind CSS

Create a `tailwind.config.js` file that includes DesignKit's configuration:

```javascript
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './src/**/*.{html,js,jsx,ts,tsx}',
    // Add your template files here
  ],
  darkMode: 'class',
  theme: {
    extend: {
      colors: {
        // These variables are defined in DesignKit CSS
        border: "hsl(var(--border))",
        input: "hsl(var(--input))",
        ring: "hsl(var(--ring))",
        background: "hsl(var(--background))",
        foreground: "hsl(var(--foreground))",
        primary: {
          DEFAULT: "hsl(var(--primary))",
          foreground: "hsl(var(--primary-foreground))",
        },
        secondary: {
          DEFAULT: "hsl(var(--secondary))",
          foreground: "hsl(var(--secondary-foreground))",
        },
        destructive: {
          DEFAULT: "hsl(var(--destructive))",
          foreground: "hsl(var(--destructive-foreground))",
        },
        muted: {
          DEFAULT: "hsl(var(--muted))",
          foreground: "hsl(var(--muted-foreground))",
        },
        accent: {
          DEFAULT: "hsl(var(--accent))",
          foreground: "hsl(var(--accent-foreground))",
        },
        popover: {
          DEFAULT: "hsl(var(--popover))",
          foreground: "hsl(var(--popover-foreground))",
        },
        card: {
          DEFAULT: "hsl(var(--card))",
          foreground: "hsl(var(--card-foreground))",
        },
      },
      borderRadius: {
        lg: "var(--radius)",
        md: "calc(var(--radius) - 2px)",
        sm: "calc(var(--radius) - 4px)",
      },
    }
  },
  plugins: [],
}
```

## Importing DesignKit in Your Project

Import DesignKit's CSS and components in your main file:

```javascript
// Import DesignKit CSS Variables
import '@designkit/core/themes/light.css';

// Import Shoelace components (if needed)
import '@shoelace-style/shoelace/dist/themes/light.css';
import '@shoelace-style/shoelace/dist/components/button/button.js';
import '@shoelace-style/shoelace/dist/components/card/card.js';
// Import other components as needed
```

## Setting Up Dark Mode

DesignKit comes with built-in dark mode support. Add this script to your page to enable it:

```html
<script>
  // Check for saved theme preference or respect OS preference
  const themeFromStorage = localStorage.getItem('theme');
  const systemPrefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
  
  if (themeFromStorage === 'dark' || (!themeFromStorage && systemPrefersDark)) {
    document.documentElement.classList.add('dark');
  } else {
    document.documentElement.classList.remove('dark');
  }
  
  // Toggle dark mode function
  function toggleDarkMode() {
    const isDark = document.documentElement.classList.toggle('dark');
    localStorage.setItem('theme', isDark ? 'dark' : 'light');
  }
</script>
```

## Next Steps

Now that you have DesignKit installed, you can:

- Learn more about [basic usage](/docs/getting-started/usage)
- Explore the [component library](/components/overview)
- Customize [theming options](/docs/getting-started/themes)

## Framework Integration

DesignKit works with all major JavaScript frameworks:

- [React Integration](/frameworks/react)
- [Vue Integration](/frameworks/vue)
- [Angular Integration](/frameworks/angular)
- [Svelte Integration](/frameworks/svelte) 