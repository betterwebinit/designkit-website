---
layout: docs
title: Usage
description: Learn how to use DesignKit components in your project
---

# Basic Usage

Once you've [installed DesignKit](/docs/getting-started/installation), you can start using its components right away. This guide will show you the basics of working with DesignKit components.

## Web Components with Tailwind CSS

DesignKit combines the power of Web Components with the flexibility of Tailwind CSS, giving you the best of both worlds:

- **Web Components**: Encapsulated, reusable UI elements that work across frameworks
- **Tailwind CSS**: Utility-first styling that makes customization easy

## Using Components

DesignKit components are used just like regular HTML elements:

```html
<!-- A basic button -->
<sl-button>Click me</sl-button>

<!-- A button with variants -->
<sl-button variant="primary">Primary Button</sl-button>
<sl-button variant="outline">Outline Button</sl-button>

<!-- A button with Tailwind classes -->
<sl-button class="bg-primary-500 hover:bg-primary-600 text-white rounded-md">
  Custom Styled Button
</sl-button>
```

## Styling with Tailwind

You can apply Tailwind utility classes directly to DesignKit components:

```html
<!-- Card with Tailwind styling -->
<sl-card class="max-w-md mx-auto shadow-lg rounded-lg overflow-hidden">
  <div slot="header" class="bg-primary-50 dark:bg-primary-900 p-4">
    <h3 class="text-lg font-medium text-primary-800 dark:text-primary-100">Card Title</h3>
  </div>
  
  <div class="p-4">
    <p class="text-gray-700 dark:text-gray-300">
      This is the main content of the card.
    </p>
  </div>
  
  <div slot="footer" class="bg-gray-50 dark:bg-gray-800 p-4 flex justify-end">
    <sl-button variant="primary" class="mr-2">Save</sl-button>
    <sl-button variant="outline">Cancel</sl-button>
  </div>
</sl-card>
```

## Using Slots

Many DesignKit components use slots to create flexible content areas:

```html
<sl-alert variant="primary">
  <!-- Icon slot -->
  <sl-icon slot="icon" name="info-circle"></sl-icon>
  
  <!-- Default slot (main content) -->
  <strong>Heads up!</strong><br>
  This alert has an icon and a custom close button.
  
  <!-- Actions slot -->
  <div slot="actions">
    <sl-button size="sm" variant="text" class="text-primary-700 dark:text-primary-300">
      Dismiss
    </sl-button>
  </div>
</sl-alert>
```

## Working with Properties

Properties can be set as attributes or as properties in JavaScript:

```html
<!-- Setting properties via attributes -->
<sl-button variant="primary" size="large" disabled>
  Large Disabled Button
</sl-button>

<script>
  // Setting properties via JavaScript
  const button = document.querySelector('sl-button');
  button.variant = 'primary';
  button.size = 'large';
  button.disabled = true;
  
  // Adding event listeners
  button.addEventListener('click', () => {
    console.log('Button clicked!');
  });
</script>
```

## Events

DesignKit components emit events that you can listen for:

```html
<sl-dialog id="dialog">
  <sl-card>
    <div slot="header">Dialog Title</div>
    <div>Dialog content goes here.</div>
    <div slot="footer">
      <sl-button variant="primary" id="close-button">Close</sl-button>
    </div>
  </sl-card>
</sl-dialog>

<script>
  const dialog = document.getElementById('dialog');
  const closeButton = document.getElementById('close-button');
  
  // Show the dialog
  dialog.show();
  
  // Listen for events
  dialog.addEventListener('sl-show', () => {
    console.log('Dialog shown');
  });
  
  dialog.addEventListener('sl-hide', () => {
    console.log('Dialog hidden');
  });
  
  // Close when button is clicked
  closeButton.addEventListener('click', () => {
    dialog.hide();
  });
</script>
```

## Dark Mode

DesignKit supports dark mode out of the box. Toggle it by adding or removing the `dark` class on the `html` element:

```javascript
// Toggle dark mode
document.documentElement.classList.toggle('dark');

// Store preference
localStorage.setItem('theme', document.documentElement.classList.contains('dark') ? 'dark' : 'light');
```

Components will automatically adapt to dark mode when the `dark` class is present.

## Creating Forms

Here's an example of a complete form using DesignKit components:

```html
<form class="max-w-md mx-auto p-6 bg-white dark:bg-gray-800 rounded-lg shadow-md">
  <h2 class="text-2xl font-bold mb-6 text-gray-800 dark:text-gray-200">Contact Form</h2>
  
  <div class="mb-4">
    <sl-input label="Name" required class="w-full"></sl-input>
  </div>
  
  <div class="mb-4">
    <sl-input label="Email" type="email" required class="w-full"></sl-input>
  </div>
  
  <div class="mb-4">
    <sl-textarea label="Message" rows="4" class="w-full"></sl-textarea>
  </div>
  
  <div class="mb-4">
    <sl-checkbox>Subscribe to newsletter</sl-checkbox>
  </div>
  
  <div class="flex justify-end">
    <sl-button type="submit" variant="primary">Send Message</sl-button>
  </div>
</form>
```

## Next Steps

Now that you understand the basics, explore these topics:

- [Component Reference](/components/overview)
- [Theming Guide](/docs/getting-started/themes)
- [Accessibility Features](/docs/getting-started/accessibility)
- [Framework Integration](/frameworks/react) 