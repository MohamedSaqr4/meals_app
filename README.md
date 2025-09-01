# 🍽️ Food App - Flutter Mobile Application

## 📖 Project Overview
This is a **Flutter-based mobile application** designed for managing and exploring food recipes/meals.  
It's a cross-platform app that works on both **Android** and **iOS**, built with modern Flutter architecture and best practices.

---

## 🚀 Core Features

### 1. Onboarding Experience
- Welcome screens with carousel slider introduction  
- First-time user guidance  
- Persistent onboarding state using **SharedPreferences**

### 2. Home Screen
- Grid display of available meals  
- Each meal shows: name, image, rating, and cooking time  
- Responsive 2-column grid layout  
- Pull-to-refresh functionality  

### 3. Meal Management
- **Add New Meals**: Form-based meal creation with validation  
- **Meal Details**: Detailed view of individual meals  
- **Meal Model**: Includes name, description, image URL, rating, and cook time  

### 4. Data Persistence
- **SQLite Database**: Local storage for meals  
- **Shared Preferences**: Store app state and user preferences  

---

## 🛠️ Technical Architecture

### State Management
- **Riverpod** for modern, reactive state management  

### Navigation
- **Go Router** for declarative routing & deep linking  

### UI/UX Features
- Responsive design with **flutter_screenutil**  
- Custom themes and color schemes  
- Modern UI components (buttons, text fields, spacing utils)  
- Asset management with **cached_network_image**  

---

## 📦 Dependencies & Packages
- UI Enhancement: `carousel_slider`, `dots_indicator`, `google_fonts`  
- Image Handling: `cached_network_image`  
- Database: `sqflite`  
- State Management: `flutter_riverpod`  
- Navigation: `go_router`  
- Responsive Design: `flutter_screenutil`  

---

## 📂 Project Structure
```plaintext
lib/
├── core/             # Shared utilities, styles, routes, widgets
├── features/         # Feature-based modules
│   ├── onboarding/   # User introduction screens
│   ├── home/         # Main app interface
│   ├── meal_details/ # Individual meal information
│   └── add_meals/    # Meal creation functionality
└── main.dart         # App entry point
