# Восстановленный Android-проект «Личный экран» (`com.personal.clock`)

Восстановление утраченного исходника и сборка рабочего APK из единственного
артефакта `/root/workspace/base.apk`.

## Что это

Приложение-часы, рисующее циферблат программно (без layout-ресурсов):
большие часы с плавным ходом стрелок, «вспышками» при прохождении цифр,
крупным **кодом дня** (нумерологический код по дате рождения, по московскому
времени), погодой (Open-Meteo), обратным геокодированием и всплывающей датой
восхода/заката через собственный расчёт положения Солнца. Палитра циферблата
меняется по высоте Солнца над горизонтом. Есть экран настроек (дата рождения).

* Пакет: `com.personal.clock`
* Версия: `1.0` (versionCode 1), minSdk 26, targetSdk 34
* Активность-запускающая: `com.personal.clock.ClockActivity`
* Приложение изначально было на Kotlin; восстановленный читаемый Java-код
  сохраняет исходные имена классов: `ClockActivity`, `SettingsActivity`,
  `ClockView`, `Palette`, `Solar`, `HamiliyaDayCode`, `WeatherHelper`,
  `IpLocationHelper`, `LocationHelper`.

Исходный APK: `sha256 = 59ad0e391d3afa4ba617f56bdde109ac2ea3748068df34fc73fedb5fb9194946`
(`/root/workspace/base.apk`).

## Инструменты

* jadx **1.5.7**
* apktool **3.0.3**

## Структура результата

```
/root/clock-recovered/
├── sources/                 # читаемый Java (jadx), 686 .java + починенный код
│   └── com/personal/clock/  # классы приложения
├── decoded/                 # результат apktool: текстовый AndroidManifest.xml,
│   ├── AndroidManifest.xml  #   res/, smali/, smali_classes2/, smali_classes3/
│   ├── res/values/
│   └── smali*/
├── app/                     # Gradle-модуль для пересборки APK
│   └── src/main/java/com/personal/clock/  # исправленный компилируемый код
├── out/app-debug.apk        # собранный и подписанный (debug) APK
├── build.gradle, settings.gradle, gradle.properties, gradlew, gradle/
└── README.md
```

## Что удалось и что нет

* **Полностью восстановлен читаемый Java-код** всех классов приложения
  (jadx 1.5.7).
* jadx не смог декомпилировать ровно **один** метод —
  `com.personal.clock.ClockView.update():void`
  («Method not decompiled», ошибка инференса типов jadx). Он был восстановлен
  вручную по smali
  (`decoded/smali_classes3/com/personal/clock/ClockView.smali`, стр. 8275–8850).
  Это единственный метод, отсутствовавший в выводе jadx.
* Остальные «JADX ERROR» относятся к `kotlin.*` рантайму (`kotlin-stdlib`),
  а не к коду приложения.
* jadx-код **не компилируется «как есть»** (артефакты декомпиляции Kotlin).
  Все ошибки исправлены; APK собирается. Что правилось:
  * удалены дубликаты getter'ов у data-классов (`Palette`, `ClockView.Pulse`,
    `ClockView.HandGlow`, `Solar.SunTimes`);
  * `this.f$0` / `this.this$0` заменены на `Outer.this` или параметр `this$0`
    (в статических synthetic-lambda);
  * синтетические типы `ClockActivity$weatherRefresh$1`,
    `ClockView$frameCallback$1` заменены на `Runnable` / `Choreographer.FrameCallback`;
  * удалены вставки `{ super(N); }` в анонимных `Function0..3`;
  * `0 == true ? 1 : 0` (артефакт mangling) заменено на `(AttributeSet) null`
    и вызов `new ClockView(this)`;
  * восстановлен размэнгленный inline-класс `kotlin.Result` в `applyBirthDate()`
    (`ClockActivity`) и `onCreate()` (`SettingsActivity`) — заменён на обычный
    `try/catch`;
  * уточнены генерики функциональных типов
    (`Function3<Double,Double,String,Unit>`, `Function2<Float,Integer,Unit>`,
    `Function2<Double,Double,Unit>`) и `Ref.ObjectRef<T>`;
  * `StringsKt.contains$default(...)` заменён на `StringsKt.contains(...)`;
  * удалены `now = now;` и enum-артефакты `$ENTRIES`/`getEntries()`.
  * Добавлена зависимость `org.jetbrains.kotlin:kotlin-stdlib:2.0.20`, т.к.
    восстановленный Java всё ещё ссылается на `kotlin.*`.

## Доработка циферблата: вспышка по цифрам 1–12 (не по штрихам)

Исходное приложение (см. smali `ClockView.smali`) зажигало при проходе
стрелки **штрихи-деления**: `drawBaseGlows` подсвечивал постоянным
свечением деления 3/6/9, `addPulse` делал их «мажорными» (длительность
×1.4, мощность ×1.4) и `drawPulses` рисовал вспышку на радиусе `radius*0.94`
(там, где стоят штрихи), а не на подписях цифр (`radius*1.13`). Цифры 1–12
при проходе стрелки не реагировали.

