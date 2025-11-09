-- Заполняем таблицу направлений
INSERT INTO cls_direction (id, name, time_create, id_type_direction)
VALUES
    (1, 'IT', '2025-11-05 08:50:53.168009', 3)
    ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
                            time_create = EXCLUDED.time_create,
                            id_type_direction = EXCLUDED.id_type_direction;


-- Заполняем таблицу целей
INSERT INTO cls_purpose (
    id, name, results, id_complexity, id_priority, id_direction,
    time_create, time_start, deadline, reasons_for_doing,
    is_done, wasted_time, is_suspended, time_suspended, is_deleted, cause_deleted
) VALUES
      (
          1, 'test', 'test', 1, 1, 1,
          '2025-11-05 08:18:31.911066', '2025-08-05 18:18:11.000000', '2025-11-05 16:18:28.000000',
          '', false, NULL, false, NULL, false, ''
      ),
      (
          5, 'Освоение основ программирования', '1. Освоить основы ООП и прочее', 2, 3, 1,
          '2025-11-08 19:59:28.328000', '2025-11-08 00:00:00.000000', '2025-11-22 00:00:00.000000',
          '', false, NULL, false, NULL, false, ''
      ),
      (
          6, 'Освоение основ программирования', '1. Освоить основы ООП и прочее', 2, 3, 1,
          '2025-11-08 20:00:55.415000', '2025-11-08 00:00:00.000000', '2025-11-22 00:00:00.000000',
          '', false, NULL, false, NULL, false, ''
      )
    ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
                            results = EXCLUDED.results,
                            id_complexity = EXCLUDED.id_complexity,
                            id_priority = EXCLUDED.id_priority,
                            id_direction = EXCLUDED.id_direction,
                            time_create = EXCLUDED.time_create,
                            time_start = EXCLUDED.time_start,
                            deadline = EXCLUDED.deadline,
                            reasons_for_doing = EXCLUDED.reasons_for_doing,
                            is_done = EXCLUDED.is_done,
                            wasted_time = EXCLUDED.wasted_time,
                            is_suspended = EXCLUDED.is_suspended,
                            time_suspended = EXCLUDED.time_suspended,
                            is_deleted = EXCLUDED.is_deleted,
                            cause_deleted = EXCLUDED.cause_deleted;


INSERT INTO cls_note (
    id, name, results, id_complexity, id_priority, id_purpose,
    time_create, date_start, time_start, deadline, reasons_for_doing,
    is_done, wasted_time, is_suspended, time_suspended, is_deleted,
    cause_deleted, is_default
) VALUES
      (
          15, 'Отправка писем', 'Рассылка уведомлений клиентам', 1, 1, 1,
          '2025-11-05 08:26:30.499737', '2025-11-09 10:00:00.000000', '10:00:00', '11:30:00',
          'Проверить корректность адресов и текста', true, '2025-11-05 08:00:00', false, '16:57:03',
          true, '', false
      ),
      (
          6, 'Разработка модуля отчетности', 'Модуль успешно внедрён и протестирован', 2, 3, 1,
          '2025-11-05 16:19:16.649000', '2025-11-05 08:00:00.000000', '09:00:00', '17:00:00',
          'Необходимо для оптимизации бизнес-процессов', true, '2025-11-05 08:00:00', false, '00:00:00',
          true, '', false
      ),
      (
          7, 'Подготовка отчета', 'Отчет по продажам за месяц', 2, 1, 1,
          '2025-11-05 08:26:30.499737', '2025-11-01 09:00:00.000000', '09:00:00', '18:00:00',
          'Собрать данные и проанализировать', true, '2025-11-05 08:00:00', false, '00:00:00',
          false, '', false
      ),
      (
          21, 'Анализ отчетности', 'Проверка финансовых показателей', 1, 1, 1,
          '2025-11-05 08:26:30.499737', '2025-11-15 09:00:00.000000', '09:00:00', '16:00:00',
          'Выявить отклонения и аномалии', true, '2025-11-05 08:00:00', false, '16:57:12',
          true, '', false
      ),
      (
          20, 'Настройка серверов', 'Обновление конфигурации и патчей', 1, 1, 1,
          '2025-11-05 08:26:30.499737', '2025-11-14 09:00:00.000000', '09:00:00', '17:00:00',
          'Обеспечить стабильную работу систем', false, '2025-11-05 08:00:00', false, '16:57:10',
          false, '', false
      ),
      (
          18, 'Подготовка инструкций', 'Составление руководства для сотрудников', 1, 1, 1,
          '2025-11-05 08:26:30.499737', '2025-11-12 09:00:00.000000', '09:00:00', '15:00:00',
          'Пошагово описать процессы работы', true, '2025-11-05 08:00:00', false, '16:57:07',
          false, '', false
      ),
      (
          9, 'Встреча с клиентом', 'Обсудить условия сотрудничества', 1, 1, 1,
          '2025-11-05 08:26:30.499737', '2025-11-03 14:00:00.000000', '14:00:00', '15:00:00',
          'Проверить все договоренности и вопросы', false, '2025-11-05 08:00:00', false, '16:56:56',
          false, '', false
      ),
      (
          12, 'Тестирование ПО', 'Проверка функционала новой версии', 1, 1, 1,
          '2025-11-05 08:26:30.499737', '2025-11-06 09:00:00.000000', '09:00:00', '18:00:00',
          'Пройти по чек-листу тестирования', true, '2025-11-05 08:00:00', false, '16:57:00',
          false, '', false
      ),
      (
          13, 'Созвон с поставщиком', 'Обсудить сроки поставки', 1, 1, 1,
          '2025-11-05 08:26:30.499737', '2025-11-07 13:00:00.000000', '13:00:00', '14:00:00',
          'Уточнить детали заказа', true, '2025-11-05 08:00:00', false, '16:57:01',
          false, '', false
      ),
      (
          10, 'Подготовка презентации', 'Создать слайды для проекта', 1, 1, 1,
          '2025-11-05 08:26:30.499737', '2025-11-04 09:30:00.000000', '09:30:00', '12:00:00',
          'Включить ключевые показатели и графики', true, '2025-11-05 08:00:00', false, '16:56:58',
          false, '', false
      )
    ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
                            results = EXCLUDED.results,
                            id_complexity = EXCLUDED.id_complexity,
                            id_priority = EXCLUDED.id_priority,
                            id_purpose = EXCLUDED.id_purpose,
                            time_create = EXCLUDED.time_create,
                            date_start = EXCLUDED.date_start,
                            time_start = EXCLUDED.time_start,
                            deadline = EXCLUDED.deadline,
                            reasons_for_doing = EXCLUDED.reasons_for_doing,
                            is_done = EXCLUDED.is_done,
                            wasted_time = EXCLUDED.wasted_time,
                            is_suspended = EXCLUDED.is_suspended,
                            time_suspended = EXCLUDED.time_suspended,
                            is_deleted = EXCLUDED.is_deleted,
                            cause_deleted = EXCLUDED.cause_deleted,
                            is_default = EXCLUDED.is_default;