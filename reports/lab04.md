# Лабораторна робота №4

**Дослідження основних концепцій SDK Flutter**

**Варіант:** 8 · **Група:** КН-31з · **Виконав:** Назарчук Артем

**Дисципліна:** Мобільна розробка на Flutter

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs>

---

## Завдання

Створити найпростіший desktop-застосунок на Flutter та внести 10 довільних
змін, пронумерувавши їх у коді коментарями.

## Виконані зміни

1. Змінено `seedColor` з `deepPurple` на `teal`.
2. Змінено заголовок головного екрана.
3. Змінено крок лічильника з 1 на 2.
4. Додано вивід значення лічильника в консоль.
5. Заголовок `AppBar` вирівняно по центру.
6. Додано іконку `Icons.desktop_windows` над текстом.
7. Додано вітальний текст `Welcome to Flutter Desktop!`.
8. Змінено стиль і колір числа лічильника.
9. Додано відступ знизу під основним вмістом.
10. Замінено `FloatingActionButton` на `FloatingActionButton.extended` з іконкою `Icons.thumb_up_alt` та підписом `Add`.

Проєкт створено з підтримкою Linux desktop (окрім Android та Web).

## Скріншот

![Desktop-версія](../screenshots/lab04_desktop.png)

## Запуск

```bash
cd lab04_desktop_counter
flutter pub get
flutter run -d linux
```

## Посилання та QR-коди

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs/tree/main/lab04_desktop_counter>

![QR: репозиторій](../qr/repo_lab04.png)

