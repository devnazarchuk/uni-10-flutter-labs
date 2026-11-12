# Лабораторна робота №10

**Реалізація навігації у додатку**

**Варіант:** 8 · **Група:** КН-31з · **Виконав:** Назарчук Артем

**Дисципліна:** Мобільна розробка на Flutter

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs>

---

## Завдання

Створити застосунок із навігацією між екранами:

- на першому екрані користувач вводить текст і вказує його розмір;
- на другому екрані відображається preview тексту відповідного розміру та
  кнопки `Ok` і `Cancel`;
- `Ok` → повернення на перший екран із діалогом `Cool!`;
- `Cancel` → повернення з діалогом `Let's try something else`;
- повернення без натискання кнопок → діалог `Don't know what to say`.

## Виконання

`TextInputScreen` містить:

- `TextField` для тексту (з перевіркою на порожнє значення);
- `Slider` для вибору розміру шрифту (8…96 px) з числовим показником;
- кнопку `Preview`, яка відкриває `PreviewScreen` через
  `Navigator.pushNamed` і передає `PreviewArguments`.

`PreviewScreen` показує текст заданим розміром і має дві кнопки:

- `Ok` → `Navigator.pop(context, 'ok')`;
- `Cancel` → `Navigator.pop(context, 'cancel')`.

Після повернення перший екран аналізує результат:

- `null` (системна кнопка «назад» або стрілка в `AppBar`) →
  `Don't know what to say`;
- `'ok'` → `Cool!`;
- `'cancel'` → `Let's try something else`.

## Скріншоти

![Введення тексту та розміру](../screenshots/lab10_input.png)
![Preview тексту](../screenshots/lab10_preview.png)
![Діалог після Ok](../screenshots/lab10_dialog_ok.png)
![Діалог після Cancel](../screenshots/lab10_dialog_cancel.png)
![Діалог після повернення без кнопок](../screenshots/lab10_dialog_back.png)

## Запуск

```bash
cd lab10_navigation
flutter pub get
flutter run
```

## APK

`builds/lab10_navigation.apk`

## Посилання та QR-коди

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs/tree/main/lab10_navigation>

![QR: репозиторій](../qr/repo_lab10.png)

**Appetize:** <https://appetize.io/app/hxgu6vg7awpu2sloltbxi6o55q>

![QR: Appetize](../qr/appetize_lab10.png)