Что изменено (методы в
`app/src/main/java/com/personal/clock/ClockView.java`):

* **`addPulse(int number, Hand hand, long now)`** — убран «мажорный»
  коэффициент для делений 3/6/9: длительность и мощность теперь ровные для
  всех номеров (`power = hand.getPower() * 0.9f`). Вспышка привязана к
  порядковому номеру цифры (0 = «12»), а не к штриху.
* **`drawBaseGlows(Canvas)`** — постоянное свечение теперь рисуется для
  цифр, совпадающих с числом дня (`dayCodeMatchedNumbers(dayCode)`), в точке
  цифры (`radius*1.13`), а не для делений 3/6/9 на `radius*0.94`.
* **`drawPulses(Canvas)`** — вспышка и кольцо зажигаются на самой цифре
  (`radius*1.13`); цифры, совпавшие с числом дня, вспыхивают сильнее
  (`boost 1.35` против `0.9`), увеличены радиусы glow/ring/spark и толщина
  кольца для совпавших.
* **`drawNumbers(Canvas)`** — уже читал `pulseStrengthAt(number)`, поэтому
  теперь подпись цифры вспыхивает именно своей вспышкой; для совпавших
  цифр базовый альфа поднят до 255 и добавлен бонус `+0.35` к силе.
* **`dayCodeMatchedNumbers(int code)`** — переписана: для каждой цифры
  циферблата (0 → 12) берётся её значение и, если оно двузначное (10, 11,
  12), сводится к одной цифре (10→1, 11→2, 12→3); совпадение с числом дня
  даёт «яркую» цифру. Прежнее подстрочное совпадение (`containsCode`,
  `StringsKt.contains`) убрано — оно «зажигало» лишние цифры, например 12
  при числе дня 2.
* **`reduceDigit(int)`** — вспомогательный метод сведения двузначной цифры
  циферблата к одной.
* Центральный крупный **код дня** (`drawDayCode`) оставлен без изменений.

### Доработка 2: цифра раздувается, центральное число дня пульсирует, HUD

По просьбе пользователя после просмотра сборки:

1. **Свечение цифры вместо точки.** `drawPulses` заменён на `drawWowEffects`.
   Точка/ореол на месте цифры убраны. Теперь при проходе стрелки сама
   подпись цифры (`drawNumbers`) становится ярче **и крупнее**:
   `textSize = базовый * (1 + 0.30 * strength)`, где
   `strength = dialFlashStrength(number, now)`; вокруг цифры рисуется только
   мягкий ореол (`drawBaseGlows`, больший радиус, низкая альфа — без точки).
   Базовые размеры кистей (`labelPaint=26dp`, `majorLabelPaint=42dp`)
   восстанавливаются после цикла отрисовки цифр.
2. **Совпадение с числом дня + вау-эффект.** `dialFlashStrength` для
   совпавшей цифры даёт усиление
   `1 + 0.55*(интенсивность/100)` (учитывает настройку вау-эффекта).
   `drawDayCode` теперь берёт силу от **той же** `dialFlashStrength` и в
   момент прохода: пульсирует размером и яркостью, рисует большой ореол и
   тонкое кольцо. `drawWowEffects` для совпавшей цифры дополнительно
   рисует **расходящиеся лучи** вокруг цифры и **искры, летящие от цифры к
   центру**; всё в акцентном цвете (`effectiveAccent`/`effectiveGlow`).
   Длительность ~1.5 с (pulse ~0.6–1.6 с + хвост анимации искр),
   количество элементов малое — без просадок.
3. **HUD.** Полупрозрачный слой (`drawHud`) поверх циферблата: тёмный фон,
   крупно время, дата, погода, число дня, восход/закат (и опц.
   местоположение). Открытие/закрытие — **тап по виджету времени** в правом
   верхнем углу (`timeHitRect`, `timePressed` в `onTouchEvent`); при
   открытом HUD тап в любом месте закрывает его. Стиль/поля/раскладка/
   цвет/позиция читаются из SharedPreferences и применяются сразу.

### Доработка 3: найдена причина «невидимых» эффектов, HUD заменён на зеркало

**Главная причина отсутствия эффектов — целочисленное деление.** В
`pulseStrengthAt` (и `drawHandGlows`) прогресс импульса считался как
`(now - pulse.getStartedAt()) / pulse.getDuration()`, где оба операнда —
`long`. В Java `long / long` — **целочисленное** деление, поэтому
`progress` до момента `elapsed >= duration` был равен `0`, а при
`elapsed == duration` — `1`. Функция `sin(progress·π)` даёт `0` на обоих
концах, то есть сила вспышки **всегда была 0** — цифры не увеличивались и
не светились, вау-эффект не запускался. Это артефакт декомпиляции jadx:
в исходном smali перед делением стоит `long-to-float` (см.
`decoded/.../ClockView.smali`, метод `pulseStrengthAt`), а jadx выкинул
приведение. Исправлено делением с приведением к float
(`elapsed = (float)(now - start); duration = (float) getDuration();`) —
и в `pulseStrengthAt`, и в `drawHandGlows`.

