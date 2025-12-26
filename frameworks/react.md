---
layout: default
title: React
description: How to use DesignKit components with React.
---

# Using DesignKit with React

DesignKit provides first-class React support with custom wrappers that make web components work seamlessly with React.

## Installation

```bash
npm install @designkit/designkit
```

## Basic Usage

React components are available in the `/react` directory. Import them like this:

```jsx
import { SlButton, SlInput, SlRating } from '@designkit/designkit/react';

function MyComponent() {
  return (
    <>
      <SlButton variant="primary">Click me</SlButton>
      
      <SlInput label="Name" />
      
      <SlRating label="Rate this"></SlRating>
    </>
  );
}
```

## Event Handling

Event names follow React's camelCase convention:

```jsx
import { SlButton } from '@designkit/designkit/react';

function MyComponent() {
  const handleClick = () => {
    console.log('Button clicked!');
  };

  return <SlButton onClick={handleClick}>Click Me</SlButton>;
}
```

## Using Slots

Slots work exactly as you'd expect:

```jsx
import { SlCard } from '@designkit/designkit/react';

function MyComponent() {
  return (
    <SlCard>
      <div slot="header">Header</div>
      This is the main content of the card.
      <div slot="footer">Footer</div>
    </SlCard>
  );
}
```

## Form Elements

Form elements work with React state using standard React patterns:

```jsx
import { useState } from 'react';
import { SlInput } from '@designkit/designkit/react';

function MyForm() {
  const [name, setName] = useState('');

  return (
    <SlInput 
      label="Name" 
      value={name} 
      onInput={e => setName(e.target.value)} 
    />
  );
}
``` 