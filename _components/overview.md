---
layout: component
title: Component Overview
description: DesignKit components provide a comprehensive library of UI elements that combine Web Components with Tailwind styling.
toc: true
---

# Component Overview

DesignKit provides a comprehensive library of UI components that combine the structure of Web Components with the styling flexibility of Tailwind CSS.

## Component Categories

Our components are organized into the following categories to help you find what you need:

### Basic Elements

These foundational components are the building blocks of your UI:

- [Button](/components/button) - Buttons for various actions and styles
- [Avatar](/components/avatar) - User or entity representations
- [Badge](/components/badge) - Small status indicators
- [Icon](/components/icon) - Visual symbols for common actions

### Form Controls

Components for creating powerful forms:

- [Input](/components/input) - Text input fields
- [Checkbox](/components/checkbox) - Selectable options
- [Radio](/components/radio) - Single-selection controls
- [Select](/components/select) - Dropdown selection menus
- [Range](/components/range) - Sliders for selecting values
- [Textarea](/components/textarea) - Multi-line text input

### Layout

Components that help structure your content:

- [Card](/components/card) - Content containers with flexible styling
- [Divider](/components/divider) - Horizontal rules for separating content
- [Split Panel](/components/split-panel) - Resizable split view layouts
- [Tag](/components/tag) - Compact labels for categorization

### Overlay

Components that appear above the page:

- [Dialog](/components/dialog) - Modal dialogs for focused interactions
- [Drawer](/components/drawer) - Side panels that slide in from the edge
- [Dropdown](/components/dropdown) - Contextual overlays for menus
- [Tooltip](/components/tooltip) - Small contextual popups

### Navigation

Components for helping users navigate:

- [Breadcrumb](/components/breadcrumb) - Path-based navigation
- [Tab Group](/components/tab-group) - Tabbed interfaces
- [Menu](/components/menu) - Navigation menus

### Data Display

Components for visualizing data:

- [Progress Bar](/components/progress-bar) - Visual progress indicators
- [Progress Ring](/components/progress-ring) - Circular progress display
- [Skeleton](/components/skeleton) - Loading placeholders
- [QR Code](/components/qr-code) - Generate QR codes

### Feedback

Components for user interactions:

- [Alert](/components/alert) - Important messages
- [Spinner](/components/spinner) - Loading indicators

### Utilities

Helpful utility components:

- [Animation](/components/animation) - CSS animations made easy
- [Format Date](/components/format-date) - Date formatting
- [Format Number](/components/format-number) - Number formatting
- [Resize Observer](/components/resize-observer) - Track element size changes
- [Visually Hidden](/components/visually-hidden) - Hide content visually but keep it accessible

## Using Components

All DesignKit components share these common features:

1. **Framework Agnostic**: Use them with any framework or no framework at all
2. **Tailwind Integration**: Style with Tailwind utility classes
3. **Accessibility**: Built with ARIA support and keyboard navigation
4. **Customization**: Extensive styling options via CSS variables and Tailwind

### Basic Example

Here's how to use a DesignKit button with Tailwind classes:

```html
<sl-button class="bg-primary-500 hover:bg-primary-600 text-white font-medium px-4 py-2 rounded-md">
  Click me
</sl-button>
```

### Using with Slots

Many components support slots for flexible content placement:

```html
<sl-card class="max-w-md mx-auto">
  <div slot="header" class="flex items-center">
    <sl-icon name="info-circle" class="mr-2"></sl-icon>
    <h3 class="text-lg font-medium">Card Title</h3>
  </div>
  
  <p>This is the main content of the card.</p>
  
  <div slot="footer" class="flex justify-end">
    <sl-button variant="primary">Action</sl-button>
  </div>
</sl-card>
```

## Next Steps

Browse the documentation for individual components to see detailed API references, examples, and styling options. Or visit the [getting started guide](/docs/getting-started/installation) to learn more about integrating DesignKit into your projects. 