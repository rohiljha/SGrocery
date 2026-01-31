# GrossMart - Modern Grocery Shopping App

A production-ready Flutter mobile application for grocery shopping, similar to JioMart, Instamart, and BigBasket.

## Features

### ✅ Authentication
- Login screen with email input
- Mock OTP functionality
- Local user storage

### ✅ Home Screen
- GrossMart branding with logo
- Search bar for products
- Location selector
- Auto-playing banner carousel
- Category grid with icons
- Featured products section
- Discount products section
- Bottom navigation (Home, Categories, Cart, Profile)

### ✅ Products
- 12+ high-quality grocery products with real images
- Categories: Vegetables, Fruits, Dairy, Bakery, Staples, Snacks, Beverages
- Product details: name, price, discount, rating, weight, images

### ✅ Product Listing
- Grid view of products
- Product cards with:
  - High-quality network images
  - Discount badges
  - Price display
  - Add to cart functionality
  - Quantity selector

### ✅ Product Detail Screen
- Hero animation for images
- Large product image
- Product name and rating
- Price with discount
- Weight information
- Detailed description
- Add to cart / Quantity selector

### ✅ Cart Management
- View all cart items
- Increase/decrease quantity
- Remove items
- Subtotal calculation
- **Smart Delivery Calculation:**
  - FREE delivery for ≤ 3 km
  - ₹30 base + ₹5/extra km for > 3 km
- Total amount display
- Empty cart illustration

### ✅ Checkout Flow
- Delivery address input
- Distance slider (1-10 km)
- Real-time delivery charge calculation
- Payment options:
  - UPI
  - Credit/Debit Card
  - Cash on Delivery
- Order summary with breakdown
- Place order functionality

### ✅ Order Success
- Animated success screen
- Elastic scale animation
- Order confirmation message
- Continue shopping button
- Auto cart clear

### ✅ Profile Screen
- User information display
- Menu options:
  - My Orders
  - Saved Addresses
  - Wishlist
  - Notifications
  - Help & Support
  - About GrossMart
- Logout functionality

## Technical Details

### Architecture
- **Clean Architecture** with proper separation of concerns
- Folder structure:
  ```
  lib/
    main.dart
    models/
      product.dart
      cart_item.dart
    screens/
      auth/
      home/
      categories/
      product/
      cart/
      checkout/
      profile/
    widgets/
      banner_carousel.dart
      category_grid.dart
      product_card.dart
    data/
      app_data.dart
  ```

### State Management
- Stateful widgets for UI updates
- Centralized data management in `AppData` class
- Real-time cart updates across screens

### UI/UX Features
- **Material 3 Design**
- **Green Theme** (#22C55E)
- Rounded cards with shadows
- Hero animations for product images
- Smooth page transitions
- Loading indicators
- Empty state illustrations
- Pull-to-refresh on home screen
- Responsive grid layouts

### Delivery Calculation Logic
```dart
double calculateDelivery(double distance) {
  if (distance <= 3) return 0;
  return 30 + ((distance - 3).ceil() * 5);
}
```

**Examples:**
- 2.5 km → ₹0 (FREE)
- 3.0 km → ₹0 (FREE)
- 4.0 km → ₹35
- 5.0 km → ₹40
- 7.5 km → ₹55

## Setup Instructions

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / Xcode (for emulators)
- VS Code (recommended)

### Installation

1. **Extract/Clone the project**
   ```bash
   cd grossmart
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Running on Specific Device
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device_id>
```

## Project Structure

```
grossmart/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── models/
│   │   ├── product.dart                   # Product model
│   │   └── cart_item.dart                 # Cart item model
│   ├── screens/
│   │   ├── auth/
│   │   │   └── login_screen.dart          # Login with email/OTP
│   │   ├── home/
│   │   │   └── home_screen.dart           # Main home screen
│   │   ├── categories/
│   │   │   └── categories_screen.dart     # Category listing
│   │   ├── product/
│   │   │   └── product_detail_screen.dart # Product details
│   │   ├── cart/
│   │   │   └── cart_screen.dart           # Shopping cart
│   │   ├── checkout/
│   │   │   ├── checkout_screen.dart       # Checkout flow
│   │   │   └── order_success_screen.dart  # Success animation
│   │   └── profile/
│   │       └── profile_screen.dart        # User profile
│   ├── widgets/
│   │   ├── banner_carousel.dart           # Auto-playing banners
│   │   ├── category_grid.dart             # Category icons grid
│   │   └── product_card.dart              # Product card component
│   └── data/
│       └── app_data.dart                  # Centralized data management
├── pubspec.yaml                            # Dependencies
└── README.md                               # This file
```

## Key Features Implementation

### 1. Banner Carousel
- Auto-plays every 3 seconds
- Smooth transitions
- Page indicators
- Gradient backgrounds

### 2. Category Navigation
- Horizontal scrollable grid
- Color-coded icons
- Bottom sheet with products
- Direct product navigation

### 3. Cart Management
- Real-time updates
- Persistent across screens
- Quantity controls
- Item removal

### 4. Smart Delivery
- Distance-based calculation
- Visual feedback (slider)
- FREE delivery indicator
- Breakdown display

### 5. Product Images
- Network images with error handling
- BoxFit.cover for proper sizing
- Lazy loading
- Hero animations

## Customization

### Change Primary Color
In `main.dart`, modify:
```dart
seedColor: const Color(0xFF22C55E),  // Your color here
```

### Add More Products
In `data/app_data.dart`, add to the `products` list:
```dart
Product(
  id: 'unique_id',
  name: 'Product Name',
  category: 'Category',
  price: 99.99,
  originalPrice: 129.99,
  discount: 23,
  imageUrl: 'https://...',
  weight: '1 kg',
  rating: 4.5,
),
```

### Modify Delivery Charges
In `data/app_data.dart`, update:
```dart
static double calculateDelivery(double distance) {
  if (distance <= 3) return 0;
  return 30 + ((distance - 3).ceil() * 5);  // Adjust formula
}
```

## Future Enhancements (Optional)

- Firebase Authentication
- Firestore database for products
- Google Maps distance API
- Razorpay payment integration
- Order history
- Push notifications
- Admin panel
- Product search
- Filters and sorting
- User reviews

## Notes

- All images are loaded from network URLs
- No backend required for basic functionality
- Cart and user data stored locally
- Mock authentication for demo purposes
- Production-ready UI/UX design

## License

This project is created for educational purposes.

---

**GrossMart** - Fresh groceries at your doorstep! 🛒🥬🍎