Дополнительно сделал эффекты заметными: `addPulse` держит импульс
`max(duration, 900 мс)` и мощностью `min(1, power*1.6 + 0.3)`; рост подписи
до **×1.5** (`textSize = базовый*(1 + 0.5*strength)`), ореол вокруг цифры
крупнее и ярче (альфа до 200); `drawDayCode` пульсирует сильнее (рост
+28dp, кольцо толще), `drawWowEffects` — 10 лучей и 4 искры ярче/крупнее.
Совпавшая с числом дня цифра усиливается ×2.

**HUD полностью заменён на зеркальное отражение.** Удалены: `drawHud`,
режим редактирования (`hudEditMode`, `hudDragField`, `hudFieldAt`,
`saveHudPositions`, `hud_pos_*`), поле-слой, и раздел «HUD» в настройках.
Вместо него — отражение того же циферблата по горизонтали.

### Доработка 4: зеркальное отражение вместо HUD

* **Как работает.** `onDraw` рисует обычный циферблат как раньше; если
  `mirrorVisible`, после всего вызывается `drawMirror(canvas)`.
* **Отражение.** `canvas.scale(-mScale, mScale, cx, cy)` — масштаб по X
  отрицательный (зеркало лево-право относительно вертикальной оси экрана),
  `mScale` из `mirror_scale`; `cx = ширина/2`, `cy` — центр области из
  `mirror_position` (низ/верх). Внутри `drawMirrorContent` рисуется тот же
  циферблат целиком (кольца, штрихи, цифры, число дня, стрелки, ступица) —
  поэтому отражение повторяет все элементы. Прозрачность — через
  `saveLayerAlpha`; размытие — несколькими полупрозрачными копиями со
  сдвигом (без RenderEffect, чтобы работало на minSdk 26);
  яркость/насыщенность — плёночным прямоугольником по области отражения.
* **Включение.** Тап по виджету времени (правый верхний угол,
  `timeHitRect`/`timePressed`) переключает `mirrorVisible`.
* **Настройки** — раздел «Зеркало» в `SettingsActivity`: положение
  (низ/верх) и ползунки яркости/насыщенности/прозрачности/размытия/
  размера. Хранятся в `clock_prefs` (ключи `mirror_*`), читаются
  `loadMirrorPrefs` и применяются сразу (перезагрузка раз в ~0.8 с).

### Доработка 5: эффекты только на проходе, HUD = полноэкранное зеркало, темы

**Причина «постоянных» эффектов.** В `update()` пересечение секунд считалось
как `detectCrossing(lastSecondIndex, timeMs / 1000, Hand.SECOND)`, а
минутное/часовое — как `/300000` и `/3600000`. Деление `/1000` создаёт
квазииндекс каждую секунду, при этом `pulseNumberFor` для секундной стрелки
привязывал импульс к цифре под стрелкой. Итог: новое вспыхивание заводилось
**каждый кадр секунды** (≈ раз в секунду), а длительность импульса 900 мс
почти их перекрывала — цифра под секундной стрелкой светилась почти
постоянно. Плюс `drawBaseGlows` рисовал постоянный ореол у цифр числа дня.

**Что исправил:**
- Секундное деление снова `/5000` (цифру стрелка проходит раз в 5 с, как
  минутная — раз в 5 мин), поэтому импульсы редкие; `pulseNumberFor`
  упрощён до `index % 12` (совпадает с проходимой цифрой).
- `drawBaseGlows` удалён — постоянного свечения больше нет. Совпавшие с
  числом дня цифры остаются визуально выделенными статично (цвет
  `hourHand` + постоянная alpha 255 в `drawNumbers`), но **без пульсации**.
- Импульс держится 900 мс и гасится (`sin(progress·π)`), затем цифра
  возвращается к базовому размеру. `drawWowEffects` удаляет истёкшие
  импульсы. В покое ничего не пульсирует.

**HUD = весь экран зеркально, без наложения.** Вместо маленького оверлея
теперь: при включённом HUD `onDraw` вызывает `drawMirroredHud`, который
берёт **ту же сцену** (`drawScene`: кольца, штрихи, цифры, число дня,
стрелки, свечения, оверлеи) и рисует её один раз в отражённой системе —
`canvas.scale(-1, 1, ширина/2, 0)`. Обычный вид при этом не рисуется
(наложение отсутствует). Цвета HUD — своя палитра из выбранного оттенка
(`Palette.fromHue(hue, brightness, saturation)`), поэтому HUD отличается по
цвету; палитра кэшируется и пересчитывается только при смене настроек.
Попадание тапа по виджету времени учитывает отражение (`hitX`).

**Темы главного экрана.** Дефолт (`auto`) — прежнее поведение: палитра по
высоте Солнца (ночь/сумерки/день). Дополнительно можно выбрать статическую
тему в настройках: **Ночь, Сумерки, День, Светлая (light), Стекло (glass),
Аврора (aurora)** — палитры `Palette`. Выбранная тема перекрывает расчёт по
солнцу (`update()` берёт `byName(theme)`, если задано).

