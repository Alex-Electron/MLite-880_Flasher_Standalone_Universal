# MLite-880 Firmware Changelog

Firmware author: **RX9CIM (Георгий)**.

Sources:
- «Технический чат - MLite-880» Telegram topic — discussion + occasional release notes by the author. Export window: 2026-02-03 — 2026-05-27.
- «Прошивки» Telegram topic — author's release-only posts (consolidated changelogs). Coverage: 2024-04-25 — 2026-05-27.
- Live Telegram MCP lookup via Hermes on 2026-10-12: MLite-880 firmware topic, posts from 2026-10-11 through 2026-10-12.
- Telegram post 490557 checked via its public embed on 2026-10-15; the downloaded 1.61 archive was checked locally.
- Read-only Telegram lookup through Hermes on ThinkPad on 2026-10-15: context of 1.61 post 490557 and later messages through the morning of October 15; author messages 490558, 490559 and 490561 establish the language-selection change.
- Read-only Telegram lookup through Hermes on ThinkPad on 2026-12-22: 1.62 archive and the author's Russian and English change lists (messages 512753–512759).
- Read-only Telegram lookup on 2026-12-29: RX9CIM's 1.63 archive (516483) and adjacent test request/change note (516484); English translation made with DeepL.
- Read-only Telegram lookup on 2026-12-30: RX9CIM's second 1.63 archive (516642), his preceding message (516625), the user report replying to the archive (516683) and the author's reply (516749); English translations made with DeepL.

All MLite-880 `.bin` files included in this repository are in [`Firmware/MLite-880/`](Firmware/MLite-880/). The [`Firmware/DSP4/`](Firmware/DSP4/) directory is reserved for a separate receiver family.

This document is NOT the flasher changelog — for that see [CHANGELOG.md](CHANGELOG.md).
This file collects what changed inside each firmware `.bin`, based on what the author wrote in the chat.

Each release section has an **English** block and a **Русский** block. Author's direct quotes are kept in Russian inside the Русский block; the English block paraphrases them. Author's naming is preserved: `1.20` and `1.2` mean the same build, same with `1.51`/`1.5`, etc.

Firmware files the author actually attached to the chat:

| Version | File name in chat | Message timestamp |
| ------- | ----------------- | ----------------- |
| 1.20 | `MLite_1_2_060226.zip` | 2026-02-19 15:27 (build dated 2026-02-06) |
| 1.30 | *— (not attached to chat; released on `malahiteam.com`)* | 2026-03-15 21:24 release post in «Прошивки» topic |
| 1.51 | `MLite880_1_51_180526.zip` | 2026-05-18 12:39 |
| 1.52 | `MLite880_1_52_190526.zip` | 2026-05-19 07:58 |
| 1.53 | `MLite880_1_53_210526.zip` | 2026-05-21 21:14 |
| 1.54 | `MLite880_1_54_250526.zip` | 2026-05-25 08:55 |
| 1.55 | `MLite880_1_55_270526.zip` | 2026-05-27 08:39 (re-upload) |
| 1.56 | `MLite880_1_56_020626.zip` | 2026-06-02 12:00 |
| 1.57 | `MLite880_1_57_080626.zip` | 2026-06-08 12:44 |
| 1.58 | `MLite880_1_58_110626.zip` | 2026-06-11 |
| 1.59 | `MLite880_v1.59_20260922.bin` (заводской пакет Manual-Flash; в чат перезалита 2026-09-22) | 2026-09-22 *(interim / промежуточная)* |
| 1.60 | `MLite880_1_60_021026_1016.zip`, `…_1325.zip`, `…_2044.zip` (three builds the same day; this repo has **2044**) | 2026-10-02 07:18 / 10:39 / 17:46 *(test / тестовая)* |
| 1.60 | `MLite880_1_60_111026.zip` (newer test build; this repo has the extracted BIN) | 2026-10-11 16:00:57 UTC *(test / тестовая)* |
| 1.61 | `MLite880_1_61_141026.zip` (this repo has the extracted BIN) | 2026-10-14 07:50:50 UTC |
| 1.62 | `MLite880_1_62_181226.zip` (this repo has the extracted BIN) | 2026-12-22 08:10:17 UTC |
| 1.63 | `MLite880_1_63_291226.zip` (this repo has the extracted BIN) | 2026-12-29 13:04:53 UTC *(test build)* |
| 1.63 | `MLite880_1_63_301226.zip` (newer build; this repo has the extracted BIN) | 2026-12-29 20:12:39 UTC |

Firmware 1.40 and 1.50 were never posted to the chat nor to «Прошивки» — the author calls both "interim" releases (1.40 was a factory-only build for new hardware, 1.50 leaked through the manufacturer and was effectively rolled into 1.51).

---

## [1.63] — 2026-12-30

### English

RX9CIM posted `MLite880_1_63_301226.zip` in the MLite-880 technical topic on 2026-12-29 at 20:12:39 UTC, without a caption. It is a different binary from the 2026-12-29 1.63 test build below. **The author published no change list for this build; receiver stability has not been validated by the repository maintainer.**

The author's message before the archive, translated into English with DeepL:

> I finally found the error

(2026-12-29 19:21:54 UTC, 51 minutes before the archive.)

User report in reply to the archive, translated with DeepL ("ATR" in the DeepL output corrected to "ATT"):

> I installed this firmware. I did not perform a factory reset. There are NO clicks when tuning to powerful stations on all evening shortwave broadcast bands, using an external antenna with a high output level, on the very same stations where clicks occurred (as shown earlier in all my videos). The ATT is set to zero.

Author's reply, translated with DeepL:

> You have strong signals and a good antenna; I didn't have that. But it's good that the firmware update fixed the clicking noise.

### Русский

RX9CIM опубликовал `MLite880_1_63_301226.zip` в техническом топике MLite-880 29.12.2026 в 20:12:39 UTC, без подписи. Это другой бинарный файл, чем тестовая сборка 1.63 от 29.12.2026 ниже. **Списка изменений к этой сборке автор не публиковал; стабильность на приёмнике сопровождающим репозитория не проверена.**

Сообщение автора перед архивом (29.12.2026 19:21:54 UTC, за 51 минуту до архива), дословно:

> Все таки нашел ошибку

Отзыв пользователя в ответ на архив, дословно:

> Установил эту прошивку. Сброс к заводским настройкам не делал. Щелчков НЕТ при перестройке по мощным станциям, на всех вечерних вещательных диапазонах КВ, со внешней антенной имеющей высокий выходной уровень, на тех же станциях, на которых были щелчки (показанные ранее на всех моих видео). АТТ по нулям.

Ответ автора, дословно:

> у вас мощные сигналы и хорошая антенна, у меня такого не было. Но хорошо что прошивка щелчки исправила

### File verification

