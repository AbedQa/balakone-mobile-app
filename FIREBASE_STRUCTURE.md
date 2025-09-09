# Firebase Database Structure

## New User-Centric Structure

The Firebase Realtime Database now follows a user-centric structure where all user data is organized under individual user nodes:

```
Firebase Realtime Database
├── categories/                    # Global product categories (read-only)
│   ├── categoryId1/
│   │   ├── name: "Electronics"
│   │   ├── image: "electronics.jpg"
│   │   └── description: "Electronic devices"
│   └── categoryId2/
│       ├── name: "Clothing"
│       ├── image: "clothing.jpg"
│       └── description: "Fashion items"
│
├── products/                      # Global products (read-only)
│   ├── productId1/
│   │   ├── name: "iPhone 15"
│   │   ├── price: 999.99
│   │   ├── categoryId: "categoryId1"
│   │   ├── images: ["image1.jpg", "image2.jpg"]
│   │   ├── description: "Latest iPhone"
│   │   ├── rating: 4.5
│   │   ├── reviewCount: 128
│   │   └── reviews/               # Product reviews
│   │       ├── reviewId1/
│   │       │   ├── id: "reviewId1"
│   │       │   ├── productId: "productId1"
│   │       │   ├── userId: "userId1"
│   │       │   ├── userName: "John Doe"
│   │       │   ├── userPhotoUrl: "photo.jpg"
│   │       │   ├── rating: 5
│   │       │   ├── title: "Great phone!"
│   │       │   ├── comment: "Love this phone..."
│   │       │   ├── createdAt: "2024-01-15T10:30:00Z"
│   │       │   ├── updatedAt: "2024-01-15T10:30:00Z"
│   │       │   ├── images: ["review1.jpg"]
│   │       │   └── isVerified: true
│   │       └── reviewId2/
│   │           └── ... (similar structure)
│   └── productId2/
│       ├── name: "T-Shirt"
│       ├── price: 29.99
│       ├── categoryId: "categoryId2"
│       ├── description: "Cotton t-shirt"
│       ├── rating: 4.2
│       ├── reviewCount: 45
│       └── reviews/
│           └── ... (similar structure)
│
└── users/                         # User-specific data
    ├── userId1/                   # Individual user node
    │   ├── profile/               # User profile data
    │   │   ├── firstName: "John"
    │   │   ├── lastName: "Doe"
    │   │   ├── phone: "+1234567890"
    │   │   ├── dateOfBirth: "1990-01-01"
    │   │   └── preferences: {...}
    │   │
    │   ├── addresses/             # User addresses
    │   │   ├── addressId1/
    │   │   │   ├── title: "Home"
    │   │   │   ├── fullName: "John Doe"
    │   │   │   ├── phoneNumber: "+1234567890"
    │   │   │   ├── addressLine1: "123 Main St"
    │   │   │   ├── city: "New York"
    │   │   │   ├── state: "NY"
    │   │   │   ├── postalCode: "10001"
    │   │   │   ├── country: "USA"
    │   │   │   ├── isDefault: true
    │   │   │   └── instructions: "Leave at door"
    │   │   └── addressId2/
    │   │       ├── title: "Work"
    │   │       └── ... (similar structure)
    │   │
    │   ├── cart/                  # User shopping cart
    │   │   ├── productId1: 2      # Product ID: Quantity
    │   │   ├── productId2: 1
    │   │   └── productId3: 3
    │   │
    │   ├── favorites/             # User wishlist/favorites
    │   │   ├── productId1: true   # Product ID: isFavorite
    │   │   ├── productId2: true
    │   │   └── productId3: false
    │   │
    │   ├── orders/                # User order history
    │   │   ├── orderId1/
    │   │   │   ├── id: "orderId1"
    │   │   │   ├── status: "delivered"
    │   │   │   ├── total: 129.98
    │   │   │   ├── items: [...]
    │   │   │   ├── shippingAddress: {...}
    │   │   │   ├── paymentMethod: {...}
    │   │   │   ├── createdAt: "2024-01-15T10:30:00Z"
    │   │   │   └── deliveredAt: "2024-01-17T14:20:00Z"
    │   │   └── orderId2/
    │   │       ├── id: "orderId2"
    │   │       ├── status: "processing"
    │   │       └── ... (similar structure)
    │   │
    │   └── reviews/               # User reviews
    │       ├── reviewId1/
    │       │   ├── id: "reviewId1"
    │       │   ├── productId: "productId1"
    │       │   ├── userId: "userId1"
    │       │   ├── userName: "John Doe"
    │       │   ├── userPhotoUrl: "photo.jpg"
    │       │   ├── rating: 5
    │       │   ├── title: "Great product!"
    │       │   ├── comment: "Really love this..."
    │       │   ├── createdAt: "2024-01-15T10:30:00Z"
    │       │   ├── updatedAt: "2024-01-15T10:30:00Z"
    │       │   ├── images: ["review1.jpg"]
    │       │   └── isVerified: true
    │       └── reviewId2/
    │           └── ... (similar structure)
    │
    └── userId2/                   # Another user
        ├── profile/
        ├── addresses/
        ├── cart/
        ├── favorites/
        └── orders/
```

