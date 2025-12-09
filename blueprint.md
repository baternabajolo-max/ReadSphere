# ReadSphere App Blueprint

## **Overview**

ReadSphere is a mobile application for book lovers. It allows users to create an account, browse books, keep a list of favorite books, and recommend new books. The application is designed with a clear distinction between permanent and temporary data.

## **Core Features**

*   **Permanent User Accounts:** User registration and login with permanently stored account information (name, email, password).
*   **Temporary Session Data:** All other user-generated content (posted books, reviews, favorites, profile customizations) is stored only for the duration of the session and is cleared upon logout or app closure.
*   **Modern UI/UX:** A visually appealing interface with a gradient background, custom fonts, and a clean layout.
*   **Routing:** A clear and organized navigation flow using `go_router`.
*   **State Management:** `provider` is used for state management, separating UI from business logic.

## **Project Structure**

```
lib/
|-- main.dart
|-- src/
|   |-- models/
|   |   |-- user.dart
|   |   |-- book.dart
|   |-- providers/
|   |   |-- auth_provider.dart
|   |   |-- theme_provider.dart
|   |   |-- temp_data_provider.dart
|   |-- services/
|   |   |-- storage_service.dart
|   |-- screens/
|   |   |-- splash_screen.dart
|   |   |-- signin_screen.dart
|   |   |-- signup_screen.dart
|   |   |-- home_screen.dart
|   |   |-- book_details_screen.dart
|   |   |-- profile_screen.dart
|   |   |-- shelf_screen.dart
|   |   |-- recommend_book_screen.dart
|   |   |-- settings_screen.dart
|   |-- widgets/
|   |   |-- book_card.dart
|   |   |-- custom_textfield.dart
|   |-- utils/
|   |   |-- app_theme.dart
|   |   |-- router.dart
```

## **Development Plan**

1.  **Project Setup:**
    *   Initialize a new Flutter project.
    *   Add dependencies: `go_router`, `shared_preferences`, `provider`, and `google_fonts`.

2.  **Core Implementation:**
    *   Set up the main application widget (`MyApp`) with `MaterialApp.router`.
    *   Implement the `ThemeProvider` for theme management.
    *   Configure `go_router` with all the necessary routes.

3.  **Data and State Management:**
    *   Create the `StorageService` to handle permanent data storage using `shared_preferences`.
    *   Implement the `AuthProvider` to manage user authentication and account data.
    *   Implement the `TempDataProvider` to manage all temporary session data.

4.  **Screen Development:**
    *   Build the UI for each screen, starting with the authentication flow (Splash, Sign In, Sign Up).
    *   Connect the UI to the respective providers to manage state and data.

5.  **Feature Implementation:**
    *   Implement the "Recommend Book" feature.
    *   Implement the "My Shelf" (favorites) feature.
    *   Implement the user profile with temporary customization.
    *   Implement the settings screen with "Change Email," "Change Password," and "Log Out" functionalities.

6.  **Final Touches:**
    *   Apply the global gradient background and custom fonts.
    *   Ensure the application is responsive and visually polished.
    *   Perform thorough testing to ensure all requirements are met.
