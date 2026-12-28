# IAStartScreen

Acts as the central hub for the IhreApotheken experience, giving users quick access to:
  * Pharmacy details
  * Search and filter products
  * Scan prescriptions
  * Recent orders
  * Cart
  * Product recommendations


## Overview
- Module: `IAIntegrations`
- Dependencies:
  - Pharmacy Identifier: from the prerequisites flow.
  - `IAPharmacy` (Optional): Tapping pharmacy header opens the pharmacy details screen.
  - `IAOverTheCounter`: 
    - Search bar
    - Product grids, including your own [custom product grid](#custom-product-grid)
  - `IAOrdering` (Optional): 
    - Express delivery section
    - Recent orders section
    - Cart button for navigating to the cart.
  - `IAPrescription` (Optional): Ability to add prescriptions and electronic prescriptions directly from the start screen.
  - `IACardLink` (Optional): Ability to scan physical electronic cards directly from the start screen.
  - `IAIntegrations` (Optional):
    - Appointment booking section

## Signature
```swift
public init()
```

## Example

`IAStartScreen` inside a SwiftUI TabView.

```swift
import IACore
...
TabView {
    IAStartScreen()
        .tabItem { Text("Home") }
}
```

## Custom product grid
You can recommend your own products on the start screen. The grid is shown above "Aktuelle Angebote" and has the same "Mehr laden" and "Alle ansehen" actions as the other product grids there.

```swift
import IACore
...
try IASDK.overTheCounter.setStartScreenCustomProductGrid(
    IACustomProductGrid(title: "Empfohlene Produkte", pzns: ["03464237", "00958281"])
)
```

- Requires the `IAOverTheCounter` module. Call it after the modules are registered, otherwise `IASDK.overTheCounter` throws an error.
- Products are shown in the order of the given PZNs. Blank PZNs are ignored, and the grid is shown only if at least one PZN is not blank.
- Product details (e.g. price and availability) always come from the user's selected pharmacy.
- The grid is kept in memory only, it is not remembered after the app is restarted.
- You can set it at any time, e.g. once the PZNs have loaded from your backend. If the start screen is already open, it updates.
- Pass `nil` to remove the grid.

> [!NOTE]
> Read [Presentation](./../Presentation.md) in order to understand how IA SDK screens can be presented in your app.  
