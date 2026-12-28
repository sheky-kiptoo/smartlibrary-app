# Smart Library

**Smart Library Access & Analytics System, mobile edition.** A Flutter app with a PHP and MySQL backend that replaces the paper visitor book. Students register, scan the library QR code to check in, say whether they brought a device, and check out when they leave.

This is the Flutter and PHP version of [LibraPass](https://github.com/sheky-kiptoo/librapass), the same idea built with React, TypeScript and Supabase.

## The problem

Libraries that use a paper visitor book lose time at peak hours, when queues form at the desk, and get no useful data about who visits, when, and for how long.

## What the app does

- **Register and log in** with an admission number and password. Passwords are stored hashed, never in plain text.
- **Check in** by scanning the library QR code. After the scan the student says whether they have a device with them, picks a registered device or adds a new one on the spot, and the visit is saved.
- **Check out** from the dashboard. The visit is closed with a check-out time.
- **One visit at a time.** A student who is already checked in cannot scan again, and the check-in tab shows that instead of the scanner.
- **Dashboard** with the current library status, total visits, total time, a line chart of time spent per visit, and recent visits.
- **Devices** page to list, add and delete the student's registered laptops, with a picture when one is available.
- **Visit history** with the date, times and device of every visit.
- **Profile** with the student's admission number, institution, email and phone number, and a log out that clears the previous student's data.

## How it works

```
Flutter app --HTTP request--> PHP file --SQL--> MySQL database
Flutter app <--JSON answer--- PHP file <--rows-- MySQL database
```

The app never talks to the database directly. Each PHP file in `backend/` does one job, checks its input, runs a prepared SQL statement and answers in JSON.

## Tech stack

| Layer | Technology |
|---|---|
| App | Flutter and Dart, tested in Chrome (Flutter web) |
| State and navigation | GetX (`get`) |
| Networking | `http` |
| QR scanning | `mobile_scanner` |
| Navigation bar | `molten_navigationbar_flutter` |
| Charts | `fl_chart` |
| Fonts | `google_fonts` (Fraunces for headings, DM Sans for text) |
| Backend | PHP 8 with `mysqli` and prepared statements |
| Database | MySQL (via XAMPP) |

## Project structure

```
lib/
  configs/       colours, theme and shared widgets (AppButton, HoverCard)
  controllers/   auth, devices, visits, home and login controllers (GetX)
  views/         login, registration, home, dashboard, check-in, devices,
                 visit history, profile and logout screens
backend/
  login.php  register.php  devices.php  add_device.php  delete_device.php
  visits.php  check_in.php  check_out.php
  db.example.php        copy to db.php and set your own database login
  uploads/devices/      device pictures
  smartlibrary.sql      database structure and sample data
```

## Getting started

You need [Flutter](https://docs.flutter.dev/get-started/install), [XAMPP](https://www.apachefriends.org/) and Chrome.

1. Clone the repository.

   ```bash
   git clone https://github.com/sheky-kiptoo/smartlibrary-app.git
   cd smartlibrary-app
   ```

2. Start **Apache** and **MySQL** in the XAMPP Control Panel.
3. Open phpMyAdmin (`http://localhost/phpmyadmin`), create a database called `smartlibrary`, and import `backend/smartlibrary.sql`.
4. Copy the contents of the `backend` folder into `C:\xampp\htdocs\smart_library`. The folder name must be `smart_library`, because the app calls `http://localhost/smart_library`.
5. In that folder, copy `db.example.php` to `db.php`. The defaults match a fresh XAMPP install (user `root`, no password).
6. Check the backend by opening `http://localhost/smart_library/devices.php?user_id=1` in the browser. You should see JSON.
7. Run the app.

   ```bash
   flutter pub get
   flutter run -d chrome
   ```

8. Log in with a demo student, for example admission number `22-1234` and password `123456`. The other demo students are `22-2345` and `22-3456`.

### The QR code

The scanner accepts one fixed code, which stands for the main library entrance. Generate a QR code from any free QR generator using the **Text** option and this exact text:

```
LIBRAPASS-MAIN-LIBRARY
```

Open it on a phone and hold it up to the laptop camera, allowing camera access in Chrome. The **Simulate Scan** button on the check-in screen skips the camera for demos and testing.

## API reference

Every endpoint replies with JSON. `code` is `1` for success and `0` for an error, and `message` explains an error.

| Endpoint | Purpose | Input | Returns |
|---|---|---|---|
| `register.php` | Create a student with a hashed password | Student details | Success or error |
| `login.php` | Check the admission number and password | `admission_number`, `password` | Student details and institution name |
| `devices.php` | List a student's devices | `user_id` | `devices` list |
| `add_device.php` | Register a device | `user_id`, `device_name`, `serial_number` | Success, new `device_id` |
| `delete_device.php` | Remove a device the student owns | `id`, `user_id` | Success or error |
| `visits.php` | A student's visit history, with device names | `user_id` | `visits` list |
| `check_in.php` | Start a visit | `user_id`, optional `device_id` | Success, `visit_id` |
| `check_out.php` | End the open visit | `visit_id`, `user_id` | Success or error |

## Database

| Table | Holds |
|---|---|
| `library_users` | Students: admission number, name, email, phone number, password hash, institution |
| `institutions` | Institution names |
| `devices` | Registered devices: owner, name, serial number, picture path |
| `visits` | Check-in and check-out times, the device used and how the student checked in |
| `kiosks` | Library entrances (the app uses kiosk 1) |
| `librarians` | Library staff, kept for the web version and not used by this app |

A visit with no `check_out_time` is an open visit. The dashboard uses that to show whether the student is currently checked in.

## Security notes

- Passwords are saved with `password_hash` and checked with `password_verify`. The hash is never sent back to the app.
- Every query uses prepared statements, which protects against SQL injection.
- Deleting a device and checking out also check the owner's `user_id`, so a student cannot change someone else's data.
- The real `backend/db.php` is ignored by Git. Only `db.example.php` is committed.

## Known limitations and next steps

- The API address (`http://localhost/smart_library`) is hardcoded in the controllers, so the app only works on the machine running XAMPP. Next step: one shared base URL setting, then a hosted backend.
- The app sends `user_id` itself. A production system would use login tokens or sessions so the server verifies who is asking.
- One fixed QR code is used. Next step: a code per kiosk stored in the `kiosks` table and checked by the server.
- Device pictures are shown from the `uploads/devices` folder, but the app cannot upload new ones yet.
- A device that already appears in a visit cannot be deleted, because of the database link between `visits` and `devices`.
- Only Flutter web has been tested. The other platform folders are Flutter's defaults.

## Author

Built by Shekinah ([@sheky-kiptoo](https://github.com/sheky-kiptoo)).
