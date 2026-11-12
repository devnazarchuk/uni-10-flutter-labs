#!/usr/bin/env python3
"""Generate Markdown/HTML/PDF reports for labs 1-10 (variant 8)."""

from __future__ import annotations

import json
import pathlib
import subprocess

import markdown

ROOT = pathlib.Path(__file__).resolve().parent.parent
REPORTS = ROOT / "reports"
REPORTS.mkdir(exist_ok=True)
REPO = "https://github.com/devnazarchuk/uni-10-flutter-labs"
GROUP = "КН-31з"
NAME = "Назарчук Артем"

APPETIZE_PATH = ROOT / "appetize_links.json"
APPETIZE = json.loads(APPETIZE_PATH.read_text()) if APPETIZE_PATH.exists() else {}

LAB_DIRS = {
    1: "lab01_counter",
    2: "lab02_tabulation",
    3: "lab03_oop_tabulation",
    4: "lab04_desktop_counter",
    5: "lab05_pixel_one",
    6: "lab06_auth_ui",
    7: "lab07_container_config",
    8: "lab08_auth_theme",
    9: "lab09_auth_validation",
    10: "lab10_navigation",
}


def repo_link(num: int) -> str:
    return f"{REPO}/tree/main/{LAB_DIRS[num]}"


def resources(num: int, appetize_required: bool) -> str:
    parts = [
        "## Посилання та QR-коди",
        "",
        f"**Репозиторій:** <{repo_link(num)}>",
        "",
        f"![QR: репозиторій](../qr/repo_lab{num:02d}.png)",
        "",
    ]
    if appetize_required:
        key = f"lab{num:02d}"
        info = APPETIZE.get(key)
        if info:
            parts += [
                f"**Appetize:** <{info['url']}>",
                "",
                f"![QR: Appetize](../qr/appetize_{key}.png)",
                "",
            ]
        else:
            parts += [
                "**Appetize:** посилання додається після завантаження APK.",
                "",
            ]
    return "\n".join(parts)


def header(num: int, title: str) -> str:
    return (
        f"# Лабораторна робота №{num}\n\n"
        f"**{title}**\n\n"
        f"**Варіант:** 8 · **Група:** {GROUP} · **Виконав:** {NAME}\n\n"
        "**Дисципліна:** Мобільна розробка на Flutter\n\n"
        f"**Репозиторій:** <{REPO}>\n\n"
        "---\n"
    )


def build_lab(num: int, title: str, body: str, appetize_required: bool) -> str:
    return (
        header(num, title)
        + "\n"
        + body.strip()
        + "\n\n"
        + resources(num, appetize_required)
        + "\n"
    )


LABS: dict[int, tuple[str, str, bool]] = {}

LABS[1] = (
    "Налаштування робочого середовища. Найпростіший застосунок",
    """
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
""",
    True,
)

LABS[2] = (
    "Основи мови програмування Dart",
    """
## Завдання

Написати програму табулювання функції на Dart у заданих межах із заданим
кроком. Вивести додаткове завдання.

## Варіант 8

| Параметр | Значення |
|---|---|
| Функція | `y = 16 / x²` |
| Діапазон | `(-2; 3]` |
| Крок | 0.5 |
| Цикл | `while` |
| Додаткове завдання | середнє арифметичне значень функції |

## Виконання

Реалізовано у `main.dart`. Ліва межа діапазону відкрита, тому табулювання
починається з `x = -1.5`. Крок додається через індекс, щоб уникнути
накопичення похибки обчислень із `double`.

**Важливо:** точка `x = 0` входить у діапазон `(-2; 3]`, але функція
`16 / x²` у ній не визначена. Програма коректно пропускає цю точку, виводить
пояснення та обчислює середнє арифметичне лише для визначених значень.

## Результат роботи

```
y = 16 / x^2
range: (-2.0; 3.0], step: 0.5

x = -1.50, y = 7.1111
x = -1.00, y = 16.0000
x = -0.50, y = 64.0000
x = 0.0 -> y is undefined (division by zero), skipped
x = 0.50, y = 64.0000
x = 1.00, y = 16.0000
x = 1.50, y = 7.1111
x = 2.00, y = 4.0000
x = 2.50, y = 2.5600
x = 3.00, y = 1.7778

Note: x = 0 is inside the range, but y = 16 / x^2 is undefined there.
Number of defined values: 9
Sum of values:             182.5600
Arithmetic mean:           20.2844
```

Повний вивід також збережено у `lab02_tabulation/output.txt`.

## Запуск

```bash
cd lab02_tabulation
dart run main.dart
```
""",
    False,
)

