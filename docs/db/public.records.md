# records

## テーブル情報

| 項目                           | 値                                                                                                   |
|:-------------------------------|:-----------------------------------------------------------------------------------------------------|
| システム名                     | LearnManager_TableDefinition                                                                         |
| サブシステム名                 |                                                                                                      |
| スキーマ名                     | public                                                                                               |
| 物理テーブル名                 | records                                                                                              |
| 論理テーブル名                 |                                                                                                      |
| 作成者                         | kjfdk                                                                                                |
| 作成日                         | 2026/12/25                                                                                           |
| RDBMS                          | PostgreSQL 17.11 on x86_64-windows, compiled by msvc-19.44.35229, 64-bit 17.11                       |



## カラム情報

| No. | 論理名                         | 物理名                         | データ型                       | Not Null | デフォルト           | 備考                           |
|----:|:-------------------------------|:-------------------------------|:-------------------------------|:---------|:---------------------|:-------------------------------|
|   1 |                                | record_id                      | uuid                           | Yes (PK) | gen_random_uuid()    |                                |
|   2 |                                | task_id                        | uuid                           | Yes      |                      |                                |
|   3 |                                | learn_day                      | date                           | Yes      |                      |                                |
|   4 |                                | learn_minutes                  | integer                        | Yes      |                      |                                |
|   5 |                                | note                           | text                           |          |                      |                                |
|   6 |                                | created_at                     | timestamp(6) with time zone    | Yes      | CURRENT_TIMESTAMP    |                                |
|   7 |                                | updated_at                     | timestamp(6) with time zone    | Yes      | CURRENT_TIMESTAMP    |                                |



## インデックス情報

| No. | インデックス名                 | カラムリスト                             | ユニーク   | オプション                     | 
|----:|:-------------------------------|:-----------------------------------------|:-----------|:-------------------------------|
|   1 | records_pkey                   | record_id                                | Yes        |                                |
|   2 | idx_records_task_day           | task_id,learn_day                        |            |                                |



## 制約情報

| No. | 制約名                         | 種類                           | 制約定義                       |
|----:|:-------------------------------|:-------------------------------|:-------------------------------|
|   1 | 2200_16654_1_not_null          | CHECK                          | record_id IS NOT NULL          |
|   2 | 2200_16654_2_not_null          | CHECK                          | task_id IS NOT NULL            |
|   3 | 2200_16654_3_not_null          | CHECK                          | learn_day IS NOT NULL          |
|   4 | 2200_16654_4_not_null          | CHECK                          | learn_minutes IS NOT NULL      |
|   5 | 2200_16654_6_not_null          | CHECK                          | created_at IS NOT NULL         |
|   6 | 2200_16654_7_not_null          | CHECK                          | updated_at IS NOT NULL         |
|   7 | chk_records_note_length        | CHECK                          | (((note IS NULL) OR (char_length(note) \<= 500))) |
|   8 | records_learn_minutes_check    | CHECK                          | (((learn_minutes \>= 1) AND (learn_minutes \<= 480))) |
|   9 | records_pkey                   | PRIMARY KEY                    | record_id                      |



## 外部キー情報

| No. | 外部キー名                     | カラムリスト                             | 参照先                         | 参照先カラムリスト                       | ON DELETE    | ON UPDATE    |
|----:|:-------------------------------|:-----------------------------------------|:-------------------------------|:-----------------------------------------|:-------------|:-------------|
|   1 | records_task_id_fkey           | task_id                                  | public.tasks                   | task_id                                  | RESTRICT     |              |



## 外部キー情報(PK側)

| No. | 外部キー名                     | カラムリスト                             | 参照元                         | 参照元カラムリスト                       | ON DELETE    | ON UPDATE    |
|----:|:-------------------------------|:-----------------------------------------|:-------------------------------|:-----------------------------------------|:-------------|:-------------|



## トリガー情報

| No. | トリガー名                     | イベント                                 | タイミング           | 条件                           |
|----:|:-------------------------------|:-----------------------------------------|:---------------------|:-------------------------------|



## RDBMS固有の情報

| No. | プロパティ名                   | プロパティ値                                                                                         |
|----:|:-------------------------------|:-----------------------------------------------------------------------------------------------------|
|   1 | schemaname                     | public                                                                                               |
|   2 | tablename                      | records                                                                                              |
|   3 | tableowner                     | postgres                                                                                             |
|   4 | tablespace                     |                                                                                                      |
|   5 | hasindexes                     | True                                                                                                 |
|   6 | hasrules                       | False                                                                                                |
|   7 | hastriggers                    | True                                                                                                 |
|   8 | rowsecurity                    | False                                                                                                |


