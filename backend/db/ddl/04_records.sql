-- records: どのタスクをいつ何分学習したか、学習メモとともに記録するテーブル。
-- 所有ユーザーはtasks.user_idを通じて判定するため、user_idは重複保存しない。
CREATE TABLE public.records (
    record_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID NOT NULL REFERENCES public.tasks(task_id) ON DELETE RESTRICT,
    learn_day DATE NOT NULL,
    learn_minutes INTEGER NOT NULL CHECK (learn_minutes BETWEEN 1 AND 480),
    note TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_records_note_length CHECK (
        note IS NULL OR char_length(note) <= 500
    )
);

CREATE INDEX idx_records_task_day ON public.records (task_id, learn_day DESC);
