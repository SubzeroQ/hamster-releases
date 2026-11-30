# Hamster 🐹

**A little helper that lives in your Mac's notch.** Hover over the notch or press **⌃⌥Space**, and a black island
drops down with eight tools. When it's closed, all you see is a paw in the menu bar.

<p align="center"><img src="images/hero.png" width="848" alt="Hamster's island open under the notch, showing the clipboard history"></p>

<p align="center">
  <a href="https://github.com/SubzeroQ/hamster-releases/releases/latest/download/Hamster.dmg"><b>⬇&nbsp;Download Hamster.dmg</b></a><br>
  Free · Mac with Apple silicon · macOS 15 or later · <a href="#українською">Українською</a>
</p>

## Eight tools

- **Clipboard** ⌘1: everything you copied, text and images, with search and pins. Text in screenshots is recognized,
  so you can search it too. Items that password managers mark as hidden are never saved.
- **Tasks** ⌘2: today's list with reminders, as a notification and a banner under the notch.
- **Notes** ⌘3: quick notes; the first line is the title.
- **Translator** ⌘4: translates as you type with Apple's on-device translation, offline once a language is downloaded.
- **Time zones** ⌘5: clocks for the places you work with. Type a time in one zone and the others follow.
- **Shelf** ⌘6: drop files on the notch to keep them at hand for 24 hours.
- **Text from screen** ⌘7: press ⌃⌥T, select an area, and its text is copied.
- **Calculator** ⌘8: math as you type, units (`5 km in mi`) and about 160 currencies.

Three looks to choose from: Classic, Terminal and Retro Amp.

<p align="center"><img src="images/themes.png" width="848" alt="The Terminal theme with time zones and the Retro Amp theme with tasks"></p>

Hamster stays out of the way: when a video or an app is full screen, nothing shows at the notch. On a Mac without a
notch, the island drops from the top center of the screen.

## Private by design

No account, no server, no analytics: your notes, tasks and clipboard history stay on your Mac. Hamster goes online for
two things only: currency rates for the calculator (once or twice a day, nothing about you is sent, and you can turn
it off in Settings) and checking this page for updates.

macOS will ask for permission to send reminders and, for *Text from screen*, to record the screen. What Hamster reads
from the screen never leaves your Mac.

## Install

