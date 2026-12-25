-- task_statusesの初期データ。テーブルDDLの実行後に一度だけ実行する。
INSERT INTO public.task_statuses (status_id, status_name) VALUES
    (0, '未着手'),
    (1, '着手中'),
    (2, '保留'),
    (3, '完了');
