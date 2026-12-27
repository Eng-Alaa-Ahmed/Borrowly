# Borrowly

**Share more. Own less.**

Borrowly is a Flutter-based mobile application that helps users share items by making them available for others to request and borrow. The application connects item owners with people who need to borrow those items, while providing request tracking and product image support.

---

## 1. Project Overview

Borrowly is designed to encourage sharing and reuse instead of requiring every user to buy and own every item they need.

Users can create accounts, browse available items, view product images, and send borrowing requests. Users who own listed items can review incoming requests and manage them.

## 2. Main Features

- **User Authentication:** Register and log in using Firebase Authentication.
- **Browse Items:** View items stored in Cloud Firestore that are marked as available.
- **Product Details and Images:** Display product information and uploaded product images.
- **Add Items:** Add an item and optionally select an image from the device.
- **Cloud Image Storage:** Upload product images to Cloudinary and store the returned image URL with the item data in Firestore.
- **Borrow Requests:** Send borrowing requests to item owners.
- **Request Management:** Owners can review incoming requests and accept or reject them.
- **My Requests:** Users can view their borrowing requests and their current statuses.
- **Duplicate Request Prevention:** The application checks for an existing active request before allowing another request for the same item.
- **Launcher Icon:** A custom Borrowly application icon is configured for Android.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform mobile application framework |
| Dart | Main programming language |
| Firebase Authentication | User registration and login |
| Cloud Firestore | Cloud database for application data |
| Cloudinary | Product image hosting and upload |
| `image_picker` | Selecting images from the device |
| `http` | Sending image upload requests to Cloudinary |
| `flutter_launcher_icons` | Generating the Android launcher icon |

## 4. Application Workflow

1. A user creates an account or logs in.
2. The user browses the available items.
3. The user can open an item and view its details and image, when available.
4. The user sends a borrowing request.
5. The item owner reviews the incoming request.
6. The owner can accept or reject the request.
7. The requester can follow the request status through the requests section.

The application uses request statuses such as `pending`, `accepted`, and `return_requested` to represent the relevant stages of a borrowing request.

## 5. Backend and Data Storage

### Firebase Authentication

Firebase Authentication is used to manage user registration and login.

### Cloud Firestore

Cloud Firestore stores application data, including item information and borrowing requests.

The application retrieves items that are marked as available. Borrowing request records are used to manage communication and request status between the requester and the item owner.

The project uses collections including:

- `items` — item listings and their information.
- `borrowRequests` — borrowing requests and their status information.

> The exact fields and document structure are defined in the application source code and Firebase project configuration.

### Cloudinary

Cloudinary is used to host product images.

The image flow is:

1. The user selects an image using `image_picker`.
2. The application uploads the image to Cloudinary using an unsigned upload preset.
3. Cloudinary returns an image URL.
4. The application saves that URL with the related item in Firestore.
5. The application loads the image using the saved URL when displaying the item.

Items created without an image can still be displayed using the application's fallback UI.

**Configuration note:** The Cloudinary cloud name and unsigned upload preset are configured in the application. Do not add an API Secret or other private credentials to the source code or README. Unsigned upload presets should be restricted in the Cloudinary dashboard (for example, allowed formats and upload size), and usage should be monitored.

## 6. Requirements

To open and run the source project, install:

- Flutter SDK
- Dart SDK (included with Flutter)
- Android Studio or another supported IDE
- Android SDK and an Android emulator or physical Android device
- A Firebase project configured for the application
- A Cloudinary account and upload preset if image uploading is required

The project was developed and built using Flutter **3.50.1** and Dart **3.14.0**. Compatible later versions may also work, but dependency or build changes may be required.

## 7. How to Run the Project

1. Extract or open the project folder.
2. Open a terminal in the project root (the folder containing `pubspec.yaml`).
3. Download the project dependencies:

   ```bash
   flutter pub get
   ```

4. Make sure the Firebase configuration files for the intended platform are present and match the Firebase project.
5. Check the Cloudinary configuration if product image uploads are required.
6. Connect an Android device or start an emulator.
7. Run the application:

   ```bash
   flutter run
   ```

If Flutter does not detect the device, check the device connection and run:

```bash
flutter devices
```

## 8. Build the Android APK

To generate a release APK, run this command from the project root:

```bash
flutter build apk --release
```

The generated APK is normally located at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 9. Important Project Notes

- Keep Firebase configuration files required by the project when moving or sharing the source code.
- Do not publish private credentials, API secrets, service-account keys, or sensitive configuration.
- The Cloudinary unsigned upload preset is intended for client-side uploads; restrict it in the Cloudinary dashboard.
- Firestore security rules should be configured for production so users can only access or modify data they are authorized to use. Do not rely on open test rules for a public deployment.
- If dependencies change, run `flutter pub get` before building.
- If Android build issues occur after changing dependencies, review the Gradle and Kotlin settings in the `android` folder before modifying them.

## 10. Project Structure

The main Flutter project files and folders include:

```text
Borrowly/
├── android/                 # Android platform project
├── assets/                  # Application assets, including the app icon
├── lib/                     # Dart application source code
│   └── main.dart            # Main application entry point
├── test/                    # Tests, if included
├── pubspec.yaml              # Dependencies and Flutter configuration
├── pubspec.lock              # Locked dependency versions
└── README.md                 # Project documentation
```

Additional platform folders or configuration files may be present depending on the local Flutter setup.

## 11. Current Delivery

The delivered project includes:

- Updated Flutter source code.
- Custom Android launcher icon.
- Firebase Authentication and Cloud Firestore integration.
- Cloudinary product image upload and display.
- Android release APK.

The release APK was successfully generated and copied to the delivery folder. The updated application was also run on an Android device, where the updated icon and product images were checked.

---

**Borrowly — Share more. Own less.**