Совпадение числа дня с кодом HamiliyaDayCode сверено со скриптом навыка
(`hamiliya-skill/scripts/hamiliya_calc.py`):

* «цифра текущей даты» по Москве = `dateDigit(today)` — та же арифметика
  (полная дата → сумма цифр → до одной). Пример: 06.12.2026 →
  0+6+1+2+2+0+2+6 = 19 → 10 → 1 (совпадает с `$S today`).
* «цифра даты рождения» = `dateDigit(birthDate)`. Пример: 30.12.1992 →
  27 → 9 (совпадает с `$S date 30.12.1992`).

Класс **`HamiliyaDayCode` не менялся**. Выбранный вариант: сохранить
формулу `dayCode = reduce(dateDigit(today) + dateDigit(birthDate))`.
Обоснование: это исходное поведение приложения (та же формула в
`decoded/smali_classes3/.../HamiliyaDayCode.smali`), оно личное (задаётся
датой рождения) и целиком следует правилу навыка «сумма → свести к
однозначному» (`07-tablica-cifr.md`, п. 3). Арифметических расхождений со
скриптом нет. Если считать «числом дня» только «цифру текущей даты»
навыка (без даты рождения) — это был бы другой, менее персональный
вариант; он не выбран, чтобы не терять смысл центрального числа и не
менять исходное поведение.

### Доработка 6: тема настроек, блок «ИИ», автопроверка версии

Всё — в `SettingsActivity` (и новой логике сети); главный экран не затронут.

1. **Светлое/тёмное оформление настроек.** Вверху экрана настроек — чекбокс
   «Светлое оформление настроек». Палитра настроек вынесена в поля
   (`bgColor/titleColor/sectionColor/labelColor/hintColor/fieldBg*`),
   заполняется `applyThemeColors(light)`; выбор хранится в `clock_prefs`
   (`settings_theme = dark|light`), смена вызывает `recreate()`.
   Циферблат это не затрагивает (у него своя `theme`/палитра).
2. **Блок «ИИ» (сворачиваемый).** Заголовок-секция «ИИ» с треугольником;
   тап сворачивает/разворачивает. Провайдер — `Spinner` (пока один пункт
   «Custom (Base URL + ключ)», структура под список). Поля Base URL и
   API-ключ (`editText`, ключ — password); кнопка «Проверить» делает
   `GET {baseUrl}/models` с `Authorization: Bearer <key>` в фоновом
   executor'е; при успехе заполняет `Spinner` моделей (`data[].id` /
   `models[]`), при ошибке показывает текст (HTTP-код / исключение).
   Выбор модели пишет `ai_model` и `ai_configured=true` и **сворачивает
   блок**. Ключи: `ai_provider`, `ai_base_url`, `ai_api_key`, `ai_model`,
   `ai_configured`.
3. **Автопроверка версии с GitHub Releases.** `GET
   https://api.github.com/repos/{repo}/releases/latest` → `tag_name` (снять
   ведущую `v`), сравнение с `versionName` (числовое по точкам,
   `isNewer`). Если новее — показывается подсказка «Доступна новая версия …
   Открыть релиз» со ссылкой на `.../releases/latest` (тап открывает
   браузер). Репозиторий задаётся константой `DEFAULT_UPDATE_REPO`
   (`"vladimirgorodok/Maha-Luxmia"`, релиз `v1.0`, asset `app-debug.apk`) и
   переопределяется полем в настройках
   (`update_repo`). Запускается при открытии настроек, не чаще раза в сутки
   (`update_last_check`), в фоне — UI не блокируется.

## Ключи SharedPreferences (файл `clock_prefs`)

`birth_date` — дата рождения. Ключи HUD (полноэкранное зеркало; тот же
файл; читает `ClockView.loadMirrorPrefs`, пишет `SettingsActivity`;
применяются сразу):

| Ключ | Тип | По умолчанию | Смысл |
|------|-----|--------------|-------|
| `mirror_enabled` | boolean | `false` | показывать HUD-зеркало при запуске |
| `mirror_brightness` | int | `100` | яркость HUD, % (0–200) |
| `mirror_saturation` | int | `100` | насыщенность HUD, % (0–150) |
| `mirror_hue` | int | `0` (ARGB) | оттенок/цвет HUD; `0` = синий по умолчанию |
| `theme` | String | `"auto"` | тема главного экрана: `auto`/`night`/`twilight`/`day`/`light`/`glass`/`aurora` |

`mirror_enabled` переключается и тапом по виджету времени (тап меняет
состояние в памяти, ключ задаёт стартовое значение).

Ключи экрана настроек, блока «ИИ» и автопроверки версии (тот же файл
`clock_prefs`):

| Ключ | Тип | По умолчанию | Смысл |
|------|-----|--------------|-------|
| `settings_theme` | String | `"dark"` | оформление экрана настроек: `dark`/`light` |
| `ai_provider` | String | `""` | выбранный провайдер ИИ (пока `custom`) |
| `ai_base_url` | String | `""` | Base URL (OpenAI-совместимый) |
| `ai_api_key` | String | `""` | API-ключ |
| `ai_model` | String | `""` | выбранная модель (id из `/models`) |
| `ai_configured` | boolean | `false` | настройка завершена (блок свёрнут) |
| `update_repo` | String | `vladimirgorodok/Maha-Luxmia` | GitHub-репозиторий для проверки релизов |
| `update_last_check` | long | `0` | время последней проверки (мс) |

