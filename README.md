## Task Manager App – AnantNetra Flutter Assignment

Small Flutter app built as part of the AnantNetra technical assignment to demonstrate clean UI, API integration, and basic state management for a task list.

---

## Project Overview

**Objective (from the assignment)**  
Implement a simple “Task Manager” app that:
- Shows a **Login** screen (UI‑only, no real backend)
- Fetches tasks from a public API
- Displays and filters tasks with proper loading and error states

**Features**
- **Login Screen (UI‑only)**  
  - Email/password fields with validation  
  - “Forgot password” + social login buttons (UI only, no backend)  
  - Terms & privacy links
- **Home Screen**
  - Fetches tasks from `https://jsonplaceholder.typicode.com/todos`
  - Shows task title and completion status (Completed / Pending)
  - Filter chips: **All / Completed / Pending**
  - Loading indicator + dedicated empty/error states

---

## Tech Stack

- **Framework**: Flutter 3.3+
- **Language**: Dart 3
- **Networking**: `dio` (+ `pretty_dio_logger` in development)
- **State Management**: `flutter_bloc` (Cubit)
- **Architecture**: Feature‑first (`features/`) + shared core layer (`core/`)
- **UI**: Material Design 3 with consistent colors and typography

---

## Folder Structure

```text
lib/
  core/
    constants/        # API constants
    errors/           # Exceptions & Failures
    helper_functions/ # Routing, common AppBar
    network/          # Dio client configuration
    service/          # Task service abstraction + implementation
    theme/            # App colors
    utils/            # Generated images, shared widgets, text styles

  features/
    login/            # Login screen UI only
      presentation/
        views/
          signin_view.dart
          widgets/...
    signup/           # Sign up UI only
      views/...
    home/             # Task manager feature
      domain/         # Entities & repository contracts
      data/           # Models & repository implementation
      presentation/   # Cubit + UI widgets (home, filters, stats, cards)
```

This structure keeps each feature isolated (Domain/Data/Presentation) while sharing common code in `core/` instead of duplicating it.

---

## State Management Approach

- **Library**: `flutter_bloc` (Cubit).
- **Main pieces**:
  - `TaskCubit`
    - `loadTasks()`:
      - emits `TaskLoading`
      - calls `TaskRepository.getAllTasks`
      - on success → `TaskLoaded(allTasks, filteredTasks, currentFilter)`
      - on failure → `TaskError(message)`
    - `filterTasks(TaskFilter)`:
      - Filters already‑loaded tasks into **All / Completed / Pending**.
  - `TaskState`:
    - `TaskInitial`, `TaskLoading`, `TaskLoaded`, `TaskError`
    - Holds current filter and lists of all/filtered tasks.

`HomeView` listens to the `TaskCubit` state via `BlocBuilder` and switches the UI between loading, error, and data views based on the current state instead of mixing logic inside the widgets themselves.

---

## API Integration

- **Base URL**: `https://jsonplaceholder.typicode.com`
- **Endpoint**: `/todos`
- **Model**: `TaskModel` (extends `TaskEntity`) with:
  - `id` (int)
  - `userId` (int)
  - `title` (String)
  - `completed` (bool)

**Flow**
1. `DioClient` configures Dio with base URL, timeouts, headers, and logging.
2. `TaskService.getAllTasks()`:
   - Performs `GET /todos`
   - Parses the JSON into `List<TaskModel>`
   - Maps network/Dio errors into `ServerException` / `NetworkException`.
3. `TaskRepositoryImpl.getAllTasks()`:
   - Wraps the service call in `Either<Failure, List<TaskEntity>>`.
4. `TaskCubit.loadTasks()`:
   - Consumes the repository result and updates the UI state.

---

## UI & UX Details

- **Login Screen**
  - Gradient background
  - Custom text fields with icons, validation, and consistent padding
  - Primary CTA button + secondary outline button
  - Social login buttons with SVG icons and subtle press animation
  - Terms & Privacy inline text with tappable links

- **Home Screen**
  - Custom AppBar with logo
  - **Stats bar**: total, done, pending + progress indicator
  - **Filter chips**: All / Completed / Pending with animated selection
  - **Task list**:
    - Card style with left color border based on status
    - Title with strike‑through when completed
    - Subtitle showing status pill (“Completed” / “Pending”)
  - **EmptyState** widget when no tasks after filtering
  - **ErrorState** widget with message + “Try Again” button

---

## How to Run the Project

1. **Clone the repository**
   ```bash
   git clone <REPO_URL>
   cd anantnetra_task
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run on emulator/device**
   ```bash
   flutter run
   ```

4. **API Note**
   - The app reads data from `https://jsonplaceholder.typicode.com/todos`.
   - On some networks there may be restrictions or blocking for this domain for mobile apps; in such cases testing can be done over a VPN or a different network.

---

## Screenshots

Screenshots are available in the `screenshots/` folder at the project root:

- **Login Screen**  
  ![Login Screen](screenshots/signin_view.png)

- **Sign Up Screen**  
  ![Sign Up Screen](screenshots/signup_view.png)

- **Reset Password Screen**  
  ![Reset Password Screen](screenshots/reset_view.png)

- **Home Screen (All Tasks)**  
  ![Home – All Tasks](screenshots/home_view.png)

- **Home Screen (Filtered – Completed)**  
  ![Home – Completed](screenshots/completed.png)

- **Home Screen (Filtered – Pending)**  
  ![Home – Pending](screenshots/pending.png)

  > Note: Additional authentication screens (Sign Up & Reset Password) were implemented for completeness, although only Login UI was required in the assignment.

---

## Devices / Emulators Used for Testing

- Physical Android device (Redmi A5) – All screenshots were captured on this device.
- Android Emulator (Pixel 8 – API 34)

---

## Summary

This project demonstrates:
- A clean, responsive Material UI
- Real API integration with proper error handling
- A structured feature‑first folder organization
- Clear state management using Cubit + BlocBuilder with filtering logic on the home screen
- Clean separation of concerns following SOLID principles
- Scalable architecture ready for future feature expansion.
