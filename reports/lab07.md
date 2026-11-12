# Лабораторна робота №7

**Stateless та Stateful віджети**

**Варіант:** 8 · **Група:** КН-31з · **Виконав:** Назарчук Артем

**Дисципліна:** Мобільна розробка на Flutter

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs>

---

## Завдання

Реалізувати інтерфейс, який підтримує введення даних та виконує дії з цими
даними згідно з варіантом.

## Варіант 8 → варіант завдання 2

Номер у журналі 8 відповідає варіанту 2: конфігурування значень заокруглення
кутків контейнера розміром **150×150** синього кольору.

## Виконання

`ContainerConfigScreen` — це `StatefulWidget`, який зберігає чотири значення
радіусів кутків. Для кожного кута є окремий `Slider` (0…75) та числовий
показник. Контейнер має розмір 150×150, синій колір і `BorderRadius.only`
з відповідними радіусами. Кнопка `Reset` обнуляє всі кути.

Скріншот показує проміжний стан: `Top left = 16`, `Top right = 48`,
`Bottom left = 48`, `Bottom right = 16`.

## Скріншот

![Конфігуратор контейнера](../screenshots/lab07_config.png)

## Запуск

```bash
cd lab07_container_config
flutter pub get
flutter run
```

## APK

`builds/lab07_container_config.apk`

## Посилання та QR-коди

**Репозиторій:** <https://github.com/devnazarchuk/uni-10-flutter-labs/tree/main/lab07_container_config>

![QR: репозиторій](../qr/repo_lab07.png)

**Appetize:** <https://appetize.io/app/sphqqoeeqebtc3kzkvcbnmohtm>

![QR: Appetize](../qr/appetize_lab07.png)

