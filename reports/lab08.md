# Лабораторна робота №8

**Налаштування зовнішнього вигляду застосунку**

**Варіант:** 8 · **Група:** КН-31з · **Виконав:** Назарчук Артем

**Дисципліна:** Мобільна розробка на Flutter

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs>

---

## Завдання

Реалізувати UI екранів авторизації, реєстрації та відновлення паролю, а
оформлення віджетів виконати через екземпляр класу `ThemeData`.

## Виконання

Тема винесена в окрему функцію `_buildTheme()` і містить:

- `ColorScheme.fromSeed` з індиго-кольором;
- `AppBarTheme` (колір, центрування заголовка);
- `InputDecorationTheme` (заливка, радіус 14, окремі кольори для
  enabled/focused/error станів);
- `ElevatedButtonTheme`, `OutlinedButtonTheme`, `TextButtonTheme`
  (висота, форма, товщина тексту);
- налаштований `TextTheme`.

Оскільки вимоги до звіту просять скріншоти трьох екранів **з помилками
валідації**, у проєкті також реалізовано перевірку полів (як у лабораторній
роботі №9), щоб продемонструвати оформлення error-станів.

## Скріншоти

![Авторизація](../screenshots/lab08_signin.png)
![Авторизація: помилки валідації](../screenshots/lab08_signin_error.png)
![Реєстрація](../screenshots/lab08_signup.png)
![Реєстрація: помилки валідації](../screenshots/lab08_signup_error.png)
![Відновлення паролю](../screenshots/lab08_reset.png)
![Відновлення паролю: помилка валідації](../screenshots/lab08_reset_error.png)

## Запуск

```bash
cd lab08_auth_theme
flutter pub get
flutter run
```

## APK

`builds/lab08_auth_theme.apk`

## Посилання та QR-коди

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs/tree/main/lab08_auth_theme>

![QR: репозиторій](../qr/repo_lab08.png)

**Appetize:** <https://appetize.io/app/ejcsl7on7hguyvz7vxjihkl5ze>

![QR: Appetize](../qr/appetize_lab08.png)

