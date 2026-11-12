# Лабораторна робота №9

**Робота з формами**

**Варіант:** 8 · **Група:** КН-31з · **Виконав:** Назарчук Артем

**Дисципліна:** Мобільна розробка на Flutter

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs>

---

## Завдання

Реалізувати UI трьох екранів та додати валідацію значень полів.

## Правила валідації

- усі поля обов'язкові до заповнення;
- довжина пароля — не менше 7 символів;
- email перевіряється регулярним виразом;
- для поля «Name» виводиться окреме повідомлення `Enter your name`.

## Виконання

Кожен екран містить `Form` з `GlobalKey<FormState>` та `TextFormField`.
Валідатори винесені в `widgets/validators.dart`:

- `validateRequired` — перевірка на порожнє значення;
- `validateEmail` — обов'язковість + перевірка формату email;
- `validatePassword` — обов'язковість + мінімум 7 символів.

При натисканні кнопки викликається `_formKey.currentState!.validate()`.
Якщо форма валідна — показується діалог; інакше під полями відображаються
повідомлення про помилки.

## Скріншоти

![Авторизація](../screenshots/lab09_signin.png)
![Авторизація: помилки валідації](../screenshots/lab09_signin_error.png)
![Реєстрація](../screenshots/lab09_signup.png)
![Реєстрація: помилки валідації](../screenshots/lab09_signup_error.png)
![Відновлення паролю](../screenshots/lab09_reset.png)
![Відновлення паролю: помилка валідації](../screenshots/lab09_reset_error.png)

## Запуск

```bash
cd lab09_auth_validation
flutter pub get
flutter run
```

## APK

`builds/lab09_auth_validation.apk`

## Посилання та QR-коди

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs/tree/main/lab09_auth_validation>

![QR: репозиторій](../qr/repo_lab09.png)

**Appetize:** <https://appetize.io/app/diro5octc65ec7qke7f3ga43vy>

![QR: Appetize](../qr/appetize_lab09.png)

