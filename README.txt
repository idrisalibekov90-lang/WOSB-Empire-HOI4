WOSB Empire — мод для Hearts of Iron IV (1.20.*)

СОДЕРЖИМОЕ / CONTENTS
  - common/national_focus/wosb_focus.txt — дерево фокусов Империи WOSB (24 новых фокуса
    правой ветки: индустриальная WOS_big_* и военная WOS_mil_*, flush-right x=71..81,
    + 3 завоевательных фокуса wosb_crimes-против ENG/FRA/USA после Great Crusade)
    + пост-крестовые ветки (13 фокусов): «Время гуманизма!» (WOS_post_humanism*,
    x=22, y=22..25), «С++ не должен существовать!» (WOS_post_no_cpp*,
    x=32, y=22..25) и общая военная ветка WOS_post_mil_* (x=27, y=27..31)
  - common/ideas/wosb_ideas.txt — 77 идей (национальные духи и идеи), включая 13 идей
    пост-крестовых веток
  - common/ideas/wosb_only_war_ideas.txt — 13 скрытых временных идей (timed ideas)
    для периодических ивентов и базовая идея режима wosb_only_war_global_law
    (мгновенное оправдание войны без затрат политвласти: justify_war_goal_time = -0.95,
    generate_wargoal_tension = -1.0, ai_focus_aggressive_factor = 1.0)
  - common/game_rules/wosb_game_rules.txt — игровое правило wosb_only_war
    («В 20 веке нет ничего, кроме войны», опции YES/NO, по умолчанию NO)
  - common/scripted_effects/wosb_only_war_effects.txt — эффекты режима: мгновенная
    подготовка при активации (роспуск фракций, освобождение марионеток, отмена гарантий
    и пактов, set_rule: запрет фракций, марионеток, добровольцев и гарантий — no
    can_create_factions / can_join_factions / can_puppet / can_send_volunteers /
    can_guarantee_other_ideologies, выдача wosb_only_war_global_law всем странам)
    и три волны объявления войн через отложенные hidden-ивенты на координаторе
    WSB: волна 1 (мажоры, random_other_country, день 1), волна 2 (державы с
    num_of_factories > 15 и is_major = no — соседям, через 15 дней), волна 3 (малые
    страны с 15 заводами и меньше: NOT = { num_of_factories > 15 }, is_major = no —
    соседям, через 30 дней); все declare_war_on строго type = annex_everything;
    еженедельное расширение wosb_only_war_weekly_escalation — одна случайная страна
    объявляет войну одной случайной стране (random_country -> random_other_country,
    без циклов every_country); ежемесячный wosb_only_war_maintain выдаёт закон новым
    странам и повторно применяет set_rule (запрет мира/альянсов) для новых стран
  - common/on_actions/wosb_on_actions.txt — on_startup (при правиле YES — событие
    wosb_only_war.2 с кнопкой активации; при NO — событие wosb_only_war.1),
    on_monthly (wosb_only_war_maintain — выдача wosb_only_war_global_law и set_rule
    странам, у кого их ещё нет) и on_weekly (wosb_only_war_weekly_escalation — 1 война
    в неделю)
  - common/defines/wosb_only_war_defines.lua — Lua-дефайны только для этого мода:
    NDiplomacy.BASE_PEACE_PUPPET_FACTOR = 0, NDiplomacy.BASE_PEACE_LIBERATE_FACTOR = 0
    (на мирной конференции только аннексия, без марионеток и освобождений),
    BASE_CONDITIONAL_PEACE_WARESCORE_RATIO = 100.0 и
    BASE_CONDITIONAL_PEACE_MONTHS = 99999 (условная капитуляция/сепаратный мир
    недоступны — война идёт до полной аннексии)
  - events/wosb_only_war_events.txt — стартовые ивенты wosb_only_war.1/.2 (активация
    спрятана в hidden_effect, на кнопке короткий тултип WOSB_ONLY_WAR_ACTIVATE_TT),
    скрытые ивенты волн wosb_only_war.100/.101/.102 (Majors / Middle / Minor powers)
    и пул из 8 периодических ивентов жестокости войны wosb_only_war.10..17
    (карательные рейды, тотальная мобилизация, сожжение архивов, голод и беженцы,
    расстрелы паникёров, трудовые армии, беженцы на дорогах, «Ни шагу назад»)
  - common/country_leader/wosb_traits.txt — трейт wosb_living_god_prophet («Живой Бог-Пророк»)
  - events/wosb_events.txt, events/wosb_war_crimes_events.txt — мировые новости и ивенты
    о чистках/военных преступлениях Империи (wosb_crimes.1/.2/.3) и ивент wosb.10
    о провозглашении Живого Бога-Пророка (картинка news_event_wosb_living_god)
  - common/opinion_modifiers/wosb_opinions.txt — wosb_war_crimes_outrage (-100/36 мес),
    wosb_sanctions_embargo (-75/24 мес, trade=yes)
  - common/bookmarks, history/countries, localisation — стартовая закладка и история WSB

ДВУЯЗЫЧНАЯ ЛОКАЛИЗАЦИЯ / BILINGUAL LOCALISATION
  - localisation/russian/wosb_l_russian.yml (l_russian:) — полный русский текст
  - localisation/english/wosb_l_english.yml (l_english:) — полный английский текст
  - localisation/russian/wosb_only_war_l_russian.yml и
    localisation/english/wosb_only_war_l_english.yml — локализация режима
    «В 20 веке нет ничего, кроме войны» (правило, ивенты, опции, идеи; 84 ключа в каждом)
  Движок автоматически выбирает файлы по language= в settings.txt; в EN-значениях 0
  кириллицы — ?????? невозможны. Ключи обоих языков совпадают 1:1 (758 ключей).

УСТАНОВКА (вариант 1 — папка в лаунчере) / INSTALL (folder mod)
  1. Скопируйте wosb_mod/ и wosb_mod.mod в <документы>/Paradox Interactive/Hearts of Iron IV/mod/
  2. Включите мод "WOSB Empire" в лаунчере (dlc_load.json: enabled_mods = ["mod/wosb_mod.mod"])
  3. Запуск: D:\Games\hoi4\Launch_WOSB.cmd (userdir вне OneDrive, autosave=NONE, text saves)

УСТАНОВКА (вариант 2 — Paradox Mods / ZIP) / INSTALL (Paradox Mods / ZIP)
  Используйте WOSB_Empire_ParadoxMods.zip (плоская структура без вложенной папки).

СОСТАВ АРХИВА / ARCHIVE CONTENTS
  WOSB_Empire_Release.zip: wosb_mod/ (common, events, history, interface, gfx,
  localisation, descriptor.mod) + wosb_mod.mod + README.txt
  WOSB_Empire_ParadoxMods.zip: плоско common, events, history, interface, gfx,
  localisation, descriptor.mod (без вложенной папки — формат сайта Paradox Mods)

ТЕХНИЧЕСКИЕ ЗАМЕТКИ / TECHNICAL NOTES
  - Тег страны: WSB (common/country_tags/wosb_tags.txt: WSB = "countries/WOSB.txt")
  - Ванильные иконки фокусов и картинки ивентов (GFX_report_event_generic_riot,
    GFX_news_event_generic_ruins) — серых заглушек нет
  - Скобки всех файлов сбалансированы; локализация: одиночный UTF-8 BOM, отступ 2 пробела

v1.1.0 - Fallen Angel story event, portrait and bilingual localization
