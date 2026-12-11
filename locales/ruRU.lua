-------------------------------------
-- Slacker's Tweak Suite: ruRU.lua --
-------------------------------------
-- Russian (Russia) localisation
-- Translator(s): ZamestoTV

if GetLocale() ~= "ruRU" then return end
local appName, app = ...
local L = app.locales

-- Core
L.NEW_VERSION_AVAILABLE =                "Доступна более новая версия %s аддона:" -- %s becomes the addon name

L.DEBUG_ENABLED =                        "Режим отладки включен"
L.DEBUG_DISABLED =                       "Режим отладки выключен."
L.INVALID_COMMAND =                      "Неверная команда"

-- Settings
L.VERSION =                              GAME_VERSION_LABEL .. ":" -- "Version"
L.SUPPORT_TEXTLONG1 =                    "Разработка этого аддона требует значительного времени и усилий."
L.SUPPORT_TEXTLONG2 =                    "Пожалуйста, рассмотрите возможность финансовой поддержки разработчика."
L.SUPPORT =                              "Поддержать"
L.BUY_ME_A_COFFEE =                      "Buy Me a Coffee" -- Brand name, if there isn't a localised version, keep it the way it is
L.THANK_YOU =                            "Спасибо!"
L.FEEDBACK_AND_HELP =                    "Обратная связь и помощь"
L.DISCORD =                              "Discord" -- Brand name, if there isn't a localised version, keep it the way it is
L.JOIN_DISCORD_SERVER =                  "Присоединиться к серверу Discord."
L.CTRL_C_COPY =                          "Ctrl+C — скопировать:"
L.LINK_COPIED =                          "Ссылка скопирована в буфер обмена"

L.KEYBINDINGS_AND_SLASH_COMMANDS =       SETTINGS_KEYBINDINGS_LABEL .. " & Слэш-команды" -- "Keybindings"
L.OPEN_SETTINGS =                        "Откройте настройки"

L.GENERAL =                              GENERAL -- "General"
L.CURSOR_GUIDE =                         "Направляющая курсора"
L.CURSOR_GUIDE_DESC =                    "Чтобы вам было легче следить за курсором, отобразите вокруг него направляющую."
L.CURSOR_GUIDE_COMBAT =                  "Только в бою"
L.CURSOR_GUIDE_COMBAT_DESC =             "Отображайте курсор только в бою."
L.SKIP_SEEN_CINEMATICS =                 "Пропуск просмотренных роликов"
L.SKIP_SEEN_CINEMATICS_DESC =            "Автоматически пропускать внутриигровые ролики, которые вы уже видели."
L.MOVE_CAST_TIMER =                      "Переместить таймер применения"
L.MOVE_CAST_TIMER_DESC =                 "Переместить таймер полосы применения заклинаний (если он включен в режиме редактирования) внутрь самой полосы."
L.HIDE_MICRO_MENU =                      "Скрыть микроменю"
L.HIDE_MICRO_MENU_DESC =                 "Скрывает игровое микроменю."

L.INVENTORY =                            INVENTORY_TOOLTIP -- "Inventory"
L.DISABLE_ALWAYS_COMPARE =               "Отключить постоянное сравнение"
L.DISABLE_ALWAYS_COMPARE_DESC =          "Отключить поведение постоянного сравнения предметов."
L.SHOW_TOKEN_PRICE =                     "Показать цену жетона WoW"
L.SHOW_TOKEN_PRICE_DESC =                "Отображать текущую цену жетона WoW в подсказке к предмету Жетон WoW."
L.SPLIT_BAG_COUNT =                      "Разделение количества мешков с реагентами"
L.SPLIT_BAG_COUNT_DESC =                 "Показывает свободные слоты ваших обычных сумок и сумки с реагентами отдельно над значком рюкзака."