## Виджеты на экране (Wi-Fi, батарея, погода, Луна)

Экран собран по референсным макетам: карточки по краям, циферблат по центру.

* **Погода — слева сверху**: иконка, температура, описание, город, «Макс/Мин»
  на сегодня, мини-прогноз на 4 дня (сегодня первым), восход/закат с солнцем
  и градиентной полосой дня. Тап по городу — обновить геолокацию.
* **Время — справа сверху**: время крупно, день недели, дата (`03:52` /
  `Вторник` / `09.12.2026`), выравнивание по левому краю. Тап — зеркальный HUD.
* **Wi-Fi и батарея** — компактные пилюли в свободных полях у плеч диска
  (на уровне `centerY - radius * 0.72`), поэтому не задевают цифры.
  Wi-Fi показывает имя сети (SSID), батарея — процент и заливку; при зарядке
  иконка зелёная.
* **Луна — слева снизу**: фаза с нарисованным серпом/диском, процент
  освещённости и дни до полнолуния. Считается локально по синодическому
  месяцу (29.530588853 сут от новолуния 2000-01-06 18:14 UTC) — без сети.
* **Шестерёнка** — в правом нижнем углу.

Новые классы:

```
app/src/main/java/com/personal/clock/WeatherData.java   # модель погоды
app/src/main/java/com/personal/clock/SystemStatus.java  # SSID + заряд батареи
app/src/main/java/com/personal/clock/Moon.java          # фаза Луны
```

`WeatherHelper` переписан на обычный Java: запрос Open-Meteo расширен
(`relative_humidity_2m`, `wind_speed_10m`, `wind_direction_10m`, `daily` с
`sunrise`/`sunset`, `forecast_days=5`) и отдаёт `WeatherData`.

Разрешения: добавлены `ACCESS_WIFI_STATE`, `ACCESS_NETWORK_STATE` и
`NEARBY_WIFI_DEVICES` (Android 13+). Имя сети на Android 13+ требует
`NEARBY_WIFI_DEVICES` — приложение запрашивает его при первом запуске вместе
с геолокацией; если пользователь отказал, пилюля показывает просто «Wi-Fi».

Виджеты можно включать и выключать в настройках — раздел «Виджеты на экране»
(ключи `widget_wifi`, `widget_battery`, `widget_moon`, `widget_forecast`,
`widget_sun` в `clock_prefs`).

## Иконка приложения

Launcher-иконка нарисована программно (Pillow) в `icon-work/` — без
сторонних PNG и без внешних сервисов:

* `icon-work/draw_master.py` — сама эмблема: циферблат с кольцом, 12
  насечками, часовой и минутной стрелками и янтарным пивотом на фоне
  радиального градиента палитры приложения (`#12223A` → `#02050B`).
* `icon-work/build_res.py` — рендерит master 1024 (`icon-work/icon-master.png`),
  legacy `mipmap-*/ic_launcher.png` (+ `_round`) и
  `mipmap-*/ic_launcher_foreground.png` для adaptive icon.

Ресурсы:

```
app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml         # adaptive icon
app/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml
app/src/main/res/drawable/ic_launcher_background.xml       # радиальный градиент
app/src/main/res/mipmap-{m,h,xh,xxh,xxxh}dpi/ic_launcher.png
app/src/main/res/mipmap-{m,h,xh,xxh,xxxh}dpi/ic_launcher_round.png
app/src/main/res/mipmap-{m,h,xh,xxh,xxxh}dpi/ic_launcher_foreground.png
```

В манифесте подключено как `android:icon="@mipmap/ic_launcher"` и
`android:roundIcon="@mipmap/ic_launcher_round"`.

Перегенерировать иконки:

```bash
cd icon-work && python3 build_res.py
```

## Как пересобрать

Требуется JDK 17 и Android SDK (`/opt/android-sdk`). На этой aarch64-машине
`aapt2` из build-tools — x86_64; он выполняется через qemu-обёртку, путь к
которой прописан в `gradle.properties`:

```
android.aapt2FromMavenOverride=/root/tools/aapt2wrap/aapt2
```

Сборка:

```bash
cd /root/clock-recovered
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-arm64
export PATH=$JAVA_HOME/bin:$PATH
./gradlew --no-daemon clean assembleDebug
cp app/build/outputs/apk/debug/app-debug.apk out/app-debug.apk
```

Конфигурация сборки (`app/build.gradle`): AGP 8.2.2, compileSdk 34, minSdk 26,
targetSdk 34, `applicationId com.personal.clock`, androidx, debug-подпись по
умолчанию (androiddebugkey). Gradle 8.7.

## Установка

Собранный APK подписан debug-ключом, пакет сохранён как `com.personal.clock`.
Установка на подключённое устройство/эмулятор:

```bash
adb install -r /root/clock-recovered/out/app-debug.apk
```