1. [Download Hamster.dmg](https://github.com/SubzeroQ/hamster-releases/releases/latest/download/Hamster.dmg), open it
   and drag **hamster** to **Applications**.
2. Open Hamster. The first time, macOS stops it, because Hamster isn't signed with an Apple Developer ID. Open
   **System Settings → Privacy & Security**, scroll down and click **Open Anyway**.
3. Look for the paw 🐾 in the menu bar.

If macOS says the app is damaged, or there's no **Open Anyway** button, paste this into Terminal and open Hamster again:

```bash
xattr -dr com.apple.quarantine /Applications/hamster.app
```

### Or in one line, from Terminal

```bash
curl -fsSL https://raw.githubusercontent.com/SubzeroQ/hamster-releases/main/install.sh | bash
```

The script checks your Mac, downloads the latest Hamster.dmg, verifies the app's signature, copies it to Applications
and opens it. No *Open Anyway* needed. [Read the script](install.sh) before you run it.

## Updates

Hamster checks for a new version once a day and installs it when you say so. To check right away: paw →
**Check for Updates…**. Your notes, tasks and clipboard history stay.

## Feedback

Found a bug or have an idea? [Open an issue](https://github.com/SubzeroQ/hamster-releases/issues).

This repo holds only the builds and the update feed (`appcast.xml` in each release); the source code is private.

---

## Українською

**Маленький помічник, який живе у вирізі екрана Mac.** Наведи мишу на виріз або натисни **⌃⌥Space**, і згори
опуститься чорний острів із вісьмома інструментами. Коли він закритий, видно лише лапку в рядку меню.

<p align="center"><img src="images/hero-uk.png" width="848" alt="Острів Hamster під вирізом з історією буфера"></p>

<p align="center">
  <a href="https://github.com/SubzeroQ/hamster-releases/releases/latest/download/Hamster.dmg"><b>⬇&nbsp;Завантажити Hamster.dmg</b></a><br>
  Безкоштовно · Mac на Apple Silicon · macOS 15 або новіша
</p>

### Вісім інструментів

- **Щічки** ⌘1: усе скопійоване, тексти й картинки, з пошуком і закріпленням. Текст на скріншотах
  розпізнається, тож по ньому теж можна шукати. Те, що менеджери паролів позначають як приховане, не зберігається.
- **Справи** ⌘2: список на сьогодні з нагадуваннями: сповіщення й банер під вирізом.
- **Записульки** ⌘3: швидкі нотатки, перший рядок стає заголовком.
- **Товмач** ⌘4: перекладає, поки друкуєш, на самому Mac; після завантаження мови працює й без інтернету.
- **Котра там?** ⌘5: час у містах і країнах, з якими працюєш. Впиши час в одному поясі, і решта підтягнуться.
- **Комора** ⌘6: перетягни файли на виріз, і вони будуть під рукою 24 години.
- **Вигризти текст** ⌘7: натисни ⌃⌥T, виділи ділянку екрана, і її текст скопіюється.
- **Рахівниця** ⌘8: рахує, поки друкуєш, переводить одиниці (`5 km in mi`) і близько 160 валют.

Три теми на вибір: Класична, Термінал і Ретро-плеєр.

<p align="center"><img src="images/themes-uk.png" width="848" alt="Тема «Термінал» з часовими поясами і тема «Ретро-плеєр» зі справами"></p>

Hamster не заважає: коли відео чи програма на весь екран, біля вирізу нічого не видно. На Mac без вирізу острів
з'являється вгорі по центру екрана.

### Приватність

Без облікового запису, без сервера й без аналітики: записульки, справи й історія буфера лишаються на твоєму Mac.
В інтернет Hamster ходить лише по дві речі: курси валют для Рахівниці (один-два рази на день, про тебе нічого не
надсилається, вимикається в налаштуваннях) і перевірка оновлень на цій сторінці.

macOS попросить дозвіл на сповіщення (для нагадувань) і на запис екрана (для «Вигризти текст»). Те, що Hamster
бачить на екрані, нікуди з твого Mac не йде.

### Як встановити

1. [Завантаж Hamster.dmg](https://github.com/SubzeroQ/hamster-releases/releases/latest/download/Hamster.dmg),
   відкрий його й перетягни **hamster** у **Applications** (Програми).
2. Запусти Hamster. Першого разу macOS його зупинить, бо Hamster не підписаний сертифікатом розробника Apple.
   Відкрий **Системні параметри → Приватність і безпека**, прогорни донизу й натисни **«Усе одно відкрити»**.
3. Шукай лапку 🐾 в рядку меню.

Якщо macOS пише, що застосунок пошкоджений, або кнопки «Усе одно відкрити» немає, встав у Термінал цю команду
й запусти Hamster ще раз:

```bash
xattr -dr com.apple.quarantine /Applications/hamster.app
```

#### Або одним рядком у Терміналі

```bash
curl -fsSL https://raw.githubusercontent.com/SubzeroQ/hamster-releases/main/install.sh | bash
```

Скрипт перевірить Mac, завантажить останній Hamster.dmg, перевірить підпис застосунку, скопіює його в Програми
й запустить. «Усе одно відкрити» не знадобиться. [Подивись скрипт](install.sh), перш ніж запускати.

### Оновлення

Раз на день Hamster перевіряє, чи є нова версія, і встановлює її, коли ти погодишся. Перевірити одразу: лапка →
**«Перевірити оновлення…»**. Записульки, справи й історія буфера нікуди не зникнуть.

### Відгуки

Є помилка чи ідея? [Напиши в Issues](https://github.com/SubzeroQ/hamster-releases/issues).

Тут лежать лише збірки й стрічка оновлень (`appcast.xml` у кожному релізі); вихідний код закритий.