- Repository file: `Firmware/MLite-880/MLite880_v1.63_20261230.bin`.
- Original BIN: `MLite880_1_63_301226.bin`; size: **2,097,152 bytes**.
- BIN SHA-256: `4051d02bece0e242a50a0b52cba1ae8305de0143e93064bdf248cb0ef091dca1`.
- BIN CRC32: `bbd7e1b5`.
- ZIP: `MLite880_1_63_301226.zip`; size: **1,673,887 bytes**.
- ZIP SHA-256: `560cde930627be63045f4635ffe5ee64e4cd7de0f5dca2052c543a00551727fa`.
- ZIP integrity checked; the BIN was extracted unchanged. **Receiver flashing was not performed.**
- [Author's archive](https://t.me/MalahitReceiver/409671/516642).
- [Author: "found the bug"](https://t.me/MalahitReceiver/409671/516625).
- [User report](https://t.me/MalahitReceiver/409671/516683).
- [Author's reply](https://t.me/MalahitReceiver/409671/516749).

---

## [1.63] — 2026-12-29

### English

RX9CIM posted `MLite880_1_63_291226.zip` in the MLite-880 technical topic on 2026-12-29 at 13:04:53 UTC. **Test build: the author asks users to test it; this is not a claim of receiver validation.** No separate 1.63 change-list attachment was found at publication time; the changelog below is the author's adjacent message, translated into English with DeepL:

> Please test this. The range of the S-meter has been increased. The SQL corresponds to the S-meter

### Русский

RX9CIM опубликовал `MLite880_1_63_291226.zip` в техническом топике MLite-880 29.12.2026 в 13:04:53 UTC. **Тестовая сборка: автор просит протестировать её; проверка на приёмнике этим не подтверждается.** Отдельного файла списка изменений 1.63 на момент публикации не найдено. Следующее сообщение автора, дословно:

> Прошу потестить. Увеличен диапазон S метра. SQL соответствует S метру

### File verification

- Repository file: `Firmware/MLite-880/MLite880_v1.63_20261229.bin`.
- Original BIN: `MLite880_1_63_291226.bin`; size: **2,097,152 bytes**.
- BIN SHA-256: `928bbb7e83c1910e46dd10b96cf57e058d73eb51591a9f2022d1b2311f90a4d8`.
- BIN CRC32: `9639c5e9`.
- ZIP: `MLite880_1_63_291226.zip`; size: **1,571,878 bytes**.
- ZIP SHA-256: `a9def226da88fe5d841fdbac24cf760abcb434fd7b7202f95ac94bf36507393e`.
- ZIP integrity checked; the BIN was extracted unchanged. **Receiver flashing was not performed.**
- [Author's archive](https://t.me/MalahitReceiver/409671/516483).
- [Author's test request and change note](https://t.me/MalahitReceiver/409671/516484).

---

## [1.62] — 2026-12-18

### English

RX9CIM posted `MLite880_1_62_181226.zip` together with a Russian and an English change list in the MLite-880 technical topic on 2026-12-22 (messages 512753, 512754), and the same files in the firmware topic (512757–512759; identical archive, SHA-256 match). **The author states that none of these changes has been tested on the receiver.**

Author's English change list (`Changelog_MLite880_1.62.txt`, verbatim; item 15 has no sub-items in the author's file):

> Changes since version 1.61 (25.10.2026). Version number 1.62 (SW_SUBVWERSION 62, global/global_value.h) was set on 30.11.2026.
> None of these changes has been tested on the receiver.
>
> 1. Time from RDS. New item in RADIO SETTINGS, page 4, item 1; it can be turned on or off. The clock is set from the RDS CT time stamp only after the next stamp arrives exactly one minute later.
> 2. USB/LSB settings "separate" or "shared". New item in RADIO SETTINGS, page 4, item 2. With "shared", USB and LSB use the same step, filter type and filter edges. The default is "separate".
> 3. CW decoder. Turned on in RADIO SETTINGS, page 4, item 3; works only in CW mode. Text scrolls across the screen from right to left, and an indicator in the corner lights up while the key is down.
> 4. Settings reset. RADIO SETTINGS, page 4, item 4, with confirmation. Presets, memory cells and equalizers are not affected by the reset.
> 5. SD card formatting. RADIO SETTINGS, page 4, item 5, with confirmation. The card is formatted as FAT16, FAT32 or exFAT depending on its size. Formatting will not start while recording or playback is running.
> 6. Pseudo-stereo. AUDIO SETTINGS, page 4, item 1. Works in AM, SAM, CW, USB and LSB, and only on headphones.
> 7. Scanning of the airband and 2 m in AM and NFM. The scan step is taken from the preset, including 8.33 kHz. A station is any signal above the SQL threshold. OTHER SETTINGS, item 2 is now called "AM/2m".
> 8. S-meter in S-units. A new "S0…S9+NN" view was added, so there are now four views: off, bar, dBm, S-units.
> 9. Key D on the main screen. If the backlight is at full brightness, D turns it off. If the backlight is dimmed or off, D or any other key turns it on.
> 10. The encoder button in menus works like D (exit or cancel). During playback in Record it keeps its own functions.
> 11. Settings by encoder. The encoder now changes the menu language, S-meter view, antenna type, WFM de-emphasis and attenuator. The attenuator can also be cycled with the button: 0 → 6 → … → 36 dB.
> 12. Factory defaults for the SAM, NFM and WFM filters. They used to be zero, and WFM sounded muffled.
> 13. The 8.33 kHz step no longer breaks the ICAO channel grid. Previously at 124.950 MHz the step got stuck or skipped a channel.
> 14. AM and SAM now share the same step.
> 15. Fixed software errors in frequency entry from the keypad:
> 16. GEN no longer loses WFM after a reboot. At the upper edge of a preset, for example 108.0 MHz, GEN mode is no longer written into the preset.
> 17. "Sticky" preset: the selected preset stays active as long as the frequency is within its limits.
> 18. A memory cell applies its own mode and also the attenuator. The attenuator used to be stored but not applied.
> 19. Memory cell menu:
>     - scrolling no longer changes the step and filter of other modes and no longer writes the previewed cell to FRAM;
>     - after a cell is deleted, the deleted cell is no longer heard;
>     - the SQL threshold check of a cell has been fixed.
> 20. Year 2149 on the SD3078 clock. If the chip reports a power loss or holds garbage, a default date is set at startup. In the date menu the year is limited to 2099, and the month and day to at least 1.
> 21. A bad SD card no longer makes the receiver restart in a loop at startup through the watchdog.
> 22. Silence in WFM recordings. Previously in WFM the level indicator showed a signal while silence was written to the file. Fixed. The WAV header also no longer loses the last block.

File in this repo: [`Firmware/MLite-880/MLite880_v1.62_20261218.bin`](Firmware/MLite-880/MLite880_v1.62_20261218.bin), identical to `MLite880_1_62_181226.bin` extracted from the downloaded ZIP. Size: **2,097,152 bytes**; SHA-256: `bf89597c76245fcd1b098ebbb73bda709c19240b7e12cc4a9516e83c86ada4db`; CRC32: `0xE7AAE5C1`.

Source archive SHA-256: `0330318ded7439b95d7927feb17902220aa6548db350633a1f9165bac84c0850`. Archive integrity passed. Receiver flashing was not performed for this addition.

Sources: [author's archive](https://t.me/MalahitReceiver/409671/512754), [Russian change list](https://t.me/MalahitReceiver/409671/512753), [English change list](https://t.me/MalahitReceiver/212201/512758).

### Русский

RX9CIM выложил `MLite880_1_62_181226.zip` вместе со списками изменений на русском и английском в технической теме MLite-880 22 декабря 2026 года (сообщения 512753, 512754) и те же файлы в разделе прошивок (512757–512759; архив идентичен, SHA-256 совпадает). **Автор пишет, что ни одна из правок на приёмнике не проверялась.**

Перечень изменений автора (`Перечень изменений_MLite880_1.62.txt`, дословно; у пункта 15 в файле автора нет подпунктов):

> Изменения после версии 1.61 (25.10.2026). Номер 1.62 (SW_SUBVWERSION 62, global/global_value.h) установлен 30.11.2026.
> Ни одна из правок на приёмнике не проверялась.
>
> 1. Время по RDS. Новый пункт RADIO SETTINGS, стр. 4, п. 1, можно включить или выключить. Часы ставятся по метке RDS CT только после того, как следующая метка пришла ровно через минуту.
> 2. Настройки USB/LSB «разные» или «одинаковые». Новый пункт RADIO SETTINGS, стр. 4, п. 2. При «одинаковых» у USB и LSB общие шаг, тип фильтра и границы фильтров. По умолчанию стоит «разные».
> 3. Декодер CW. Включается в RADIO SETTINGS, стр. 4, п. 3, работает только в режиме CW. На экране справа налево бежит текст, в углу горит индикатор нажатия ключа.
> 4. Сброс настроек. RADIO SETTINGS, стр. 4, п. 4, с подтверждением. Пресеты, ячейки памяти и эквалайзеры сброс не затрагивает.
> 5. Форматирование SD-карты. RADIO SETTINGS, стр. 4, п. 5, с подтверждением. Карта форматируется в FAT16, FAT32 или exFAT в зависимости от размера. Во время записи или воспроизведения форматирование не запустится.
> 6. Псевдостерео. AUDIO SETTINGS, стр. 4, п. 1. Работает в AM, SAM, CW, USB и LSB, и только в наушниках.
> 7. Сканирование авиадиапазона и 2 м в AM и NFM. Шаг сканирования берётся из пресета, включая 8,33 кГц. Станцией считается сигнал выше порога SQL. Пункт OTHER SETTINGS, п. 2 теперь называется «AM/2m».
> 8. S-метр в баллах. Добавлен вид «S0…S9+NN», теперь видов четыре: выкл., шкала, dBm, баллы.
> 9. Клавиша D на главном экране. Если подсветка горит в полную силу, D её гасит. Если подсветка притушена или погасла, D и любая другая клавиша её включают.
> 10. Кнопка энкодера в меню работает как D (выход или отмена). При воспроизведении в Record у неё остаются свои функции.
> 11. Настройки энкодером. Энкодером теперь меняются язык меню, вид S-метра, тип антенны, деэмфазис WFM и аттенюатор. Аттенюатор и кнопкой переключается по кругу: 0 → 6 → … → 36 дБ.
> 12. Заводские значения фильтров SAM, NFM и WFM. Раньше там были нули, и WFM звучал глухо.
> 13. Шаг 8,33 кГц больше не сбивает сетку ICAO. Раньше на 124,950 МГц шаг залипал или проскакивал канал.
> 14. AM и SAM теперь используют общий шаг.
> 15. Исправлены программные ошибки при вводе частоты с клавиатуры:
> 16. GEN не теряет WFM после перезагрузки. На верхней границе пресета, например 108,0 МГц, режим GEN больше не записывается в пресет.
> 17. Пресет «липкий»: выбранный пресет держится, пока частота внутри его границ.
> 18. Ячейка памяти применяет свой режим, а также аттенюатор. Аттенюатор раньше хранился, но не применялся.
> 19. Меню ячеек:
>     - листание больше не меняет шаг и фильтр других режимов и не записывает просмотренную ячейку во FRAM;
>     - после удаления ячейки больше не звучит удалённая;
>     - порог SQL при проверке ячейки исправлен.
> 20. Год 2149 у часов SD3078. Если микросхема сообщает о потере питания или в ней мусор, при старте ставится дата по умолчанию. В меню даты год ограничен 2099, месяц и день — не меньше 1.
> 21. Плохая SD-карта больше не перезапускает приёмник по кругу при старте через сторожевой таймер.
> 22. Тишина в записи WFM. Раньше в WFM индикатор уровня показывал сигнал, а в файл писалась тишина. Исправлено. Заодно в заголовке WAV теперь не теряется последний блок.

Файл в репозитории: [`Firmware/MLite-880/MLite880_v1.62_20261218.bin`](Firmware/MLite-880/MLite880_v1.62_20261218.bin), побайтно совпадает с `MLite880_1_62_181226.bin` из скачанного ZIP. Размер: **2 097 152 байта**; SHA-256: `bf89597c76245fcd1b098ebbb73bda709c19240b7e12cc4a9516e83c86ada4db`; CRC32: `0xE7AAE5C1`.

SHA-256 исходного архива: `0330318ded7439b95d7927feb17902220aa6548db350633a1f9165bac84c0850`. Целостность архива проверена. Прошивка приёмника при добавлении не выполнялась.

Источники: [архив автора](https://t.me/MalahitReceiver/409671/512754), [перечень изменений](https://t.me/MalahitReceiver/409671/512753), [английский список](https://t.me/MalahitReceiver/212201/512758).

---

## [1.61] — 2026-10-14

### English

RX9CIM posted `MLite880_1_61_141026.zip` in the MLite-880 technical topic on 2026-10-14. The archive post itself has no caption, but the author described the change immediately afterward:

- **Interface language selection**, located in the **Visual** menu (author messages 490558 at 07:51:05 UTC and 490559 at 07:51:14 UTC).
- In response to a user's concern about finding the setting after switching to Chinese, the author explained that the **selector entry is labelled in three languages** (490561, 07:53:23 UTC). This describes the entry label; it is not an independently verified enumeration of the available language choices.

User reports, separate from the author's notes: Boris/Barys confirmed that language switching works (490727, 2026-10-14). OA7EKY reported receiving two DRM30 stations in Peru with 1.61 (490785, 2026-10-15). The reception report does not establish a new DRM feature in 1.61, since DRM was already present in 1.60. No complete author changelog or additional confirmed 1.61 fixes was found in the checked context.

File in this repo: [`Firmware/MLite-880/MLite880_v1.61_20261014.bin`](Firmware/MLite-880/MLite880_v1.61_20261014.bin), identical to `MLite880_1_61_141026.bin` extracted from the downloaded ZIP. Size: **2,097,152 bytes**; SHA-256: `58364536d07f925cdde3c353926c238d948b62ae86a32d7cf46a518eec7c57bf`; CRC32: `0x6D84E063`.

Source archive SHA-256: `84d4a18e00b741f24bb004fe9909d0d1fbadb5e2a49dcbc5a2b7b82cf45d0e56`. Archive integrity passed, and the project copy matches the copy in Telegram Desktop downloads. Receiver flashing was not performed for this addition.

Sources: [author's archive](https://t.me/MalahitReceiver/409671/490557), [language-selection announcement](https://t.me/MalahitReceiver/409671/490558), [Visual menu location](https://t.me/MalahitReceiver/409671/490559), [trilingual entry label](https://t.me/MalahitReceiver/409671/490561), [user language test](https://t.me/MalahitReceiver/409671/490727), [user DRM30 report](https://t.me/MalahitReceiver/409671/490785).

### Русский

RX9CIM выложил `MLite880_1_61_141026.zip` в технической теме MLite-880 14 октября 2026 года. Сам пост с архивом не содержит подписи, но сразу после него автор описал изменение:

- **Выбор языка интерфейса**: «Посмотрите прошивку с выбором языка» (490558, 07:51:05 UTC). Настройка находится **в меню Visual** (490559, 07:51:14 UTC).
- На замечание о том, как найти настройку после переключения на китайский, автор ответил: «На этот случай пункт назван на трех языках» (490561, 07:53:23 UTC). Речь о подписи пункта; по этой фразе не устанавливается полный список доступных языков.

Пользовательские сообщения, отдельно от слов автора: Борис / Barys подтвердил работу переключения языка (490727, 14 октября). OA7EKY сообщил о приёме двух станций DRM30 в Перу на 1.61 (490785, 15 октября). Этот отчёт не доказывает новую функцию DRM именно в 1.61: DRM уже был в 1.60. Полного списка изменений автора и других подтверждённых исправлений именно 1.61 в проверенном контексте не найдено.

Файл в репозитории: [`Firmware/MLite-880/MLite880_v1.61_20261014.bin`](Firmware/MLite-880/MLite880_v1.61_20261014.bin), побайтно совпадает с `MLite880_1_61_141026.bin` из скачанного ZIP. Размер: **2 097 152 байта**; SHA-256: `58364536d07f925cdde3c353926c238d948b62ae86a32d7cf46a518eec7c57bf`; CRC32: `0x6D84E063`.

SHA-256 исходного архива: `84d4a18e00b741f24bb004fe9909d0d1fbadb5e2a49dcbc5a2b7b82cf45d0e56`. Целостность архива проверена; копия в папке проекта совпадает с копией в загрузках Telegram Desktop. Прошивка приёмника при добавлении не выполнялась.

Источники: [архив автора](https://t.me/MalahitReceiver/409671/490557), [анонс выбора языка](https://t.me/MalahitReceiver/409671/490558), [расположение в Visual](https://t.me/MalahitReceiver/409671/490559), [подпись пункта на трёх языках](https://t.me/MalahitReceiver/409671/490561), [проверка языка пользователем](https://t.me/MalahitReceiver/409671/490727), [пользовательский отчёт DRM30](https://t.me/MalahitReceiver/409671/490785).

---

## [1.60] — 2026-10-11 (test build / тестовая сборка)

### English

RX9CIM posted a new file and asked users to test it after a request for better medium-wave DRM reception. The user specified **DRM Mode A, 9 kHz bandwidth and 400 ms short interleaving**, and supplied 1062 kHz test recordings. RX9CIM did **not** publish a formal change list for this build in the checked messages. The BIN differs from the 2026-10-02 `2044` build; the binary comparison alone cannot identify functional changes.

User reports, **not author release notes**: Cotin Fan reported successful medium-wave DRM decoding on 1386 kHz on 2026-10-11 and 1062 kHz on 2026-10-12. The request, new test build and subsequent reports support improved reception of this Mode A signal; they do not establish performance across other stations or receivers.

File in this repo: `MLite880_v1.60_20261011.bin` = `MLite880_1_60_111026.bin` extracted from the downloaded `MLite880_1_60_111026.zip`; size 2,097,152 bytes, SHA-256 `fefd9d954e898b9693fab6c27024cc37f5d1347b33f74e3b335e009a23222f30`, CRC32 `0xA1332710`.

Sources: [Mode A user request](https://t.me/MalahitReceiver/489011), [author's ZIP post](https://t.me/MalahitReceiver/489206), [author's test request](https://t.me/MalahitReceiver/489209), [1386 kHz user report](https://t.me/MalahitReceiver/489231), [1062 kHz user report](https://t.me/MalahitReceiver/489281).

### Русский

После просьбы улучшить приём DRM на средних волнах RX9CIM выложил новый файл и попросил его проверить. Пользователь уточнил формат сигнала: **DRM Mode A, полоса 9 кГц и короткое перемежение 400 мс**, и передал записи на 1062 кГц. **Формального списка изменений для этой сборки** в проверенных сообщениях **нет**. BIN отличается от сборки `2044` от 2 октября, но побайтное сравнение не позволяет установить, какие функции изменились.

Сообщения пользователя, **не авторское описание релиза**: Cotin Fan сообщил об успешном декодировании DRM на средних волнах 1386 кГц 11 октября и 1062 кГц 12 октября. Последовательность «запрос → тестовая сборка → успешные проверки» подтверждает улучшение приёма такого сигнала Mode A, но не позволяет судить о работе на других станциях и экземплярах приёмника.

Файл в репозитории: `MLite880_v1.60_20261011.bin` = `MLite880_1_60_111026.bin` из скачанного `MLite880_1_60_111026.zip`; размер 2 097 152 байта, SHA-256 `fefd9d954e898b9693fab6c27024cc37f5d1347b33f74e3b335e009a23222f30`, CRC32 `0xA1332710`.

Источники: [запрос пользователя о Mode A](https://t.me/MalahitReceiver/489011), [ZIP-архив автора](https://t.me/MalahitReceiver/489206), [просьба автора проверить](https://t.me/MalahitReceiver/489209), [сообщение пользователя о 1386 кГц](https://t.me/MalahitReceiver/489231), [сообщение пользователя о 1062 кГц](https://t.me/MalahitReceiver/489281).

---

## [1.60] — 2026-10-02 (test build 2044 / тестовая сборка 2044)

### English
**DRM reception arrives.** The author posted 1.60 as a test build and asked users to test it, warning that it "may contain many bugs" (RX9CIM, 2026-10-02 07:20):
- **New: DRM mode** with the AAC, AAC+ (HE-AAC) and **xHE-AAC** codecs, **mono** output (the 880 has no stereo).
- Recorder files are now sorted by date, newest first.
- Fixed: USB audio on macOS.

Three builds were posted the same day; this repo carries the last one, **build 2044**:
- `1016` (07:18) — the first test build.
- `1325` (10:39) — "sample rate and resampler were not supported; fixed" (stations whose DRM audio stayed silent).
- `2044` (17:46) — posted with "check it"; the author plans to add IQ recording next so users can send recordings of stations that still do not play.

Known issues reported in the chat on 2026-10-02 (not confirmed by the author): the NR on/off button does not work after power-on until NR is toggled once in the menu (a long press on NR also works); the NR icon sometimes does not appear — users suspect a conflict with switching AM ↔ DRM in Menu 2; occasional freeze/reboot when DRM is switched on; audio drops out on weak DRM signals, and some stations decode without sound (e.g. 13835, 9780 kHz) — the author asks for reports and IQ recordings, since not every codec variant is in the firmware.

File in this repo: `MLite880_v1.60_20261002.bin` = `MLite880_1_60_021026_2044.bin` from the chat, SHA-256 `db0a1451685b6bc081426255698b272a4bd88c91b6a6b3d2bbf264048d0391c8`, CRC32 `0x9645BBDF`.
Other builds of the same day (not in this repo): `…_1016.bin` SHA-256 `ae1521cb75d19ca6039a983ec41bca313cad80d627a1a0616856893604f3217b`; `…_1325.bin` SHA-256 `0df54444f1e6827355a23c1bea45da0a0b7b9bfdc086a8c0de6851f2eb9f0f5b`.

Sources: build 2044 <https://t.me/MalahitReceiver/409671/486367>; release note <https://t.me/MalahitReceiver/409671/486214>; build 1325 note <https://t.me/MalahitReceiver/409671/486257>; build 1016 <https://t.me/MalahitReceiver/409671/486213>.

### Русский
**Появился приём DRM.** Автор выложил 1.60 как тестовую сборку и попросил потестировать, предупредив: «прошивка может содержать много багов» (RX9CIM, 2026-10-02 07:20):
- **Новое: режим DRM**, кодеки AAC, AAC+ (HE-AAC) и **xHE-AAC**, выход **моно** (стерео в 880 нет).
- Сортировка файлов рекордера — по дате, самый свежий сверху.
- Исправлено: работа аудио по USB на macOS.

В тот же день выложены три сборки; в этом репозитории последняя, **2044**:
- `1016` (07:18) — первая тестовая.
- `1325` (10:39) — «не поддерживался сэмплрейт и ресэмплер. Доработал» (станции, где DRM декодировался без звука).
- `2044` (17:46) — «Проверьте»; дальше автор планирует добавить запись IQ, чтобы присылать записи станций, которые ещё не звучат.

Замечания пользователей в чате 2026-10-02 (автором не подтверждены): кнопка вкл/выкл NR после включения приёмника не работает, пока не переключить NR в меню (помогает и долгое нажатие NR); значок NR иногда не появляется — пользователи связывают это с переключением AM ↔ DRM в меню 2; временами зависает и перезагружается при включении DRM; на слабом сигнале DRM звук прерывается, часть станций декодируется без звука (например 13835, 9780 кГц) — автор просит сообщать о таких и присылать IQ-записи: в прошивку вошли не все варианты кодеков.

Файл в этом репозитории: `MLite880_v1.60_20261002.bin` = `MLite880_1_60_021026_2044.bin` из чата, SHA-256 `db0a1451685b6bc081426255698b272a4bd88c91b6a6b3d2bbf264048d0391c8`, CRC32 `0x9645BBDF`.
Другие сборки того же дня (в репозитории нет): `…_1016.bin` SHA-256 `ae1521cb75d19ca6039a983ec41bca313cad80d627a1a0616856893604f3217b`; `…_1325.bin` SHA-256 `0df54444f1e6827355a23c1bea45da0a0b7b9bfdc086a8c0de6851f2eb9f0f5b`.

Источники: сборка 2044 <https://t.me/MalahitReceiver/409671/486367>; описание выпуска <https://t.me/MalahitReceiver/409671/486214>; заметка к 1325 <https://t.me/MalahitReceiver/409671/486257>; сборка 1016 <https://t.me/MalahitReceiver/409671/486213>.

---

## [1.59] — 2026-09-22 (interim / промежуточная)

### English

Released: **2026-09-22**, effectively. This is an **interim** build, not a full public release: 1.59 went out through the vendor's Firmware Downloader / `elecevolve.com`, **not** through an RX9CIM post in the «Прошивки» topic. On 2026-09-19 the author stated directly that 1.59 is an interim build already shipping on a factory batch and that he did not intend to publish it widely; it was first noticed on 2026-09-22 when the MLite Firmware Downloader began offering 1.5.9, and re-uploaded to the chat the same day. **No official changelog was published.** Known changes, from the author's remarks and user reports:

- **PC connection with HDSDR now works.** The IQ40 band was opened, so Windows enumerates the 880 as **two devices** (audio + IQ) correctly. In 1.58 only one was recognised; the second showed a yellow exclamation mark.
- Menu **typo fixes**, updated documentation (**Product manual V22**) and a new installer (**MLite-880_Setup.exe**).
- **No DRM reception** in 1.59 — it is promised for **1.6.0**.

File in this repo (`MLite880_v1.59_20260922.bin`) is the vendor **Universal Firmware Package (Manual Flash) V159**, SHA-256 `9418cf2f736f9a9bcf0aefd257f0730d1a612adad83da79d58e70b57aae76cc4`.

Sources: chat re-upload of the file (2026-09-22) <https://t.me/MalahitReceiver/409671/482901>; author's "interim" note (RX9CIM, 2026-09-19) <https://t.me/MalahitReceiver/409671/481832>; official download page <https://elecevolve.com/download/mlite-880>.

### Русский

Дата выпуска: **2026-09-22** (фактически). Это **промежуточная** сборка, а не полноценный публичный релиз: 1.59 вышла через фирменный Firmware Downloader / `elecevolve.com`, **а не** постом RX9CIM в теме «Прошивки». 2026-09-19 автор прямо сказал, что 1.59 — промежуточная, уже стоит на заводской партии, и в общий доступ он её выкладывать не хотел; замечена 2026-09-22, когда MLite Firmware Downloader начал предлагать 1.5.9, в тот же день перезалита в чат. **Официального changelog не публиковали.** Известные изменения — со слов автора и по отчётам пользователей:

- **Заработало подключение к ПК с HDSDR.** Открыта полоса IQ40 — теперь Windows видит 880 как **два устройства** (аудио + IQ) корректно. В 1.58 распознавалось только одно, у второго висел жёлтый восклицательный знак.
- Правки **опечаток в меню**, обновлённая документация (**Product manual V22**) и новый установщик (**MLite-880_Setup.exe**).
- **DRM-приёма в 1.59 нет** — обещан в **1.6.0**.

Файл в этом репозитории (`MLite880_v1.59_20260922.bin`) — заводской **Universal Firmware Package (Manual Flash) V159**, SHA-256 `9418cf2f736f9a9bcf0aefd257f0730d1a612adad83da79d58e70b57aae76cc4`.

Источники: перезалив файла в чат (2026-09-22) <https://t.me/MalahitReceiver/409671/482901>; заметка автора о промежуточном статусе (RX9CIM, 2026-09-19) <https://t.me/MalahitReceiver/409671/481832>; официальная страница загрузки <https://elecevolve.com/download/mlite-880>.

---

## [1.58] — 2026-06-11

### English

Released: 2026-06-11 (build `MLite880_1_58_110626`). Author's release notes (posted in the «Прошивки» topic, 2026-06-15):

- Fixed an **OIRT** bug.
- Minor preset fixes.
- Added an **activity (sleep) timer** under **Menu 1** — once the set time elapses the receiver switches off, dropping its power draw to the lowest possible level.
- **Battery voltage** is now shown in the **About** menu.

### Русский

Дата выпуска: 2026-06-11 (сборка `MLite880_1_58_110626`). Заметки автора (тема «Прошивки», 2026-06-15):

- Исправлен баг с **ОИРТ**.
- Мелкие правки по пресетам.
- В **меню 1** добавлен **таймер активности** — по истечении заданного времени приёмник выключится, его потребление снизится до минимально возможного.
- В меню **About** добавлено отображение **напряжения батареи**.

Цитата автора:
> Поправлен баг с oirt, еще кое чего с пресетами по мелочи. Добавлен таймер активности в меню 1 — по истечении заданного времени приемник выключится — его потребление будет снижено до минимально возможного. В меню about добавлено напряжение батареи.

---

## [1.57] — 2026-06-08

### English

Author's release post: 2026-06-08.

The author did not publish a detailed changelog for this build. His summary:
- Bug fixes.
- Performance improvements.

### Русский

Релизное сообщение автора: 2026-06-08.

Подробный список изменений автор не публиковал. Его краткое резюме:
- Исправлены баги.
- Улучшена производительность.

---

## [1.56] — 2026-06-02

### English

Author's release post: 2026-06-02.

**Added:**
- SAMU and SAML modes added. Switch using button 9 in menu 2 (select SAM first, then cycle through SAM, SAMU, SAML).
- Menu 0: "GEN" function added to return to the frequency, modulation, and step settings used before selecting a preset.
- Menu 1, page 1, item 4: option to toggle whether presets are used when entering frequency.
- Menu "About": now displays the hardware version.

**Changed:**
- Encoder auto-reset: if in "Volume" mode, it automatically returns to "Frequency" mode after 5 seconds of inactivity. Note: if Volume mode was entered using the `#` key, the auto-reset is disabled.
- S-meter accuracy improved (though it remains an indicative "posometer").
- Preset editing remains restricted to menu 0 only.

### Русский

Релизное сообщение автора: 2026-06-02.

**Добавлено:**
- Добавлены режимы SAMU и SAML. Переключаются кнопкой 9 в меню 2 (сначала нужно выбрать SAM, а затем — конкретный тип: SAM, SAMU, SAML).
- В меню 0 добавлена функция GEN — возврат к частоте, модуляции и шагу, которые были до выбора пресета.
- В меню 1 (стр. 1, пункт 4) добавлена настройка: использовать ли пресеты при вводе частоты.
- В меню About теперь указывается версия железа.

**Изменено:**
- Сброс энкодера: если установлен режим ГРОМКОСТЬ, через 5 секунд бездействия он автоматически переключается в режим ЧАСТОТА. Если режим ГРОМКОСТЬ был выбран кнопкой `#`, автосброс не происходит.
- Повышена точность S-метра (остаётся оценочным «показометром»).
- Редактирование пресетов по-прежнему доступно только при их выборе через меню 0.

---

## [1.55] — 2026-05-27

### English

Author's release post: 2026-05-27 07:38:41.

**Added:**
- Presets: new "Another bands" tab with pirate radio bands.
- Presets: NOAA band added.

**Changed:**
- MW preset extended to 510–1710 kHz. Scan step is 10 kHz when the preset itself is configured for 10 kHz, otherwise 9 kHz.
- The archive now contains `.hex` instead of `.bin` — the author says this was done "so that some people don't run into address issues in Cube" (RX9CIM, 2026-05-27 07:59).

**Fixed:**
- Preset handling (the author reminds users that presets can only be edited when called from menu 0).
- Reception on 108 MHz.
- The letter "P" in the font.

### Русский

Релизное сообщение автора: 2026-05-27 07:38:41.

**Добавлено:**
- В пресетах добавлена вкладка «Another bands» с пиратскими диапазонами.
- В пресеты добавлен диапазон NOAA.

**Изменено:**
- Расширен пресет MW: теперь 510–1710 кГц. Если в пресете установлен шаг 10 кГц — сканирование идёт с шагом 10 кГц, в иных случаях — 9 кГц.
- В архив вложен `*.hex` вместо `*.bin` — «специально сделано, чтобы у некоторых не было проблем с адресами в Cube» (RX9CIM, 2026-05-27 07:59).

**Исправлено:**
- Ошибка при работе с пресетами (напоминание автора: пресеты можно редактировать только выбрав их в меню 0).
- Ошибка приёма на частоте 108 МГц.
- Буква «P» в шрифте.

---

## [1.54] — 2026-05-25

### English

Author's release post: 2026-05-25 08:58:32 (file attached at 08:55).

**Added:**
- Extra encoder speed when holding `*`.
- Band labels displayed below the battery icon ("25 m", "31 m", etc.).

**Changed:**
- Preset handling only takes effect when the preset is invoked from menu 0. In that case step, modulation and frequency are saved into the preset; otherwise they are not.

**Fixed:**
- The 108 MHz reception bug.
- The "step in presets" bug (mentioned earlier in the chat).

### Русский

Релизное сообщение автора: 2026-05-25 08:58:32 (файл выложен в 08:55).

**Добавлено:**
- Экстра-скорость энкодера при нажатии «*».
- Отображение диапазонов под знаком батарейки (метровые обозначения «25 m», «31 m» и т.п.).

**Изменено:**
- Работа с пресетами осуществляется только при вызове пресета из меню 0. Если пресет вызывался из меню 0, то шаг, модуляция и частота в нём будут сохраняться, иначе — не будут.

**Исправлено:**
- Баг с частотой 108 МГц.
- Баг с сохранением шага в пресетах (упоминался в чате ранее).

---

## [1.53] — 2026-05-21

### English

Author's release post: 2026-05-21 21:04:07 (file attached at 21:14).

**Fixed:**
- A memory-handling bug.
- Presets — saving should now work.
- Entering 133.2 (MHz).

**Known issues reported in the chat:**
- Right after the release users reported a 108 MHz FM bug — no signal exactly at 108.000, but it appears at 107.995. Author: "That's what caused the lockup in the firmware."
- A user on 2026-05-24 21:03 confirms the same 108 MHz bug existed in 1.52.

### Русский

Релизное сообщение автора: 2026-05-21 21:04:07 (файл выложен в 21:14).

**Исправлено:**
- Баг с памятью.
- Пресеты — теперь сохранение должно работать.
- Баг с вводом 133.2 (МГц).

**Известные проблемы (по чату):**
- Пользователи сразу после релиза сообщили о баге с частотой 108 МГц на FM (отсутствие сигнала ровно на 108.000, появляется на 107.995). Автор: «Это и вызвало клинч в прошивке.»
- 2026-05-24 21:03 пользователь подтверждает: тот же баг 108 МГц был и в 1.52.

---

## [1.52] — 2026-05-19

### English

Initial release in the Tech chat: 2026-05-19 07:57:51 — "Looks like the menu 8 bug is fixed" (RX9CIM), file attached at 07:58:00, no details.

Author later posted a consolidated cumulative changelog in the «Прошивки» topic on 2026-05-20 10:14:25 — same full feature list as the 1.51 release post above, and one explicit delta against 1.51:

**Fixed (vs. 1.51):**
- Memory-cell handling bug.

**Known issues:**
- A "preset step" bug surfaced shortly after release in 1.52/1.53 (per the author on 2026-05-24 22:48: "was mentioned in the chat earlier, almost right away").

### Русский

Первое сообщение в Тех. чате: 2026-05-19 07:57:51 — «Вроде баг при работе с меню 8 устранил» (RX9CIM), файл выложен в 07:58:00, без деталей.

Автор позже выложил накопительный changelog в topic «Прошивки» 2026-05-20 10:14:25 — тот же полный список фич, что и в релиз-посте 1.51 выше, плюс одно явное отличие от 1.51:

**Исправлено (vs. 1.51):**
- Ошибка при работе с ячейками памяти.

**Известные проблемы:**
- Позже выяснился баг с шагом в 1.52/53 (по словам автора 2026-05-24 22:48 «писалось ранее в чате, почти сразу же»).

---

## [1.51] — 2026-05-18

### English

Author's release post: 2026-05-18 12:39:00 (file attached at 12:39:10). This is the first official stable build of the 1.5 branch, posted with a consolidated changelog "relative to 1.3":

**Added:**
- One more brightness-control mode — manual.
- Encoder switching can now also be triggered with the `#` key.
- Recording is disabled while SQL (Squelch) is active.
- In menu 8, you can preview memory cells while scrolling through them.
- In menu 8, direct numeric input of a cell number.
- In menu 8, ability to re-save a cell.
- Frequency range extended up to 165 MHz ("this is beyond the rated range; sensitivity above 148 MHz drops, that's expected").

**Changed:**
- Cursor direction reversed when navigating the list in menu 7.
- Firmware is now universal — for all hardware revisions (the 1.3 branch for old hardware and the 1.4 branch for new hardware were merged).

**Fixed:**
- Recorder file-naming bug.
- "Out of preset band range" bug.
- Frequency offset in CW mode.
- Receiver hang when trying to play a zero-size file.

### Русский

Релизное сообщение автора: 2026-05-18 12:39:00 (файл выложен в 12:39:10). Это первая официальная стабильная сборка ветки 1.5, расписана как сводный changelog «относительно версии 1.3»:

**Добавлено:**
- Добавлен ещё один пункт регулировки яркости — ручной режим.
- Добавлено дублирование переключения энкодера кнопкой `#`.
- Добавлено отключение записи при работе SQL (Squelch).
- Добавлена возможность прослушивания ячеек памяти при переборе ячеек в меню 8.
- При работе в меню 8 добавлена возможность прямого ввода номера ячейки.
- Добавлена возможность пересохранения ячейки в меню 8.
- Частотный диапазон расширен до 165 МГц («это за пределами заявленных частот, чувствительность выше 148 МГц снижается и это нормально»).

**Изменено:**
- Изменено направление перемещения курсора при работе со списком в меню 7.
- Прошивка универсальная — для всех версий схемотехники (объединение веток 1.3 для старого железа и 1.4 для нового).

**Исправлено:**
- Ошибка наименования файлов в рекордере.
- Баг с выходом за границы пресетов диапазонов.
- Частотный сдвиг в режиме CW.
- Баг с зависанием приёмника при попытке воспроизведения файла с нулевым размером.

---

## [1.50] — 2026-05-09

### English

Interim release. No detailed release post.

- 2026-05-09 16:13:10 RX9CIM: "1.5 is OK to install. Two sources — me and elecevolve. Changelog will come after the holidays."
- Later in chat RX9CIM clarifies: "1.5 is currently only at the Chinese side and flashes with the utility I gave you a link to. The whole 1.5 mess happened because the Chinese received and posted the firmware before the weekend. I forgot to warn them not to post and to wait for workdays."
- File not posted to Telegram. The standalone changelog never materialised — its content effectively rolled into 1.51.

**Known issues (from chat on 1.5):**
- In manual brightness mode the screen briefly flashes bright before the backlight switches off.
- Recorder did not record (`#bug 1.5 не записывает`).

### Русский

Промежуточная версия. Релизного сообщения с подробностями нет.

- 2026-05-09 16:13:10 RX9CIM: «1.5 можно загружать. Источников два — я и elecevolve. Описание изменений будет после праздников».
- Позднее RX9CIM пояснил: «1.5 выложена пока у китайцев и шьется той утилитой на которую дал вам ссылку. Вся суета с 1.5 произошла из за того, что китайцы получили и выложили прошивку до выходных. Я их забыл предупредить, чтобы не выкладывали и подождали рабочих дней.»
- Файл в Telegram не выкладывался. Описание новшеств в чате так и не было опубликовано отдельно — фактически вошло в changelog 1.51.

**Известные проблемы (по чату 1.5):**
- В режиме manual в брайтнес-настройке экран на секунду становится ярким перед выключением подсветки.
- Не работала запись в рекордер (`#bug 1.5 не записывает`).

---

## [1.40] — April 2026

### English

Interim release. The author never posted a standalone release note for it.

Context from RX9CIM messages:
- 2026-05-03 08:18:40 (EN, by the author): "Fw 1.4 is temproraly fw for new hardware. Next FW will be unified for all types."
- 2026-05-04 06:51:08: "Firmware 1.4 is temporary, for the new hardware revision. It was made for a simple logistical reason — the new hardware took about a month to reach me, and during that time the Chinese managed to set up production, assemble units and start selling them. Now the new hardware is in my hands, the unified firmware is built and being tested."
- 2026-05-03 08:02:42 (EN, by the author): "backlight issue was fixed in 1.4 … But it is not fixed yet fully, backlight dimmed just in 'night' mode. In next FW i will add manual adjustments for backlights mode."

Bottom line: 1.40 was never publicly distributed; it was installed at the factory on new hardware revisions. It does not run on old hardware and vice versa.

### Русский

Промежуточная версия. Нет описания от автора в чате как самостоятельного релиза.

Контекст из сообщений RX9CIM:
- 2026-05-03 08:18:40: «Fw 1.4 is temproraly fw for new hardware. Next FW will be unified for all types.»
- 2026-05-04 06:51:08: «Прошивка 1.4 временная, для новой версии железа. И сделана она была по простой и банальной причине — логистической причине. Ко мне новое железо ехало около месяца, а за это время в Китае смогли организовать производство, провести сборку и продать. Сейчас новое железо у меня на руках, универсальная прошивка сделана и тестируется.»
- 2026-05-03 08:02:42: «backlight issue was fixed in 1.4 … But it is not fixed yet fully, backlight dimmed just in "night" mode. In next FW i will add manual adjustments for backlights mode».

Итог: 1.40 публично не распространялась, ставилась на заводе на новые ревизии. Не работает на старых ревизиях железа и наоборот.

---

## [1.30] — 2026-03-16

### English

Author's release post: 2026-03-15 21:24:13, posted to the «Прошивки» topic (not the Tech chat).
File never posted to Telegram — distributed via malahiteam.com (RX9CIM 2026-03-28 06:35:46: "Posted the firmware and the manual on malahiteam.com.").

**Added:**
- Another brightness-control option — night mode ("the smouldering effect is perfect at night").
- Deemphasis setting, multipath-suppression and channel-equalizer options in menu 1.
- S-meter display in dBm — improved S-meter item in the Visual menu. Note: levels above ~73 dBm are not displayed due to a hardware limitation.
- Spectrum range adjustment — new "Spectrum gain" item in menu 5.
- WFM reception-window indicator (visir).

**Changed:**
- Frequency correction is now split for frequencies below 27 MHz and above 108 MHz.
- SD card data format changed from FAT to exFAT (1.2 required FAT) — RX9CIM 2026-03-18: "if the firmware is 1.3, both extFAT and FAT32 are supported."
- Display no longer wakes up on encoder rotation if it was turned off via key 9.
- "Display off" overlay removed when toggling display with key 9.
- Volume leveled across AM, FM, SSB.

**Fixed:**
- File creation-date bug and player display.
- Font fixes — letters `g`, `:`, `I`.
- Encoder behavior.
- Recorder file-naming bug.
- Recorder not recording in CW mode.

**Known issues (from chat on 1.3):**
- In the Visual menu, rotating the encoder on page 2/2 (S-meter / Spectrum gain) changes the inactive item instead (reported 2026-03-18).
- AM Scan on the air band "jumps to 30 MHz and below or to 130 kHz and above."
- In AM mode there is no 25 kHz or 12.5 kHz step on the air band.
- The NR level in the Audio menu only becomes active after NR has been physically turned on via the C key.
- 2026-03-16 author notes: "to make the step work correctly a fairly large rework is needed" — by context, this had not yet been done in 1.30.

### Русский

Релизное сообщение автора: 2026-03-15 21:24:13, выложено в topic «Прошивки» (не в Тех. чат).
Файл в Telegram не выкладывался — распространялся через malahiteam.com (RX9CIM 2026-03-28 06:35:46: «На сайте malahiteam.com выложил прошивку и инструкцию.»).

**Добавлено:**
- Ещё один пункт регулировки яркости — ночной режим («тлеющий эффект ночью самое то»).
- В меню 1 — настройка деэмфазиса, опции подавления многолучевого приёма и канального эквалайзера.
- Вывод S-метра в dBm — доработан пункт S-метр в меню Visual. Внимание: уровни выше ~73 дБм не отображаются, связано с аппаратным ограничением.
- Регулировка диапазона отображения спектра — новый пункт «Spectrum gain» в меню 5.
- Отображение визира (области приёма) в режиме WFM.

**Изменено:**
- Коррекция частоты разделена для частот ниже 27 МГц и выше 108 МГц.
- Формат данных на SD карте изменён с FAT на exFAT (на 1.2 нужно было FAT) — RX9CIM 2026-03-18: «если прошивка 1.3 то поддерживается и extFAT и FAT32».
- Дисплей не просыпается при вращении энкодера, если был выключен кнопкой 9.
- Убрана надпись при выключении дисплея кнопкой 9.
- Выровнена громкость в АМ, ЧМ, SSB.

**Исправлено:**
- Баг с датой создания файлов и отображением в плеере.
- Шрифт — буквы `g`, `:`, `I`.
- Работа энкодера.
- Ошибка наименования файлов рекордера.
- Отсутствие записи рекордера в режиме CW.

**Известные проблемы (из чата по 1.3):**
- В меню Visual вращение энкодера на странице 2/2 (S-meter / Spectrum gain) меняет настройку неактивного пункта (баг от 2026-03-18).
- AM Scan на авиа-диапазоне «перепрыгивает на 30 МГц и ниже или на 130 кГц и выше».
- В режиме AM нет шага 25 кГц или 12.5 кГц на авиа-диапазоне.
- Уровень NR в меню Аудио активируется только после физического включения NR кнопкой С.
- 2026-03-16 автор отмечает: «для того, чтобы шаг корректно работал нужна достаточно большая переделка» — судя по контексту, в 1.30 это ещё не было сделано.

---

## [1.20] — 2026-02-06 (posted to chat 2026-02-19)

### English

File `MLite_1_2_060226.zip` posted by the author on 2026-02-19 15:27.

The author deliberately did not write a release note. When asked for a changelog on 2026-02-16 23:05:50, RX9CIM replied:

> "No notes. Treat 1.2 as the baseline. Earlier firmware mostly contained minor bugs. There's no point describing bug fixes. There are no new features."

**From discussion:**
- 1.20 is the "baseline." Earlier 1.0 and 1.1 firmware "mostly contained minor bugs" (RX9CIM).
- Users reported a frequency calibration issue after upgrading from 1.0/1.1 to 1.2 (worked around by rolling back; fixed later).

### Русский

Файл `MLite_1_2_060226.zip` залит автором в чат 2026-02-19 15:27.

Развёрнутого release notes автор сознательно не делал. На просьбу о changelog RX9CIM ответил (2026-02-16 23:05:50):

> «Нет ноутс. Считать 1.2 как базу. Предыдущие прошивки содержали в основном мелкие ошибки. Смысла описывать исправление багов нет никакого. Из нововведений там нет ничего.»

**Известно из обсуждения:**
- 1.20 — это «база» (baseline). Предыдущие прошивки 1.0 и 1.1 содержали «в основном мелкие ошибки» (RX9CIM).
- Пользователи отмечали проблему с калибровкой частоты после обновления с 1.0/1.1 на 1.2 (которая решалась откатом, позднее починена).

---

## Versions 1.0 and 1.1 / Версии 1.0 и 1.1

### English

Factory firmware on the first production batches. Never posted to the chat, no release notes from the author.

RX9CIM (2026-02-16): "Earlier firmware mostly contained minor bugs. There's no point describing bug fixes."

### Русский

Заводские прошивки первых партий. В чате не выкладывались, описаний от автора нет.

RX9CIM (2026-02-16): «Предыдущие прошивки содержали в основном мелкие ошибки. Смысла описывать исправление багов нет никакого.»

---

## Timeline / Хронологическая сводка

```
2026-02-06  build 1.20   (MLite_1_2_060226.zip, posted to chat on 02-19)
2026-02-19  post 1.20    RX9CIM uploads the file to Telegram
2026-03-16  1.30         reaches users
2026-03-28  1.30         official release on malahiteam.com
2026-05-03  1.40         author calls it an interim build for new hardware
2026-05-09  1.50         "1.5 is OK to install", leaked through the manufacturer
2026-05-18  1.51         first proper 1.5-branch release with a changelog
2026-05-19  1.52         menu 8 fix
2026-05-21  1.53         memory / preset / 133.2 input fixes
2026-05-25  1.54         108 MHz fix, preset step fix, band labels added
2026-05-27  1.55         preset fix, 108 MHz fix, P-letter fix, NOAA + pirate bands added
```

---

## References / Ссылки

- Author's Telegram channel (MalahitReceiver) — release post used as the source for several entries above: <https://t.me/MalahitReceiver/212201>
- malahiteam.com — official site where the author distributes firmware and manuals.
