# Cafe Pre-Order & Loyalty App

INFO 4335 Mobile Application Development, Final Group Project (Sem 1, 2026/2027)

## 1. Group Members

| Name | Matric No. | Role |
|---|---|---|
| Hariz Imran Bin Muhammad Hanafis | 2316687 | Team lead: app foundation, authentication, admin dashboard |
| Muhammad Waqiuddin Aqhar Bin Mohd Yatim | 2314937 | Menu: browsing, categories, admin menu management, image upload |
| Muhammad Nabil Hamizan Bin Maruwan | 2318323 | Cart and orders: checkout, order history, staff order queue |
| Ashraf Faqihi Bin Ahmad Fakhruddin | 2314689 | Loyalty and notifications: stamp card, rewards, "order ready" push |

### Task Division

| Member | Folder owned | Responsibilities | Firebase services |
|---|---|---|---|
| Hariz Imran | `lib/core/`, `lib/features/auth/`, `lib/features/home/`, `lib/features/dashboard/` | Theme, named routes, Provider setup, login, register, logout, user roles, bottom navigation, admin dashboard (today's orders, revenue, status counts, top items) | Authentication, Firestore |
| Muhammad Waqiuddin | `lib/features/menu/` | Menu list and categories, item details, admin add/edit/delete, image upload | Firestore, Storage |
| Muhammad Nabil | `lib/features/cart_orders/` | Cart, checkout, order placement, order history, staff order queue (mark orders ready or completed) | Firestore |
| Ashraf Faqihi | `lib/features/loyalty_notifications/`, `functions/` | Stamp card and rewards, saving each device's FCM token, Cloud Function that sends the "order ready" push notification | Firestore, Cloud Messaging, Cloud Functions |

## 2. Project Title

**Cafe Pre-Order & Loyalty App**, a mobile app for ordering from a cafe ahead of time, collecting loyalty stamps, and giving cafe staff a simple view of the day's business.

## 3. Introduction

**Problem.** Cafes near campuses are busiest between classes, when students have only a short break. Ordering at the counter means long queues and rushed orders, so students either wait through their break or skip the cafe. The cafe itself sees the rush but has no record of what sold when, which makes it hard to prepare for the next one.

**Motivation.** A pre-order app lets students choose and customise their drink during class, then collect it when it is ready, so a short break is spent on more meaningful things than queuing. For the cafe, every order becomes a clear digital record, which minimises mistakes at the counter. A stamp card built into the app rewards students who come back, and a simple dashboard shows the owner today's orders, revenue and best-selling items. As a result, the cafe can prepare for the next rush instead of guessing.

**Relevance.** The app falls under the Business / F&B domain in the course guide. It brings together what INFO 4335 teaches: Flutter widgets, forms and named routes, Provider for state management, and Firebase Authentication, Cloud Firestore, Storage and Cloud Messaging. It is also Shariah-compliant, with halal-only content and no advertising, and it divides naturally into four modules so that each team member owns a real part of the work.

## 4. Objectives

1. Let a user register, log in and log out securely using Firebase Authentication.
2. Display the cafe menu by category, loaded from Cloud Firestore, with item images from Firebase Storage.
3. Let a user add items to a cart, change quantities, and place an order in under 5 taps from the menu.
4. Store every order in Firestore and show the user's order history with its status.
5. Give a loyalty stamp for each completed order, and show progress towards a free drink.
6. Notify the user when an order is ready, using Firebase Cloud Messaging.
7. Let an admin add, edit and remove menu items.
8. Show cafe staff today's order count, today's revenue, orders by status and the top three items on an admin dashboard.

## 5. Target Users

- **Primary:** Cafe customers (students and working adults) who want to order ahead.
- **Secondary:** Cafe staff or owner, who manage the menu, update order status and view the dashboard.

## 6. Features & Functionalities

| Module | Features | Main UI components |
|---|---|---|
| Authentication | Email/password register, login, logout, form validation, persistent session, user role (customer or admin) | `Form`, `TextFormField`, `FilledButton` |
| Menu | Category list, item grid, item details, admin add/edit/delete, image upload | `GridView`, `ListView`, `Card`, `image_picker` |
| Cart & Orders | Add/remove items, quantity, total, place order, order history | `ListView.builder`, `ListTile` |
| Loyalty & Notifications | Stamp card, reward status, push notification | `GridView`, `Chip`, FCM |
| Admin Dashboard | Today's orders and revenue, counts by status, top three items (admin only) | `GridView` of stat cards, `ListView` |
| Home | Bottom navigation between modules (Dashboard tab shown to admins only) | `NavigationBar`, `IndexedStack` |

## 7. UI Mock-up

Mock-ups of the key screens are in `docs/mockups/`.

| Screen | File |
|---|---|
| Login | `docs/mockups/login.png` |
| Register | `docs/mockups/register.png` |
| Menu | `docs/mockups/menu.png` |
| Cart | `docs/mockups/cart.png` |
| Order history | `docs/mockups/orders.png` |
| Loyalty | `docs/mockups/loyalty.png` |
| Admin dashboard | `docs/mockups/dashboard.png` |

## 8. Architecture / Technical Design

**Framework:** Flutter (Dart). **State management:** Provider (`ChangeNotifier`). **Navigation:** named routes.

```
lib/
├── main.dart                     App entry, Firebase init, AuthGate
├── firebase_options.dart         Generated by FlutterFire
├── core/                         Shared theme, routes
└── features/
    ├── auth/                     auth_provider, login_screen, register_screen
    ├── home/                     home_screen (bottom navigation)
    ├── menu/                     menu screens and provider
    ├── cart_orders/              cart and order screens and providers
    ├── loyalty_notifications/    loyalty screen, notification service
    └── dashboard/                dashboard_provider, dashboard_screen (admin only)
```

**Pattern.** Each feature has screens (UI) and a provider (logic and state). Screens read state with `context.watch` and call methods with `context.read`. An `AuthGate` listens to `FirebaseAuth.authStateChanges()` and shows either the login or home screen.

**Dashboard.** `DashboardProvider` queries the `orders` collection for orders created today, then counts them, sums revenue, groups by status and ranks items by quantity in Dart.

**Packages.** `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage`, `firebase_messaging`, `provider`, `image_picker`, `intl`, `google_fonts`, `cached_network_image`.

## 9. Data Model

```mermaid
erDiagram
    USERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    MENU_ITEMS ||--o{ ORDER_ITEMS : "ordered as"
    USERS {
        string uid PK
        string email
        string role
        int stamps
        timestamp createdAt
    }
    MENU_ITEMS {
        string itemId PK
        string name
        string category
        double price
        string imageUrl
        bool available
    }
    ORDERS {
        string orderId PK
        string userId FK
        double total
        string status
        timestamp createdAt
    }
    ORDER_ITEMS {
        string itemId FK
        string name
        int quantity
        double unitPrice
    }
```

**Firestore collections:** `users/{uid}`, `menu/{itemId}`, `orders/{orderId}`. Order items are stored as an array inside each order document.

**Order document (shared contract between the Cart & Orders module and the Dashboard):**

| Field | Type | Notes |
|---|---|---|
| `userId` | string | Firebase Auth uid of the customer |
| `items` | array of maps | Each map: `itemId`, `name`, `quantity`, `unitPrice` |
| `total` | number | Sum of quantity × unitPrice |
| `status` | string | One of `pending`, `ready`, `completed` |
| `createdAt` | timestamp | Set with `FieldValue.serverTimestamp()` |

## 10. Flowchart

```mermaid
flowchart TD
    A[App starts] --> B{Logged in?}
    B -- No --> C[Login screen]
    C --> D[Register screen]
    D --> E[Home]
    C --> E
    B -- Yes --> E
    E --> F[Menu]
    F --> G[Add to cart]
    G --> H[Cart]
    H --> I[Place order]
    I --> J[Order history]
    I --> K[Loyalty stamp added]
    I --> L[Notification: order ready]
    E --> N{Role is admin?}
    N -- Yes --> O[Dashboard: orders, revenue, status, top items]
    E --> M[Logout]
    M --> C
```

## 11. References

- Flutter documentation: https://docs.flutter.dev
- Firebase documentation: https://firebase.google.com/docs
- FlutterFire: https://firebase.flutter.dev
- pub.dev: https://pub.dev
- Flutter state management options: https://docs.flutter.dev/data-and-backend/state-mgmt/options
- Material Design 3: https://m3.material.io
- GitHub Markdown guide: https://docs.github.com/en/get-started/writing-on-github