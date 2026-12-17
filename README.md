# UI Development & Navigation — Mobile To-Do App

A beginner-friendly Flutter project based on the Module 02 objectives:
- Mobile UI components: buttons, form inputs, list views, cards, image assets
- Multi-screen navigation and form validation
- To-Do tasks: add, delete, mark complete, and assign categories
- Organized project structure and screenshot guidance

## Requirements
- Flutter SDK
- Android Studio (Android SDK + emulator) or a connected Android device
- VS Code or Android Studio

## Run the project
1. Open this folder in VS Code / Android Studio.
2. In the terminal, run:
   ```bash
   flutter pub get
   flutter run
   ```
3. If this folder was created as a starter source folder rather than a generated Flutter platform project, run `flutter create .` once first, then `flutter pub get` and `flutter run`.

## App screens
- Home: category filter, task cards, completion toggle, delete action, add-task button
- Add Task: title/details/category form with validation
- Categories: view task counts by category
- About: brief project information

## Suggested screenshots for submission
Save screenshots in `screenshots/`:
1. Home screen with sample tasks
2. Add Task form
3. Validation message when title is empty
4. Category filter view
5. Task marked completed

## GitHub repository
Create a repository named `ui-development-navigation-todo`, then:
```bash
git init
git add .
git commit -m "Build Flutter To-Do app for Module 02"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/ui-development-navigation-todo.git
git push -u origin main
```
Replace `YOUR_USERNAME` with your GitHub username.
