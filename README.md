# 🛒 E-Commerce Store App (Flutter)

A modern **E-Commerce mobile application** built using **Flutter**, featuring Firebase authentication, dynamic product loading via JSON parsing, state management with Provider, and a smooth, responsive UI.

---

## 📱 Features

* 🔐 **Firebase Authentication**
  Secure login & signup with email/password

* 🧾 **Product Listing & Details**
  Products loaded dynamically using JSON parsing

* 🛍️ **Cart Functionality**
  Add/remove products, quantity handling, cart badge indicator

* 🔎 **Search Screen**
  Search products by name in real time

* 🧠 **State Management**
  Provider used for authentication, cart, and app state

* 🖼️ **Optimized Images**
  CachedNetworkImage for faster loading and caching

* 🎨 **Clean UI**
  Built with Material UI and VelocityX components

---

## 🛠️ Tech Stack

* **Flutter (Dart)**
* **Firebase Authentication**
* **Provider (State Management)**
* **JSON Parsing**
* **VelocityX UI**
* **CachedNetworkImage**

---

## 📂 Project Structure

```
lib/
 ├── card_shows/        # JSON data & models
 ├── pages/             # Screens (Login, Home, Details, Cart)
 ├── widgets/           # Reusable UI components
 ├── app_state/         # Provider state management
 └── main.dart
```

---

## 📊 JSON Parsing

* Product data is stored in JSON format
* Parsed using Dart model classes
* Displayed dynamically across Home, Grid, and Detail screens

---

## 🚀 How to Run the Project

1. Clone the repository

   ```bash
   git clone https://github.com/your-username/your-repo-name.git
   ```

2. Install dependencies

   ```bash
   flutter pub get
   ```

3. Add Firebase configuration files

   * `google-services.json` (Android)
   * `GoogleService-Info.plist` (iOS)

4. Run the app

   ```bash
   flutter run
   ```

---

## 📸 Screens Included

* Login / Signup Screen
* Home Screen (Swiper + Product Grid)
* Product Details Screen
* Cart Screen
* Search Screen

---

## 📌 Future Enhancements

* Payment gateway integration
* Order history
* Wishlist feature
* Backend API integration

---

## 👩‍💻 Author

**Saniya Dhakar**
Flutter Developer

---

⭐ If you like this project, don’t forget to star the repository!
