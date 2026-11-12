# Лабораторна робота №1

**Налаштування робочого середовища. Найпростіший застосунок**

**Варіант:** 8 · **Група:** КН-31з · **Виконав:** Назарчук Артем

**Дисципліна:** Мобільна розробка на Flutter

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs>

---

## Завдання

Створити найпростіший Flutter-застосунок (стандартний counter), зібрати
Android APK та завантажити його на Appetize.io.

## Варіант 8

| Параметр | Значення |
|---|---|
| `seedColor` | `Colors.green` |
| Крок лічильника | 1 |
| Іконка `FloatingActionButton` | `Icons.camera_alt_outlined` |
| Заголовок | `КН-31з: Artem's first Flutter App` |

## Виконання

У `lib/main.dart` створено стандартний застосунок Flutter:

- колірна схема задана через `ColorScheme.fromSeed(seedColor: Colors.green)`;
- лічильник збільшується на 1 за кожне натискання;
- на `FloatingActionButton` встановлено іконку `Icons.camera_alt_outlined`;
- заголовок екрана — `КН-31з: Artem's first Flutter App`;
- застосунок зібрано для Android (`flutter build apk --release`) та Web.

## Скріншоти

![Мобільна версія](../screenshots/lab01_counter_mobile.png)
![Web-версія](../screenshots/lab01_counter_web.png)

## Запуск

```bash
cd lab01_counter
flutter pub get
flutter run
```

## APK

`builds/lab01_counter.apk`

## Посилання та QR-коди

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs/tree/main/lab01_counter>

![QR: репозиторій](../qr/repo_lab01.png)

**Appetize:** <https://appetize.io/app/mnzcvcbtwdeb6v6bxw4wfhaf64>

![QR: Appetize](../qr/appetize_lab01.png)