(При первом запуске приложение запросит разрешения на геолокацию.)

## Проверка собранного APK

```
$ ls -la /root/clock-recovered/out/app-debug.apk
-rw-------. 1 root root 875046 Dec  6 23:00 /root/clock-recovered/out/app-debug.apk

$ sha256sum /root/clock-recovered/out/app-debug.apk
3c9ce787def3f806193e56daa9e551b4250b8368c9ae754e19dcaca9f3f7d711  /root/clock-recovered/out/app-debug.apk

$ qemu-x86_64-static /opt/android-sdk/build-tools/35.0.0/aapt dump badging /root/clock-recovered/out/app-debug.apk
package: name='com.personal.clock' versionCode='1' versionName='1.0' platformBuildVersionName='14' platformBuildVersionCode='34' compileSdkVersion='34' compileSdkVersionCodename='14'
sdkVersion:'26'
targetSdkVersion:'34'
uses-permission: name='android.permission.ACCESS_FINE_LOCATION'
uses-permission: name='android.permission.ACCESS_COARSE_LOCATION'
uses-permission: name='android.permission.INTERNET'
application-label:'Личный экран'
application: label='Личный экран' icon=''
application-debuggable
launchable-activity: name='com.personal.clock.ClockActivity'  label='' icon=''
```

## Вывод сборки

```
$ export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-arm64; export PATH=$JAVA_HOME/bin:$PATH
$ ./gradlew --no-daemon clean assembleDebug
...
> Task :app:packageDebug
> Task :app:createDebugApkListingFileRedirect
> Task :app:assembleDebug

BUILD SUCCESSFUL in 13s
32 actionable tasks: 32 executed
```

## Evidence (реальный вывод команд)

