---
layout: docs
title: React
description: Learn how to use DesignKit in your React apps.
---

# Using DesignKit with React

DesignKit is built with standard web components, which can be used in React applications with ease. This page offers guidance for React developers who are using DesignKit components.

## Installation

Follow the [installation instructions](/getting-started/installation) to add DesignKit to your React project.

## Usage

React and Web Components work well together, but there are a few things you need to know to use DesignKit components in your React apps.

### Props vs. Attributes

In React, props are passed like this:

```jsx
// This is a string
<MyComponent message="Hello" />

// This is a number
<MyComponent count={42} />

// This is a boolean
<MyComponent enabled={true} />

// This is an object
<MyComponent person={{ name: 'Al' }} />

// This is an array
<MyComponent items={['a', 'b', 'c']} />
```

When React renders a custom element, it will set properties on the element for each prop you specify. However, Web Components typically use attributes for configuration, not properties. While Shoelace exposes both properties and attributes for maximum compatibility, using attributes is recommended for React integration.

Additionally, be aware of these important differences:

1. **Case Sensitivity**: HTML attributes are case-insensitive, so React converts them to lowercase. This means attributes like `chartStyle` become `chartstyle`. To address this, DesignKit offers lowercase equivalents of all its attributes.

2. **Boolean Attributes**: For boolean attributes, include them only when they're `true`:

   ```jsx
   // Don't do this ❌
   <sl-switch checked={false} />
   
   // Do this instead ✅
   <sl-switch />
   
   // And this for true values ✅
   <sl-switch checked />
   ```

### Event Handling

React uses a synthetic event system that doesn't recognize custom events emitted by Web Components. To listen to DesignKit component events, you'll need to:

1. Add the event listener after the component mounts
2. Remove it before the component unmounts

Here's an example of handling the `sl-change` event from an `<sl-checkbox>`:

```jsx
import { useEffect, useRef } from 'react';

function MyComponent() {
  const checkbox = useRef(null);
  
  // Add the event listener when the component mounts
  useEffect(() => {
    const checkboxElement = checkbox.current;
    
    // Function to handle the event
    const handleChange = event => {
      console.log(event.target.checked ? 'checked' : 'not checked');
    };
    
    // Add the event listener
    checkboxElement.addEventListener('sl-change', handleChange);
    
    // Clean up the event listener when the component unmounts
    return () => {
      checkboxElement.removeEventListener('sl-change', handleChange);
    };
  }, []);
  
  return <sl-checkbox ref={checkbox}>Check me</sl-checkbox>;
}
```

### Forwarding Refs

DesignKit components expose methods that can be called to trigger various behaviors, such as `show()` and `hide()` for modals. To access these methods in React, you'll need to create a ref and forward it to the component.

```jsx
import { useRef } from 'react';

function MyComponent() {
  const dialog = useRef(null);
  
  const handleClick = () => {
    dialog.current.show();
  };
  
  return (
    <>
      <sl-button onClick={handleClick}>Open Dialog</sl-button>
      
      <sl-dialog ref={dialog} label="Dialog">
        This is an example of a dialog.
      </sl-dialog>
    </>
  );
}
```

### Using the DesignKit React Wrapper

For a more React-friendly experience, we recommend using the `@shoelace-style/react` package, which wraps Shoelace components and provides a more React-like API.

```bash
npm install @shoelace-style/react
```

With this wrapper, you can use DesignKit components with a more familiar React syntax:

```jsx
import { SlButton, SlDialog } from '@shoelace-style/react';
import { useState } from 'react';

function MyComponent() {
  const [open, setOpen] = useState(false);
  
  return (
    <>
      <SlButton onClick={() => setOpen(true)}>Open Dialog</SlButton>
      
      <SlDialog label="Dialog" open={open} onSlAfterHide={() => setOpen(false)}>
        This is an example of a dialog.
        <SlButton slot="footer" variant="primary" onClick={() => setOpen(false)}>
          Close
        </SlButton>
      </SlDialog>
    </>
  );
}
```

Note that event names are prefixed with `onSl` to avoid conflicts with native React events.

## Example: Creating a Form with DesignKit Components

Here's a complete example of a login form using DesignKit components in React:

```jsx
import { useState } from 'react';
import { SlButton, SlInput } from '@shoelace-style/react';

function LoginForm() {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  
  const handleSubmit = (event) => {
    event.preventDefault();
    alert(`Logged in with email: ${email}`);
  };
  
  return (
    <form onSubmit={handleSubmit} className="p-4 max-w-md mx-auto">
      <div className="mb-4">
        <SlInput
          label="Email"
          type="email"
          required
          value={email}
          onSlInput={(e) => setEmail(e.target.value)}
          className="w-full"
        />
      </div>
      
      <div className="mb-4">
        <SlInput
          label="Password"
          type="password"
          required
          value={password}
          onSlInput={(e) => setPassword(e.target.value)}
          className="w-full"
          togglePassword
        />
      </div>
      
      <SlButton type="submit" variant="primary" className="w-full">
        Sign In
      </SlButton>
    </form>
  );
}

export default LoginForm;
```

## Additional Resources

- [DesignKit GitHub Repository](https://github.com/designkit/designkit)
- [React Documentation](https://reactjs.org/docs/getting-started.html)
