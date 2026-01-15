## About the Screen

This assignment implements a single-screen Flutter experience called **Jiji – Your AI Friend**. The goal is to demonstrate hands-on Flutter skills, clean state management, basic security awareness, and good code organization in a focused UI.

- **User Experience**
  - Jiji greets the user with a friendly title, subtitle, and hero illustration.
  - A search/input bar lets the user type a query (default: “Explain RAG”) and submit it via a send button.
  - The “Jiji says” card displays an AI-style explanation of RAG along with key bullet points.
  - Two resource tiles let the user jump to an external RAG presentation (PowerPoint-style resource) and a YouTube explainer video.

- **State Management & Behavior**
  - `HomeController` (`ChangeNotifier`) owns all screen state: the current query text, generated answer, loading flag, and first-animation flag.
  - The UI listens via `AnimatedBuilder`, keeping logic out of widgets and making the screen easy to reason about and test.
  - On screen launch, an answer is auto-generated after a 3-second delay using the default query.
  - When the user taps the send icon or presses “send” on the keyboard, the controller simulates an async AI call, shows a loading spinner, and then updates the answer.

- **Animations**
  - The send icon uses `AnimatedScale` to give tactile feedback when a request is in progress.
  - The answer area uses `AnimatedSwitcher`/`AnimatedOpacity` to smoothly transition between the “Thinking…” state and the generated response.

- **Navigation to External Resources**
  - The **Presentation on RAG** tile opens an external RAG presentation URL in the system browser using `url_launcher`.
  - The **YouTube Video** tile opens a public RAG explainer video on YouTube, also via `url_launcher` with `LaunchMode.externalApplication`.

- **Security & Input Handling**
  - The controller trims input and avoids submitting empty queries or duplicate submissions while a request is in progress.
  - Comments in the controller describe how, in a real app, the query would be validated, sanitized, and sent over HTTPS to a backend, without logging sensitive content.
  - External URLs are centralized in `app_links.dart` so they are easy to review, update, or replace.

- **Folder & Code Structure**
  - `lib/main.dart`: App entry, Material 3 theme, and global styling using `AppColors` and `AppStrings`.
  - `lib/screen/home_screen.dart`: The Jiji home screen, stateful wrapper, and `HomeController`.
  - `lib/utils/app_colors.dart`: Color palette for background, cards, primary and accent colors.
  - `lib/utils/app_strings.dart`: All user-facing strings and labels to keep the UI copy consistent.
  - `lib/utils/app_assets.dart`: Centralized asset paths for images used in the screen.
  - `lib/utils/app_links.dart`: Centralized URLs for the RAG presentation and YouTube video.
  - `lib/widgets/resource_tile.dart`: Reusable tile widget for external resources (icon, title, subtitle, CTA button).

Together, these pieces show a small but realistic Flutter screen that emphasizes maintainable structure, clear state management, and a polished, animated user experience suitable for a coding assignment.