```
$ find /root/clock-recovered -maxdepth 3
/root/clock-recovered
/root/clock-recovered/decoded
/root/clock-recovered/decoded/smali
/root/clock-recovered/decoded/smali/kotlin
/root/clock-recovered/decoded/smali/org
/root/clock-recovered/decoded/smali_classes2
/root/clock-recovered/decoded/smali_classes2/com
/root/clock-recovered/decoded/smali_classes3
/root/clock-recovered/decoded/smali_classes3/com
/root/clock-recovered/decoded/res
/root/clock-recovered/decoded/res/values
/root/clock-recovered/decoded/AndroidManifest.xml
/root/clock-recovered/decoded/original
/root/clock-recovered/decoded/original/AndroidManifest.xml
/root/clock-recovered/decoded/unknown
/root/clock-recovered/decoded/unknown/META-INF
/root/clock-recovered/decoded/unknown/kotlin
/root/clock-recovered/decoded/apktool.yml
/root/clock-recovered/sources
/root/clock-recovered/sources/com
/root/clock-recovered/sources/com/personal
/root/clock-recovered/sources/kotlin
/root/clock-recovered/sources/kotlin/SafePublicationLazyImpl$$ExternalSyntheticBackportWithForwarding0.java
/root/clock-recovered/sources/kotlin/collections
/root/clock-recovered/sources/kotlin/jvm
/root/clock-recovered/sources/kotlin/Function.java
/root/clock-recovered/sources/kotlin/KotlinNullPointerException.java
/root/clock-recovered/sources/kotlin/CharCodeKt.java
/root/clock-recovered/sources/kotlin/UninitializedPropertyAccessException.java
/root/clock-recovered/sources/kotlin/HashCodeKt.java
/root/clock-recovered/sources/kotlin/KotlinNothingValueException.java
/root/clock-recovered/sources/kotlin/Lazy.java
/root/clock-recovered/sources/kotlin/NoWhenBranchMatchedException.java
/root/clock-recovered/sources/kotlin/ThrowsKt.java
/root/clock-recovered/sources/kotlin/TypeCastException.java
/root/clock-recovered/sources/kotlin/TypeAliasesKt.java
/root/clock-recovered/sources/kotlin/UNINITIALIZED_VALUE.java
/root/clock-recovered/sources/kotlin/Unit.java
/root/clock-recovered/sources/kotlin/_Assertions.java
/root/clock-recovered/sources/kotlin/Metadata.java
/root/clock-recovered/sources/kotlin/contracts
/root/clock-recovered/sources/kotlin/concurrent
/root/clock-recovered/sources/kotlin/CharCodeJVMKt.java
/root/clock-recovered/sources/kotlin/coroutines
/root/clock-recovered/sources/kotlin/experimental
/root/clock-recovered/sources/kotlin/io
/root/clock-recovered/sources/kotlin/internal
/root/clock-recovered/sources/kotlin/math
/root/clock-recovered/sources/kotlin/reflect
/root/clock-recovered/sources/kotlin/sequences
/root/clock-recovered/sources/kotlin/text
/root/clock-recovered/sources/kotlin/system
/root/clock-recovered/sources/kotlin/time
/root/clock-recovered/sources/kotlin/InitializedLazyImpl.java
/root/clock-recovered/sources/kotlin/enums
/root/clock-recovered/sources/kotlin/NumbersKt__NumbersKt.java
/root/clock-recovered/sources/kotlin/NumbersKt.java
/root/clock-recovered/sources/kotlin/ArrayIntrinsicsKt.java
/root/clock-recovered/sources/kotlin/CompareToKt.java
/root/clock-recovered/sources/kotlin/NumbersKt__BigDecimalsKt.java
/root/clock-recovered/sources/kotlin/Triple.java
/root/clock-recovered/sources/kotlin/Pair.java
/root/clock-recovered/sources/kotlin/comparisons
/root/clock-recovered/sources/kotlin/ranges
/root/clock-recovered/sources/kotlin/NotImplementedError.java
/root/clock-recovered/sources/kotlin/NumbersKt__BigIntegersKt.java
/root/clock-recovered/sources/kotlin/NumbersKt__FloorDivModKt.java
/root/clock-recovered/sources/kotlin/properties
/root/clock-recovered/sources/kotlin/ExceptionsKt__ExceptionsKt.java
/root/clock-recovered/sources/kotlin/PreconditionsKt__PreconditionsKt.java
/root/clock-recovered/sources/kotlin/ExceptionsKt.java
/root/clock-recovered/sources/kotlin/PreconditionsKt.java
/root/clock-recovered/sources/kotlin/PreconditionsKt__AssertionsJVMKt.java
/root/clock-recovered/sources/kotlin/StandardKt__SynchronizedKt.java
/root/clock-recovered/sources/kotlin/StandardKt.java
/root/clock-recovered/sources/kotlin/LazyKt__LazyKt.java
/root/clock-recovered/sources/kotlin/LazyKt.java
/root/clock-recovered/sources/kotlin/annotation
/root/clock-recovered/sources/kotlin/random
/root/clock-recovered/sources/kotlin/DeprecationLevel.java
/root/clock-recovered/sources/kotlin/SuspendKt.java
/root/clock-recovered/sources/kotlin/LazyThreadSafetyMode.java
/root/clock-recovered/sources/kotlin/NumbersKt__NumbersJVMKt.java
/root/clock-recovered/sources/kotlin/LateinitKt.java
/root/clock-recovered/sources/kotlin/UShort.java
/root/clock-recovered/sources/kotlin/UByte.java
/root/clock-recovered/sources/kotlin/UShortKt.java
/root/clock-recovered/sources/kotlin/UByteKt.java
/root/clock-recovered/sources/kotlin/ContextFunctionTypeParams.java
/root/clock-recovered/sources/kotlin/ExtensionFunctionType.java
/root/clock-recovered/sources/kotlin/ParameterName.java
/root/clock-recovered/sources/kotlin/jdk7
/root/clock-recovered/sources/kotlin/DeprecatedSinceKotlin.java
/root/clock-recovered/sources/kotlin/UInt.java
/root/clock-recovered/sources/kotlin/ULong.java
/root/clock-recovered/sources/kotlin/KotlinVersion.java
/root/clock-recovered/sources/kotlin/UnsafeLazyImpl.java
/root/clock-recovered/sources/kotlin/KotlinVersionCurrentValue.java
/root/clock-recovered/sources/kotlin/js
/root/clock-recovered/sources/kotlin/SynchronizedLazyImpl.java
/root/clock-recovered/sources/kotlin/SafePublicationLazyImpl.java
/root/clock-recovered/sources/kotlin/UnsignedKt.java
/root/clock-recovered/sources/kotlin/UIntKt.java
/root/clock-recovered/sources/kotlin/ULongKt.java
/root/clock-recovered/sources/kotlin/StandardKt__StandardKt.java
/root/clock-recovered/sources/kotlin/BuilderInference.java
/root/clock-recovered/sources/kotlin/ExperimentalSubclassOptIn.java
/root/clock-recovered/sources/kotlin/OptIn.java
/root/clock-recovered/sources/kotlin/OptionalExpectation.java
/root/clock-recovered/sources/kotlin/OverloadResolutionByLambdaReturnType.java
/root/clock-recovered/sources/kotlin/ReplaceWith.java
/root/clock-recovered/sources/kotlin/Result.java
/root/clock-recovered/sources/kotlin/ResultKt.java
/root/clock-recovered/sources/kotlin/SubclassOptInRequired.java
/root/clock-recovered/sources/kotlin/Suppress.java
/root/clock-recovered/sources/kotlin/WasExperimental.java
/root/clock-recovered/sources/kotlin/DeepRecursiveScope.java
/root/clock-recovered/sources/kotlin/DeepRecursiveFunction.java
/root/clock-recovered/sources/kotlin/Deprecated.java
/root/clock-recovered/sources/kotlin/DslMarker.java
/root/clock-recovered/sources/kotlin/ExperimentalMultiplatform.java
/root/clock-recovered/sources/kotlin/ExperimentalStdlibApi.java
/root/clock-recovered/sources/kotlin/ExperimentalUnsignedTypes.java
/root/clock-recovered/sources/kotlin/PublishedApi.java
/root/clock-recovered/sources/kotlin/SinceKotlin.java
/root/clock-recovered/sources/kotlin/UnsafeVariance.java
/root/clock-recovered/sources/kotlin/streams
/root/clock-recovered/sources/kotlin/RequiresOptIn.java
/root/clock-recovered/sources/kotlin/UIntArray.java
/root/clock-recovered/sources/kotlin/ULongArray.java
/root/clock-recovered/sources/kotlin/ULongArrayKt.java
/root/clock-recovered/sources/kotlin/UByteArray.java
/root/clock-recovered/sources/kotlin/UIntArrayKt.java
/root/clock-recovered/sources/kotlin/UShortArray.java
/root/clock-recovered/sources/kotlin/UByteArrayKt.java
/root/clock-recovered/sources/kotlin/TuplesKt.java
/root/clock-recovered/sources/kotlin/UShortArrayKt.java
/root/clock-recovered/sources/kotlin/PropertyReferenceDelegatesKt.java
/root/clock-recovered/sources/kotlin/LazyKt__LazyJVMKt.java
/root/clock-recovered/sources/kotlin/DeepRecursiveKt.java
/root/clock-recovered/sources/kotlin/UNumbersKt.java
/root/clock-recovered/sources/kotlin/DeepRecursiveScopeImpl.java
/root/clock-recovered/sources/org
/root/clock-recovered/sources/org/intellij
/root/clock-recovered/sources/org/jetbrains
/root/clock-recovered/.gradle
/root/clock-recovered/.gradle/8.7
/root/clock-recovered/.gradle/8.7/fileHashes
/root/clock-recovered/.gradle/8.7/fileChanges
/root/clock-recovered/.gradle/8.7/vcsMetadata
/root/clock-recovered/.gradle/8.7/checksums
/root/clock-recovered/.gradle/8.7/expanded
/root/clock-recovered/.gradle/8.7/dependencies-accessors
/root/clock-recovered/.gradle/8.7/executionHistory
/root/clock-recovered/.gradle/8.7/gc.properties
/root/clock-recovered/.gradle/vcs-1
/root/clock-recovered/.gradle/vcs-1/gc.properties
/root/clock-recovered/.gradle/buildOutputCleanup
/root/clock-recovered/.gradle/buildOutputCleanup/buildOutputCleanup.lock
/root/clock-recovered/.gradle/buildOutputCleanup/cache.properties
/root/clock-recovered/.gradle/buildOutputCleanup/outputFiles.bin
/root/clock-recovered/.gradle/file-system.probe
/root/clock-recovered/gradle
/root/clock-recovered/gradle/wrapper
/root/clock-recovered/gradle/wrapper/gradle-wrapper.jar
/root/clock-recovered/gradle/wrapper/gradle-wrapper.properties
/root/clock-recovered/app
/root/clock-recovered/app/src
/root/clock-recovered/app/src/main
/root/clock-recovered/app/build.gradle
/root/clock-recovered/app/build
/root/clock-recovered/app/build/intermediates
/root/clock-recovered/app/build/generated
/root/clock-recovered/app/build/outputs
/root/clock-recovered/app/build/tmp
/root/clock-recovered/gradlew
/root/clock-recovered/settings.gradle
/root/clock-recovered/build.gradle
/root/clock-recovered/gradle.properties
/root/clock-recovered/local.properties
/root/clock-recovered/out
/root/clock-recovered/out/app-debug.apk
/root/clock-recovered/README.md

$ grep -rlE 'class (ClockActivity|SettingsActivity|ClockView|Palette|Solar)' /root/clock-recovered/sources
/root/clock-recovered/sources/com/personal/clock/SettingsActivity.java
/root/clock-recovered/sources/com/personal/clock/Solar.java
/root/clock-recovered/sources/com/personal/clock/Palette.java
/root/clock-recovered/sources/com/personal/clock/ClockActivity.java
/root/clock-recovered/sources/com/personal/clock/ClockView.java
/root/clock-recovered/sources/com/personal/clock/ClockActivity$updateLocationName$1$1.java

$ head -30 /root/clock-recovered/decoded/AndroidManifest.xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" android:compileSdkVersion="34" android:compileSdkVersionCodename="14" package="com.personal.clock" platformBuildVersionCode="34" platformBuildVersionName="14">
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
    <uses-permission android:name="android.permission.INTERNET"/>
    <application android:allowBackup="false" android:debuggable="true" android:extractNativeLibs="false" android:label="@string/app_name" android:supportsRtl="true" android:theme="@style/ClockTheme">
        <activity android:exported="true" android:launchMode="singleTask" android:name="com.personal.clock.ClockActivity">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
        <activity android:exported="false" android:name="com.personal.clock.SettingsActivity" android:theme="@style/ClockSettingsTheme"/>
    </application>
</manifest>
$ jadx --version   → 1.5.7
$ apktool --version → 3.0.3
```

## Подпись

Debug (по умолчанию Gradle), схема APK Signature Scheme v2:

```
$ apksigner verify -v /root/clock-recovered/out/app-debug.apk
Verifies
Verified using v1 scheme (JAR signing): false
Verified using v2 scheme (APK Signature Scheme v2): true
Number of signers: 1
```