LABS[3] = (
    "Об'єктно-орієнтована модель Dart",
    """
## Завдання

Реалізувати табулювання функції у вигляді класу, врахувати цикл та два
додаткові завдання згідно з варіантом.

## Варіант 8

| Параметр | Значення |
|---|---|
| Функція | `y = 12 − x/3 + x²` |
| Цикл | `for` |
| Додаткове завдання 1 | сума значень функції |
| Додаткове завдання 2 | ДЗ02 |

**ДЗ02:** діапазон табулювання задається у конструкторі; крок за
замовчуванням `0.1`; крок змінюється методом `setStep`.

## Виконання

Уся бізнес-логіка винесена в клас `Tabulation`:

- конструктор приймає `from` і `to`, крок за замовчуванням — `0.1`;
- метод `setStep(double)` змінює крок із перевіркою, що він додатний;
- метод `run()` виконує табулювання циклом `for` та повертає `TabulationResult`;
- `TabulationResult` містить список точок і геттер `sum` для суми значень;
- додатково реалізовано `min` та `max` (не обов'язково для варіанту 8).

У демонстраційному `main()` створюється діапазон `[-3; 3]`, після чого
крок змінюється на `0.5`, щоб вивід був компактним.

## Результат роботи

```
Default step: 0.1
Range: [-3.0; 3.0]

x = -3.00, y = 22.0000
x = -2.50, y = 19.0833
x = -2.00, y = 16.6667
x = -1.50, y = 14.7500
x = -1.00, y = 13.3333
x = -0.50, y = 12.4167
x = 0.00, y = 12.0000
x = 0.50, y = 12.0833
x = 1.00, y = 12.6667
x = 1.50, y = 13.7500
x = 2.00, y = 15.3333
x = 2.50, y = 17.4167
x = 3.00, y = 20.0000

Range after setStep: [-3.0; 3.0], step: 0.5
Sum of function values: 201.5000
```

## Запуск

```bash
cd lab03_oop_tabulation
dart run main.dart
```
""",
    False,
)

LABS[4] = (
    "Дослідження основних концепцій SDK Flutter",
    """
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
""",
    False,
)

LABS[5] = (
    "Основи верстки інтерфейсу",
    """
## Завдання

За допомогою `Container`, `SizedBox`, `Column`, `Row` та `Expanded` виконати
верстку UI згідно з варіантом — відобразити цифру у «піксельному вигляді».

## Варіант 8

| Параметр | Значення |
|---|---|
| Цифра | 1 |
| Розмір пікселя | 50 × 50 |
| Колір пікселя | жовтий |
| Розмір границі | 1 |
| Колір границі | сірий |
| Радіус кутка | 10 |

## Виконання

Цифра «1» задана у вигляді сітки 5×7 із символів `X` та `.`. Кожен `X`
перетворюється на `Container` розміром 50×50 із жовтою заливкою, сірою
границею 1 px та `BorderRadius.circular(10)`. Порожні клітинки — `SizedBox`
того ж розміру. Рядки складаються у `Column`, а комірки — у `Row`.
Зовнішній `Row` з `Expanded` розтягує майданчик на всю доступну ширину
екрана, тому використано всі віджети, потрібні за завданням.

## Скріншот

![Піксельна цифра 1](../screenshots/lab05_pixel_one.png)

## Запуск

```bash
cd lab05_pixel_one
flutter pub get
flutter run
```

## APK

`builds/lab05_pixel_one.apk`
""",
    True,
)

LABS[6] = (
    "Базові віджети для побудови інтерфейсу користувача",
    """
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
""",
    True,
)

LABS[7] = (
    "Stateless та Stateful віджети",
    """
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
""",
    True,
)

LABS[8] = (
    "Налаштування зовнішнього вигляду застосунку",
    """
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
""",
    True,
)

LABS[9] = (
    "Робота з формами",
    """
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
""",
    True,
)

LABS[10] = (
    "Реалізація навігації у додатку",
    """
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
""",
    True,
)

HTML_TEMPLATE = """<!DOCTYPE html>
<html lang="uk">
<head>
<meta charset="utf-8">
<title>Лабораторна робота №{num}</title>
<style>
  @page {{ size: A4; margin: 18mm 16mm; }}
  body {{ font-family: "DejaVu Sans", Arial, sans-serif; color: #1a1a1a;
          line-height: 1.5; font-size: 10.5pt; max-width: 820px; margin: 0 auto; }}
  h1 {{ font-size: 20pt; border-bottom: 3px solid #3f51b5; padding-bottom: 6px; }}
  h2 {{ font-size: 14pt; color: #303f9f; margin-top: 22px; }}
  h3 {{ font-size: 12pt; }}
  p {{ text-align: justify; }}
  table {{ border-collapse: collapse; width: 100%; margin: 10px 0; }}
  th, td {{ border: 1px solid #bdbdbd; padding: 6px 9px; text-align: left; }}
  th {{ background: #e8eaf6; }}
  code {{ background: #f2f2f2; padding: 1px 4px; border-radius: 3px; }}
  pre {{ background: #f7f7f7; border: 1px solid #ddd; padding: 10px;
         overflow-x: auto; font-size: 8.5pt; white-space: pre-wrap; }}
  img {{ max-width: 46%; max-height: 520px; display: inline-block;
         margin: 4px 1%; border: 1px solid #ddd; border-radius: 6px;
         vertical-align: top; }}
  a {{ color: #303f9f; word-break: break-all; }}
  hr {{ border: none; border-top: 1px solid #ddd; margin: 18px 0; }}
</style>
</head>
<body>
{body}
</body>
</html>
"""


def main() -> None:
    for num, (title, body, appetize_required) in LABS.items():
        md = build_lab(num, title, body, appetize_required)
        md_path = REPORTS / f"lab{num:02d}.md"
        md_path.write_text(md, encoding="utf-8")

        html_body = markdown.markdown(
            md,
            extensions=["fenced_code", "tables", "sane_lists"],
        )
        html_path = REPORTS / f"lab{num:02d}.html"
        html_path.write_text(
            HTML_TEMPLATE.format(num=num, body=html_body),
            encoding="utf-8",
        )
        print("wrote", md_path, "and", html_path)


if __name__ == "__main__":
    main()
