# Лабораторна робота №6

**Базові віджети для побудови інтерфейсу користувача**

**Варіант:** 8 · **Група:** КН-31з · **Виконав:** Назарчук Артем

**Дисципліна:** Мобільна розробка на Flutter

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs>

---

## Завдання

За допомогою `Image`, `TextField`, `OutlinedButton`, `ElevatedButton`,
`TextButton` та інших віджетів побудувати інтерфейси екранів авторизації,
реєстрації та відновлення паролю.

## Виконання

Створено три екрани зі спільною структурою (`AuthPage`):

- **Авторизація** — поля логіна та пароля (з можливістю показати/сховати
  пароль), кнопка `Login` (показує діалог-заглушку), перехід на реєстрацію
  та відновлення паролю.
- **Реєстрація** — поля імені, логіна та пароля, кнопка `Sign up` і
  повернення назад.
- **Відновлення паролю** — поле логіна/email, кнопка `Reset password`,
  яка показує діалог про надсилання посилання, та кнопка `Back`.

Навігація виконана через `Navigator.pushNamed` / `Navigator.pop`.
Логотип — `Image.asset('assets/robot.png')`.

## Скріншоти

![Авторизація](../screenshots/lab06_signin.png)
![Реєстрація](../screenshots/lab06_signup.png)
![Відновлення паролю](../screenshots/lab06_reset.png)

## Запуск

```bash
cd lab06_auth_ui
flutter pub get
flutter run
```

## APK

`builds/lab06_auth_ui.apk`

## Посилання та QR-коди

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs/tree/main/lab06_auth_ui>

![QR: репозиторій](../qr/repo_lab06.png)

**Appetize:** <https://appetize.io/app/k2wightzaxawedwdaudqebst4u>

![QR: Appetize](../qr/appetize_lab06.png)

