

# Isango App

## Summary

Implements the complete authentication system for the Isango Campus Events app. Users can create accounts, sign in, and reset their password via a 6-digit OTP flow — all backed by local SharedPreferences storage (no Firebase dependency). Email input is restricted to the University of Rwanda student format (name@gmail.com), and all passwords must meet a 5-criteria strength requirement enforced both by a live strength bar and by the form validator.


## Linked Issue

Closes #1 – Implements the complete authentication system (sign up, sign in, password reset with OTP, email validation, password strength enforcement) for the Isango Campus Events app.


## What Changed

### New Screens

- `lib/screens/auth/sign_in_screen.dart`  
  - Login form with UR email validation
  - Strong password field with live strength bar
  - “Forgot Password?” link
  - Navigation to Sign Up

- `lib/screens/auth/sign_up_screen.dart`  
  - Single-page registration form (Full Name,  Email, Password, Confirm Password)
  - Live 5-segment password strength bar
  - Optimized layout for mobile (no scrolling required)

- `lib/screens/auth/forgot_password_screen.dart`  
  - Verifies email exists
  - Generates and displays a 6-digit OTP
  - Navigates to OTP verification screen

- `lib/screens/auth/otp_verification_screen.dart`  
  - Displays generated OTP (demo mode)
  - Validates entered OTP
  - Navigates to reset-password screen

- `lib/screens/auth/reset_password_screen.dart`  
  - Allows setting a new strong password
  - Enforces all password validation and strength rules

### Core Logic & Routing

- `lib/services/auth_service.dart`
  - Implements `signUp()`, `login()`, `emailExists()`, `resetPassword()`
  - Uses SharedPreferences for local user storage
  - Stores users under the key: `isango_users`

- `lib/core/constants/app_routes.dart`
  - Adds authentication routes: `/login`, `/sign-up`, `/forgot-password`, `/otp-verification`, `/reset-password`

- `lib/app.dart`
  - Registers all authentication routes
  - Sets initial route to `/login`

- `lib/widgets/isango_logo.dart`
  - Shared branding/logo widget for authentication screens


### Validation Rules Enforced

**Email Validation**

- Only University of Rwanda student emails are allowed.
- Regex enforced: `^[a-zA-Z]+_[0-9]+@stud\.ur\.ac\.rw$`
- Example: `esther_222012345@stud.ur.ac.rw`

**Password Requirements**

Passwords must meet all of the following:

- Minimum 8 characters
- At least 1 uppercase letter (A-Z)
- At least 1 lowercase letter (a-z)
- At least 1 number (0-9)
- At least 1 special character (e.g. !@#\$%^&*)

Validation is enforced both in the UI (live strength bar) and by the form validator on submit.


## Tests

- `test/screens/auth/sign_in_screen_test.dart`
  - 10 widget tests
  - Covers:
    - Email and password validation
    - UR email format enforcement
    - Password strength enforcement
    - Auth success and failure cases
    - Loading and error states
    - Navigation to sign up and forgot password

- `test/screens/auth/sign_up_screen_test.dart`
  - 15 widget tests
  - Covers:
    - Required fields validation
    - UR email format enforcement
    - Password strength and confirmation
    - Successful sign-up
    - Duplicate email error
    - Navigation to sign in


## Test Evidence



## Route and State Impact

- **Routes Added/Updated:**
  - `/login` (Sign In)
  - `/sign-up` (Sign Up)
  - `/forgot-password` (Forgot Password)
  - `/otp-verification` (OTP Verification)
  - `/reset-password` (Reset Password)
- **Navigation:**
  - All authentication screens are registered and accessible via named routes.
  - Navigation between screens is handled using Navigator and route names.
- **State Management:**
  - Authentication state is managed locally using SharedPreferences.
  - No global state management solution (like Provider or Bloc) is used at this stage.

## Checklist

- [x] All authentication screens implemented and wired
- [x] UR email and password validation enforced
- [x] OTP password reset flow implemented
- [x] Local storage for user accounts (SharedPreferences)
- [x] Navigation between all auth screens
- [x] Widget tests for sign in and sign up flows
- [x] Shared logo/branding for auth screens

## Out of Scope

- Integration with backend or Firebase authentication
- Role-based navigation or admin features
- Event discovery, submission, and persistence flows
- Advanced state management (Provider, Bloc, Riverpod, etc.)
- UI polish and production-ready visual design
