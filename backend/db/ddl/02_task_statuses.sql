-- task_statuses: 学習タスクの進行状態を定義するマスターテーブル。
-- status_idの意味は運用開始後に変更しない。
CREATE TABLE public.task_statuses (
    status_id SMALLINT PRIMARY KEY,
    status_name TEXT NOT NULL UNIQUE
);
