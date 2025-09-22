# Aanavandi | Offline Public Transport App 🚌

![Downloads](https://img.shields.io/badge/Google%20Play-500,000%2B%20Downloads-brightgreen)
![Platform](https://img.shields.io/badge/Platform-Android-blue)
![Tech](https://img.shields.io/badge/Tech-Flutter%20%26%20SQLite-orange)
![Status](https://img.shields.io/badge/Status-Shipped-success)

An unofficial, free app designed to make traveling by Kerala State RTC buses easier and more convenient. Developed independently under a freelance contract, this app has successfully served over **500,000+ users** by providing reliable, offline access to public transport schedules across Kerala.

The core challenge was to create an application that remained fully functional in regions with poor or no internet connectivity. This was achieved by implementing an **offline-first architecture** using a local SQLite database, ensuring users always have access to the information they need.

---

## 📸 Screenshots

|        Search Screen         |          Results           |        Bus Details         |         Helpline          |
|:---------------------------:|:--------------------------:|:--------------------------:|:-------------------------:|
| ![Screenshot 1](https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/Aanavandi/Aanavandi%20Services.webp) | ![Screenshot 2](https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/Aanavandi/Aanavandi%20Services%20(1).webp) | ![Screenshot 3](https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/Aanavandi/Aanavandi%20Services%20(2).webp) | ![Screenshot 4](https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/Aanavandi/Aanavandi%20Services%20(3).webp) |

---


## ✨ Key Features

* **Offline First Design:** All bus schedules and data are stored locally in a SQLite database, making the app 100% functional without an internet connection.
* **Quick Search:** Instantly find available bus services between your desired start and end points.
* **Filter by Service Type:** Easily filter searches by the type/class of bus service (e.g., Super Fast, Express).
* **Boarding & Dropping Points:** View detailed lists of all official boarding and dropping points along a route.
* **Helpline Access:** Quickly find and use official KSRTC helpline numbers directly from the app.

---

## 🛠️ Tech Stack & Architecture

This project was built using modern, efficient technologies to ensure a smooth and responsive user experience.

* **Framework:** [Flutter](https://flutter.dev/)
* **Language:** [Dart](https://dart.dev/)
* **Database:** [SQLite](https://www.sqlite.org/) (using the `sqflite` package) for local, offline data storage.
* **Architecture:** Offline-First

---

## 🚀 How to Run Locally

To get a local copy up and running, follow these simple steps.

### Prerequisites

* Flutter SDK installed.
* An Android emulator or physical device.

### Installation

1.  **Clone the repo**
    ```sh
    git clone https://github.com/herr-rishab/aanavandi.git
    ```
2.  **Navigate to the project directory**
    ```sh
    cd aanavandi
    ```
3.  **Install dependencies**
    ```sh
    flutter pub get
    ```
4.  **Run the app**
    ```sh
    flutter run
    ```

---

## 📝 Disclaimer

* Users are advised to confirm their journey details on the official Kerala State RTC portal before traveling.
* The data displayed within the application is provided courtesy of Kerala State RTC and is intended for informational purposes only.
* This is an unofficial, third-party application developed for the convenience of the public.

---

## 👤 Contact

*Rishab Aggarwal* - [LinkedIn](https://www.linkedin.com/in/rishab-agg/) - [hello@rishabaggarwal.dev](mailto:hello@rishabaggarwal.dev)

Project Link: [https://github.com/herr-rishab/aanavandi](https://github.com/herr-rishab/aanavandi)