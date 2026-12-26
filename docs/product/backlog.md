# Product Backlog

> Status: initial draft. Stories below are candidates derived from the current MVP notes in `docs/architecture/c4.md`; none are accepted yet. Core guest-purchase stories are High priority; optional account stories are Medium priority. Catalog browsing is scoped to basic browsing; search, filtering, and sorting are out of the initial MVP.

## Initial customer journey: guest purchase without payment

### Catalog

#### CAT-001 — Browse the product catalog

**Status:** Draft · **Priority:** High

As a shopper, I want to browse the available product catalog so that I can find something to buy.

**Acceptance criteria**

- Given the catalog contains products, when I open it, then each product entry shows an image, name, and price, and I can select an entry to view its details.
- The initial MVP catalog contains four distinct products, including available and unavailable products.
- Given a product is out of stock, then it remains in the catalog and is labeled `Unavailable`.
- Given the catalog contains no products, when I open it, then I see a message that there are no products.

**Out of scope**

- Search, filtering, sorting, and pagination in the initial catalog.
- Managing or importing products through an admin interface.

**Open:** None for this story.

#### CAT-002 — View a product

**Status:** Draft · **Priority:** High

As a shopper, I want to view a product's information so that I can decide whether to add it to my cart.

**Acceptance criteria**

- Given a product is listed in the catalog, when I select it, then its detail view shows an image, name, price, description, and availability.
- Given a product is unavailable, then I can still view its details and its `Add to Cart` control is disabled.
- Given a product cannot be found, when I open its detail view, then I see a clear not-found state.
- The not-found state includes a link back to the catalog.

**Out of scope**

- Adding products to the cart, covered by CART-001.
- Editing product information or managing stock from the detail view.

**Open:** None for this story.

### Cart

#### CART-001 — Add a product to a guest cart

**Status:** Draft · **Priority:** High

As a guest shopper, I want to add a product to my cart so that I can collect items before placing an order.

**Acceptance criteria**

- Given a product is available in the catalog, when I add it to my cart, then it appears in my cart.
- Given a product is unavailable, then its detail view shows `Unavailable` and its `Add to Cart` control is disabled.
- Given a product is already in my cart, when I add it again, then its existing quantity increases by one instead of creating another cart line.
- I can use the cart without creating or signing in to an account.
- Given I have a guest cart, when I close and reopen the same browser and return before the cart expires, then I can access that cart again.
- Given there has been no cart change for seven days, then the guest cart expires.
- Given I sign in while a guest cart and an account cart both exist, then their items are merged and quantities for matching products are combined.

**Out of scope**

- Reviewing, changing, or removing cart items, covered by CART-002.
- Submitting an order, covered by ORD-001.

**Open:** None for this story. Redis durability remains an architecture decision.

#### CART-002 — Review and change my cart

**Status:** Draft · **Priority:** High

As a shopper, I want to review, update, and remove cart items so that my order contains the products and quantities I intend to buy.

**Acceptance criteria**

- Given my cart contains products, when I view it, then I see each product's name, quantity, unit price, and line subtotal, along with the cart subtotal.
- I can change an item's quantity to a whole number of at least one, or remove the item using a separate remove action.
- When I change a quantity or remove an item, the cart contents and displayed totals update immediately.
- When a product's catalog price changes after I add it, the cart shows the current price and notifies me about the change.
- Given a product in my cart becomes unavailable, the cart marks it unavailable and I cannot proceed to checkout until I remove it.
- Given I remove the last item, then I see an empty-cart message and a link back to the catalog.

**Out of scope**

- Placing an order or reserving stock, covered by ORD-001.
- Storing final order price snapshots, covered by ORD-001.

**Open:** None for this story. Order price snapshots are covered by ORD-001.

### Orders

#### ORD-001 — Place an order as a guest

**Status:** Draft · **Priority:** High

As a guest shopper, I want to submit my cart as an order without paying online so that I can complete a purchase without creating an account.

**Acceptance criteria**

- Given my cart contains available products, when I submit it with my full name, email, phone number, and delivery address, then one order is created.
- Checkout does not require an account or payment.
- If required information is invalid or missing, I am told what to correct and no order is created.
- The order stores a snapshot of each product's name, quantity, and current unit price at the time the order is placed.
- A newly created order has the status `placed`.
- Given I retry the same checkout submission, then I receive the result for the existing order and no duplicate order is created.
- Given only one unit remains and two shoppers try to order it at the same time, then only one shopper can place an order containing that unit; the other is told it is unavailable.
- Given Catalog has reserved stock but the order cannot be saved in SQL Server, then the reservation is released, my cart remains available, and I can retry.

**Out of scope**

- Online payment and shipping integrations.
- The confirmation screen, covered by ORD-002.

**Open:** None for this story.

#### ORD-002 — Receive an order confirmation

**Status:** Draft · **Priority:** High

As a shopper, I want confirmation after my order is accepted so that I know it was placed successfully.

**Acceptance criteria**

- Given an order is created successfully, then I see an on-screen confirmation with an order reference, the ordered items and quantities, the total, and the delivery address.
- Given order creation fails, then I see a clear error, no success confirmation, and my cart remains available so I can retry.

**Out of scope**

- Email confirmation and customer order history.
- Creating an order, covered by ORD-001.

**Open:** None for this story. Email confirmation is outside the current MVP scope.

### Authentication (optional for shopping)

#### AUTH-001 — Create an optional customer account

**Status:** Draft · **Priority:** Medium

As a customer, I want to create an optional account so that I can shop while signed in.

**Acceptance criteria**

- A customer can register with a full name, email address, and password.
- Email verification is not required for the MVP.
- After successful registration, the customer is signed in automatically.
- Account creation is optional; browsing, cart use, and guest checkout remain available without an account.

**Out of scope**

- Email verification and password recovery.
- Signing in to an existing account, covered by AUTH-002.

**Open:** Registration validation rules.

#### AUTH-002 — Sign in to an optional account

**Status:** Draft · **Priority:** Medium

As a registered customer, I want to sign in so that I can use the account features selected for the MVP.

**Acceptance criteria**

- A registered customer can sign in using their email address and password.
- If the email or password is incorrect, the customer sees a general error and remains signed out.
- After successful sign-in, the session remains active across browser restarts until the customer signs out or has had no activity for seven days.
- The customer can sign out; after signing out, the session is no longer valid.
- If the customer has a guest cart, signing in merges it into the account cart as defined in CART-001.
- Signing in is never required to browse or place a guest order.

**Out of scope**

- Registering a new account, covered by AUTH-001.
- Password recovery and customer order history.

**Open:** Session implementation.

## Cross-module decisions to refine

- Catalog uses its own SQL Server database to practice transactions and isolation levels. The reservation isolation level and recovery behavior remain to be decided. Catalog import mechanism and update behavior. The initial four-product CC0 seed and its current fields are documented in `services/catalog/data/products.json`.
- Redis durability for guest-cart data.
- Registration validation and session implementation.
- API contract and how the frontend communicates with the services.

## Deferred from the MVP

- Payment integration.
- Admin panel and admin role.
- Shipping integrations; delivery information remains to be scoped if products are physical.
- Customer order history.
- Password recovery.