## Key Benefits of This Structure

### 1. **User Data Isolation**
- Each user's data is completely isolated under their unique user ID
- No data leakage between users
- Easy to implement user-specific security rules

### 2. **Scalable Organization**
- Easy to add new user data types (e.g., reviews, notifications, settings)
- Clear separation between global data (products/categories) and user data
- Efficient querying for user-specific operations

### 3. **Security & Privacy**
- Firebase security rules can easily restrict access to user data
- Users can only access their own data
- Admin can access all data for management purposes

### 4. **Performance Optimization**
- User-specific queries are faster (smaller data sets)
- Real-time listeners can be scoped to specific user data
- Reduced bandwidth usage for user operations

## Database Operations

### User Profile Management
```dart
// Update user profile
await firebaseProvider.updateUserProfileData({
  'firstName': 'John',
  'lastName': 'Doe',
  'phone': '+1234567890',
  'dateOfBirth': '1990-01-01'
});

// Get user profile
final profile = await firebaseProvider.getUserProfileData();
```

### Address Management
```dart
// Add address
await firebaseProvider.addAddress(address);

// Get user addresses
final addresses = await firebaseProvider.getUserAddresses();

// Update address
await firebaseProvider.updateAddress(updatedAddress);

// Delete address
await firebaseProvider.deleteAddress(addressId);
```

### Cart Operations
```dart
// Add to cart
await firebaseProvider.addToCart(productId, quantity);

// Get user cart
final cart = await firebaseProvider.getUserCart();

// Remove from cart
await firebaseProvider.removeFromCart(productId);
```

### Favorites/Wishlist
```dart
// Toggle favorite
await firebaseProvider.toggleFavorite(productId, true);

// Get user favorites
final favorites = await firebaseProvider.getUserFavorites();
```

### Orders Management
```dart
// Add order
await firebaseProvider.addOrder({
  'items': [...],
  'total': 129.98,
  'status': 'pending',
  'shippingAddress': {...},
  'paymentMethod': {...}
});

// Get user orders
final orders = await firebaseProvider.getUserOrders();

// Update order status
await firebaseProvider.updateOrderStatus(orderId, 'shipped');
```

### Reviews Management
```dart
// Add review
await firebaseProvider.addReview(Review(
  id: '',
  productId: 'productId',
  userId: 'userId',
  userName: 'John Doe',
  rating: 5,
  title: 'Great product!',
  comment: 'Really love this product...',
  createdAt: DateTime.now(),
  isVerified: true,
));

// Get product reviews
final reviews = await firebaseProvider.getProductReviews(productId);

// Get user reviews
final userReviews = await firebaseProvider.getUserReviews();

// Update review
await firebaseProvider.updateReview(reviewId, updatedReview);

// Delete review
await firebaseProvider.deleteReview(reviewId, productId);
```

## Firebase Security Rules Example

```json
{
  "rules": {
    "categories": {
      ".read": true,
      ".write": false
    },
    "products": {
      ".read": true,
      ".write": false
    },
    "users": {
      "$userId": {
        ".read": "$userId === auth.uid",
        ".write": "$userId === auth.uid",
        "profile": {
          ".read": "$userId === auth.uid",
          ".write": "$userId === auth.uid"
        },
        "addresses": {
          ".read": "$userId === auth.uid",
          ".write": "$userId === auth.uid"
        },
        "cart": {
          ".read": "$userId === auth.uid",
          ".write": "$userId === auth.uid"
        },
        "favorites": {
          ".read": "$userId === auth.uid",
          ".write": "$userId === auth.uid"
        },
        "orders": {
          ".read": "$userId === auth.uid",
          ".write": "$userId === auth.uid"
        }
      }
    }
  }
}
```

This structure provides a clean, scalable, and secure foundation for the e-commerce app with proper user data isolation and efficient operations.
