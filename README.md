# Post-Quantum Secure Chat App

A secure cross-platform messaging application designed to explore **post-quantum cryptography (PQC)** for protecting chat communication against future quantum-enabled attacks.

The project combines modern mobile application development with **post-quantum key exchange and digital signatures**, providing a practical implementation of quantum-resistant secure messaging.

```text
Secure Message
      ↓
Key Establishment
      ↓
Post-Quantum Cryptography
      ↓
Message Encryption
      ↓
Secure Transmission
      ↓
Message Decryption
      ↓
Authenticated Message
```

## ✨ Key Features

-  **Post-Quantum Cryptography** — uses quantum-resistant cryptographic techniques for secure communication.
-  **Secure Messaging** — designed for private message exchange between users.
-  **Quantum-Resistant Key Establishment** — protects session key establishment against future quantum attacks.
-  **Digital Signatures** — provides message authenticity and integrity.
-  **End-to-End Security** — sensitive message content is protected during communication.
-  **Cross-Platform Application** — Flutter-based application supporting Android, iOS, Web and desktop targets.
-  **Hybrid Security Architecture** — combines established symmetric encryption with post-quantum cryptographic mechanisms.
-  **Security-Focused Design** — developed as an experimental implementation for studying practical post-quantum secure communication.


## 🧩 Technology Stack

| Layer | Technology | Purpose |
|---|---|---|
| Application | **Flutter / Dart** | Cross-platform mobile and application interface |
| Android | **Android** | Native Android deployment |
| iOS | **iOS** | Native iOS deployment |
| Web | **Flutter Web** | Browser-based application target |
| Cryptography | **Post-Quantum Cryptography** | Quantum-resistant key establishment and authentication |
| Symmetric Security | **AES-based Encryption** | Efficient message encryption |
| Digital Signatures | **Post-Quantum Signatures** | Message authenticity and integrity |
| Testing | **Flutter Test** | Application and component testing |
| Build System | **Flutter Toolchain** | Cross-platform builds and deployment |

## 📂 Project Structure

```text
post-quantum-secure-chat/
│
├── android/              # Android platform configuration
├── ios/                  # iOS platform configuration
├── lib/                  # Main Flutter application source
├── web/                  # Web application configuration
├── linux/                # Linux platform configuration
├── macos/                # macOS platform configuration
├── windows/              # Windows platform configuration
├── test/                 # Application tests
│
├── pubspec.yaml          # Flutter dependencies and project configuration
├── analysis_options.yaml # Dart analysis configuration
└── README.md             # Project documentation
```

## 🎯 Project Objective

The objective of this project is to investigate how **post-quantum cryptography can be integrated into real-world secure messaging applications**.

Traditional public-key cryptographic systems may become vulnerable to sufficiently capable quantum computers. Post-quantum cryptographic algorithms are designed to remain secure against known quantum attack models.

This project therefore explores a practical architecture where:

```text
Post-Quantum Key Establishment
              +
Symmetric Encryption
              +
Post-Quantum Digital Signatures
              ↓
      Secure Messaging
```

## 🛡️ Security Goals

The system is designed around four major security properties:

| Security Property | Purpose |
|---|---|
| **Confidentiality** | Prevent unauthorized parties from reading messages |
| **Integrity** | Detect unauthorized modification of messages |
| **Authentication** | Verify the identity / authenticity of communicating parties |
| **Quantum Resistance** | Reduce exposure to known future quantum cryptographic threats |

##System Architecture
<img width="1148" height="2318" alt="Secure-messaging-root" src="https://github.com/user-attachments/assets/9cedf4ca-1297-48eb-9e05-f24e159e104d" />

##Cryptographic Workflow
<img width="1748" height="3044" alt="Secure-receiver-root" src="https://github.com/user-attachments/assets/9dbbc899-d805-4388-a4e9-3b93131ce9bd" />

#Secure Communication Flow
<img width="1148" height="3274" alt="Secure-messaging-root-2" src="https://github.com/user-attachments/assets/85552d6b-19c8-414c-9b16-3e2b34c9dd70" />

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio / Android SDK for Android development
- Xcode for iOS development
- A configured emulator or physical device

### Installation

```bash
git clone https://github.com/Alisha0151/Post-Quantum-Secure-Chat-app.git

cd Post-Quantum-Secure-Chat-app

flutter pub get
```

### Run the application

```bash
flutter run
```
For a specific platform:

```bash
flutter run -d chrome
```
```bash
flutter run -d <device>
```

## 🧪 Testing

Run the Flutter test suite with:
```bash
flutter test
```

Static analysis:
```bash
flutter analyze
```

## 📌 Current Scope
This project is primarily an **academic and experimental implementation** demonstrating how post-quantum cryptographic concepts can be incorporated into a secure messaging application.
It should not be considered a production-ready messaging platform without additional security auditing, key-management hardening, backend security controls, threat-model validation, and independent cryptographic review.

## 🔮 Future Improvements
- Real-time messaging backend
- Stronger identity and key-management infrastructure
- Key rotation and secure session management
- Additional post-quantum algorithms
- Hybrid classical + post-quantum cryptographic modes
- Secure cloud deployment
- Automated security testing
- Formal threat modeling and cryptographic audit
- Multi-device secure session synchronization

## 👩‍💻 Project

**Post-Quantum Secure Chat App**

Developed as a practical exploration of **post-quantum cryptography, secure messaging, and cross-platform application development**.
