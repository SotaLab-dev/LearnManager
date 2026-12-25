-- tasks: ユーザーごとの学習タスク、目標日、進捗状態、アーカイブ状態を管理するテーブル。
-- 同じユーザー内ではタスク名の重複を禁止する（大文字と小文字は区別）。
CREATE TABLE public.tasks (
    task_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES public.users(user_id) ON DELETE RESTRICT,
    task_name TEXT NOT NULL,
    description TEXT,
    target_day DATE,
    status_id SMALLINT NOT NULL DEFAULT 0 REFERENCES public.task_statuses(status_id) ON DELETE RESTRICT,
    is_archived BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_tasks_user_name UNIQUE (user_id, task_name),
    CONSTRAINT chk_tasks_name_length CHECK (
        char_length(btrim(task_name)) BETWEEN 1 AND 100
        AND task_name = btrim(task_name)
    ),
    CONSTRAINT chk_tasks_description_length CHECK (
        description IS NULL OR char_length(description) <= 500
    )
);

CREATE INDEX idx_tasks_user_archive_status
    ON public.tasks (user_id, is_archived, status_id);
