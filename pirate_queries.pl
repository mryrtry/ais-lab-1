%% РАЗДЕЛ 1: ПРОСТЫЕ ЗАПРОСЫ ДЛЯ ПОИСКА ФАКТОВ

% Запрос 1.1: Поиск всех пиратов

    findall(Pirate, pirate(Pirate), Pirates),
    write('Все пираты: '), write(Pirates), nl, nl.

% Запрос 1.2: Поиск всех кораблей

    findall(Ship, ship(Ship), Ships),
    write('Все корабли: '), write(Ships), nl, nl.

% Запрос 1.3: Поиск всех островов

    findall(Island, island(Island), Islands),
    write('Все острова: '), write(Islands), nl, nl.

% Запрос 1.4: Поиск навыков конкретного пирата

    findall(Skill, has_skill('Anne Bonny', Skill), Skills),
    write('Навыки Энн Бонни: '), write(Skills), nl, nl.

% Запрос 1.5: Поиск опасностей на острове

    island_danger('Devil''s Anvil', Danger),
    write('Опасность на Devil''s Anvil: '), write(Danger), nl, nl.

%% РАЗДЕЛ 2: ЗАПРОСЫ С ЛОГИЧЕСКИМИ ОПЕРАТОРАМИ

% Запрос 2.1: Комбинация И и НЕ - пираты без навыков навигации

    pirate(Pirate),
    \+ has_skill(Pirate, 'navigation'),
    write('Пират без навигации: '), write(Pirate), nl.

% Запрос 2.2: Сложная дизъюнкция - пираты с боевыми навыками

    (has_skill(Pirate, 'swordsmanship'); has_skill(Pirate, 'artillery')),
    write('Боевой пират: '), write(Pirate), 
    write(' | Навыки: '), findall(Skill, has_skill(Pirate, Skill), Skills), write(Skills), nl.

% Запрос 2.3: Отрицание с конъюнкцией - безопасные острова с сокровищами

    island(Island),
    \+ island_danger(Island, _),
    island_has_treasure(Island, Treasure),
    write('Безопасный остров с сокровищем: '), write(Island), 
    write(' -> '), write(Treasure), nl.

% Запрос 2.4: Комплексное условие - капитаны с определенными навыками

    ship_captain(Ship, Captain),
    (has_skill(Captain, 'navigation'); has_skill(Captain, 'charisma')),
    write('Капитан: '), write(Captain), 
    write(' | Корабль: '), write(Ship), 
    write(' | Навыки: '), findall(Skill, has_skill(Captain, Skill), Skills), write(Skills), nl.

%% РАЗДЕЛ 3: ЗАПРОСЫ С ПЕРЕМЕННЫМИ

% Запрос 3.1: Поиск всех союзнических отношений

    ally(Pirate1, Pirate2),
    write('Союзники: '), write(Pirate1), write(' и '), write(Pirate2), nl.

% Запрос 3.2: Поиск всех враждебных отношений

    rival(Pirate1, Pirate2),
    write('Соперники: '), write(Pirate1), write(' и '), write(Pirate2), nl.

% Запрос 3.3: Поиск кораблей по месту стоянки

    ship_anchored_at(Ship, Island),
    write('Корабль '), write(Ship), write(' пришвартован на '), write(Island), nl.

% Запрос 3.4: Поиск пиратов по локации и наличию предметов

    located_at(Pirate, Island),
    owns(Pirate, Item),
    write('На '), write(Island), write(' находится '), write(Pirate), 
    write(' с предметом: '), write(Item), nl.

% Запрос 3.5: Поиск капитанов и их кораблей

    ship_captain(Ship, Captain),
    located_at(Captain, Island),
    write('Капитан '), write(Captain), 
    write(' командует '), write(Ship), 
    write(' и находится на '), write(Island), nl.

%% РАЗДЕЛ 4: ЗАПРОСЫ, ТРЕБУЮЩИЕ ВЫПОЛНЕНИЯ ПРАВИЛ

% Запрос 4.1: Использование правила pirates_on_island

    pirates_on_island('Port Royal', Pirate),
    write('На Port Royal находится: '), write(Pirate), nl.

% Запрос 4.2: Использование правила can_attack_ship

    (can_attack_ship(Pirate) ->
        write('Может атаковать корабли: '), write(Pirate), nl
    ; 
        write('Пиратов, способных атаковать корабли, нет'), nl
    ).

