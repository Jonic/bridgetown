import { preventTurboFouce, setBasePath } from "@awesome.me/webawesome/dist/webawesome.js"

// Set the Web Awesome base assets path
// https://webawesome.com/docs/#setting-the-base-path
setBasePath("/webawesome-assets")

// Turbo "Flash of Undefined Custom Element" protection
// https://webawesome.com/docs/utilities/fouce
//
// If you're using Turbo to serve a multi-page application (MPA) as a single page
// application (SPA), you might notice FOUCE when navigating from page to page.
// This is because Turbo renders the new page's content before the autoloader has
// a change to register new components.
//
// The following function acts as a middleware to ensure components are registered
// before the page shows, eliminating FOUCE for page-to-page navigation with Turbo.
//
// If you do not use Turbo you can safely remove this utility function call, and its import above.
preventTurboFouce();

// Example Web Awesome components. Mix 'n' match however you like!
//
// Web Awesome does not a provide a single import with all Web Awesome components.
// Instead, you must "cherry pick" the components you want to use.
//
// See https://webawesome.com/docs/components/ for more
import "@awesome.me/webawesome/dist/components/button/button.js"
import "@awesome.me/webawesome/dist/components/icon/icon.js"
import "@awesome.me/webawesome/dist/components/spinner/spinner.js"