L.LOOT =                                 LOOT -- "Loot"
L.INSTANT_CATALYST =                     "Мгновенная катализация"
L.INSTANT_CATALYST_DESC =                "Удерживайте Shift, чтобы мгновенно катализировать предмет, пропуская 5-секундный таймер."
L.INSTANT_VAULT =                        "Мгновенное Великое Хранилище"
L.INSTANT_VAULT_DESC =                   "Удерживайте Shift, чтобы мгновенно получить награду из Великого Хранилища, пропуская 5-секундный таймер."
L.SHOW_TOOLTIP =                         "Показывать подсказку"
L.SHOW_TOOLTIP_SETTING_DESC =            "Показывать подсказку, объясняющую, как работает эта функция. Текст кнопки все равно меняется, если это отключено."
L.HIDE_LOOT_ROLL_WINDOW =                "Скрыть окно бросков лута"
L.HIDE_LOOT_ROLL_WINDOW_DESC =           "Скрыть окно, показывающее броски лута и их результаты. Вы можете снова показать окно с помощью %s." -- %s becomes "/loot"
L.EXTENDED_MERCHANT_FRAME =              "Расширенное окно торговцев"
L.LEM_LOOT_ROLLS =                       "Розыгрыш добычи в режиме редактирования"
L.LEM_LOOT_ROLLS_DESC =                  "Добавить окно розыгрыша добычи Мне это нужно/Не откажусь в режим редактирования."
L.EXTENDED_MERCHANT_FRAME_DESC =         "Позволяет настроить количество строк и колонок с товарами на каждой странице у торговцев, а также добавляет строку поиска."
L.DISABLE_MERCHANT_FILTER =              "Отключить фильтр торговца"
L.DISABLE_MERCHANT_FILTER_DESC =         "Автоматически устанавливать все фильтры торговца на \"Все\", чтобы отображать предметы, обычно не показываемые для вашего класса."
L.DISABLE_MERCHANT_COMPARE =             "Отключить сравнение у торговцев"
L.DISABLE_MERCHANT_COMPARE_DESC1 =       "Отключает автоматическое сравнение экипировки при просмотре товаров у торговцев."
L.DISABLE_MERCHANT_COMPARE_DESC2 =       "Может быть несовместимо с аддонами, которые фильтруют ассортимент торговца."

L.WORLD =                                WORLD -- "World"
L.HALLOWSEND_NOTRICK =                   "[Тыквовин] Без уловок"
L.HALLOWSEND_NOTRICK_DESC =              "Сядьте, прежде чем выполнять задание «Кулек конфет», чтобы не дать себя обмануть и успокоить."
L.QUEST_SPARKLES =                       "Искры заданий"
L.QUEST_SPARKLES_DESC1 =                 "Показывать искры на объектах заданий и НПС, дающих задания. (Эти настройки нельзя разделить.)"
L.QUEST_SPARKLES_DESC2 =                 "Отключение этой функции требует перезапуска клиента."
L.MINIMAP_TARGET =                       "Цель на мини-карте"
L.MINIMAP_TARGET_DESC =                  "Показывать вашу цель и фокус на мини-карте."

L.SOUND =                                SOUND -- "Sound"
L.PLAY_QUEUE_SOUND =                     "Воспроизвести звук очереди"
L.PLAY_QUEUE_SOUND_DESC =                "Воспроизводить звук готовности очереди на главном канале, когда срабатывает любая очередь, включая поля боя и битвы питомцев."
L.PLAY_READYCHECK_SOUND =                "Звук проверки готовности"
L.PLAY_READYCHECK_SOUND_DESC =           "Воспроизводить звук проверки готовности на главном звуковом канале, когда она запускается."
L.PLAY_COUNTDOWN_SOUND =                 "Звук отсчета времени"
L.PLAY_COUNTDOWN_SOUND_DESC =            "Воспроизводить звук отсчета времени на главном звуковом канале, когда запускается таймер до пулла или любой другой отсчет."

L.ADDONS =                               "Аддоны"
L.DISABLE_HANDYNOTES_ALTRMB =            "Отключить HandyNotes Alt " .. app.IconRMB
L.DISABLE_HANDYNOTES_ALTRMB_DESC =       "Отключить привязку клавиш HandyNotes на карте, вместо этого включив ее для точек маршрута TomTom."
L.REQUIRES_RELOAD =                      REQUIRES_RELOAD -- "Requires Reload"
L.AH_PRICE_TOOLTIP =                     "Подсказка с ценой аукциона"
L.AH_PRICE_TOOLTIP_DESC1 =               "Показывать самую свежую информацию о ценах из Auctionator, Oribos Exchange или TradeSkillMaster."
L.AH_PRICE_TOOLTIP_DESC2 =               "Также округляет значения и исправляет отображение цен в окне профессий, рецептах и ценах на питомцев."

-- UI
L.GET_IT_NOW =                           "Получить сейчас!"
L.HOLD_SHIFT_TOOLTIP =                   "Удерживайте Shift, чтобы мгновенно получить предмет, пропуская 5-секундный таймер."
L.REGION =                               "%s Регион" -- %s becomes an abbreviated region name such as "EU" or "US"
L.RULESET = {}
L.RULESET[0] =                           "Набор правил"
L.RULESET[1] =                           GDAPI_REALMTYPE_NORMAL -- "Normal"
L.RULESET[2] =                           GDAPI_REALMTYPE_PVP -- "PvP"
L.RULESET[3] =                           "Ролевой"
L.RULESET[4] =                           "Ролевой PvP"
L.RULESET[5] =                           GUILD_PLAYSTYLE_HARDCORE -- "Hardcore"
L.ROWS =                                 "Строки:"
L.COLUMNS =                              "Колонки:"
L.QUEST_SPARKLES_WARNING =               "Попытка применить Искры заданий более 5 раз. Возможно, другой аддон также отслеживает эти CVars."