% Запрос 4.3: Использование правила potential_mission_allies

    (potential_mission_allies('Anne Bonny', Ally, Island) ->
        write('Потенциальный союзник: '), write(Ally), 
        write(' на острове: '), write(Island), nl
    ; 
        write('Потенциальных союзников нет'), nl
    ).

% Запрос 4.4: Использование правила dangerous_islands_for_pirate

    dangerous_islands_for_pirate('Jack Sparrow', Island),
    write('Опасный остров для Джека Воробья: '), write(Island), nl.

% Запрос 4.5: Использование вспомогательного правила find_available_treasures

    find_available_treasures('Blackbeard').

% Запрос 4.6: Проверка всех пиратов на готовность к плаванию

    pirate(Pirate),
    (ready_for_voyage(Pirate) ->
        write('Готов к плаванию: '), write(Pirate), nl
    ; 
        write('Не готов: '), write(Pirate), nl
    ).

%% РАЗДЕЛ 5: КОМПЛЕКСНЫЕ ЗАПРОСЫ

% Запрос 5.1: Полный анализ команды корабля

    write('КАПИТАН: '),
    ship_captain('The Black Pearl', Captain), write(Captain), nl,
    write('Навыки капитана: '), 
    findall(Skill, has_skill(Caption, Skill), CapSkills), write(CapSkills), nl,
    write('Предметы капитана: '),
    findall(Item, owns(Caption, Item), CapItems), write(CapItems), nl, nl,
    
    write('ЧЛЕНЫ ЭКИПАЖА:'), nl,
    crew_member(Member, 'The Black Pearl'),
    Member \= Captain,
    write('- '), write(Member), nl,
    write('  Навыки: '), findall(Skill, has_skill(Member, Skill), MemSkills), write(MemSkills), nl,
    write('  Предметы: '), findall(Item, owns(Member, Item), MemItems), write(MemItems), nl.

% Запрос 5.5: Стратегический анализ всех доступных сокровищ

    pirate(Pirate),
    write('ПИРАТ: '), write(Pirate), nl,
    
    write('Доступные сокровища:'), nl,
    (available_treasures_for_pirate(Pirate, Island, Treasure) ->
        write('- Остров: '), write(Island), write(' -> '), write(Treasure), nl,
        write('  Опасности: '),
        (island_danger(Island, Danger) -> write(Danger) ; write('нет')), nl,
        write('  Другие пираты на острове: '),
        findall(P, (located_at(P, Island), P \= Pirate), Others),
        (Others = [] -> write('никого') ; write(Others)), nl
    ; 
        write('- Нет доступных сокровищ'), nl
    ),
    nl.

% Запрос 5.6: Анализ боевых возможностей пиратов

    pirate(Pirate),
    write('ПИРАТ: '), write(Pirate), nl,
    
    write('Боевые навыки: '),
    findall(Skill, (has_skill(Pirate, Skill), 
                   (Skill = 'swordsmanship'; Skill = 'artillery')), CombatSkills),
    (CombatSkills = [] -> write('нет') ; write(CombatSkills)), nl,
    
    write('Может использовать оружие: '),
    findall(Item, (can_use(Pirate, Item), 
                  (Item = 'cutlass'; Item = 'flintlock pistol')), Weapons),
    (Weapons = [] -> write('нет') ; write(Weapons)), nl,
    
    write('Союзники: '),
    findall(Ally, ally(Pirate, Ally), Allies),
    (Allies = [] -> write('нет') ; write(Allies)), nl,
    
    write('Враги: '),
    findall(Enemy, rival(Pirate, Enemy), Enemies),
    (Enemies = [] -> write('нет') ; write(Enemies)), nl,
    
    write('Может атаковать корабли: '),
    (can_attack_ship(Pirate) -> write('да') ; write('нет')), nl, nl.

% Запрос 5.7: Поиск оптимальных маршрутов для сокровищ

    pirate(Pirate),
    ready_for_voyage(Pirate),
    write('ПИРАТ: '), write(Pirate), nl,
    
    write('Безопасные острова с сокровищами:'), nl,
    (safe_island_for_pirate(Pirate, Island),
     island_has_treasure(Island, Treasure) ->
        write('- '), write(Island), write(' -> '), write(Treasure), nl,
        write('  Плывём: '),
        (located_at(Pirate, CurrentIsland),
         write('от '), write(CurrentIsland)), nl
    ; 
        write('- Нет безопасных маршрутов'), nl
    ),
    nl.