# tasks

## テーブル情報

| 項目                           | 値                                                                                                   |
|:-------------------------------|:-----------------------------------------------------------------------------------------------------|
| システム名                     | LearnManager_TableDefinition                                                                         |
| サブシステム名                 |                                                                                                      |
| スキーマ名                     | public                                                                                               |
| 物理テーブル名                 | tasks                                                                                                |
| 論理テーブル名                 |                                                                                                      |
| 作成者                         | kjfdk                                                                                                |
| 作成日                         | 2026/12/25                                                                                           |
| RDBMS                          | PostgreSQL 17.11 on x86_64-windows, compiled by msvc-19.44.35229, 64-bit 17.11                       |



## カラム情報

| No. | 論理名                         | 物理名                         | データ型                       | Not Null | デフォルト           | 備考                           |
|----:|:-------------------------------|:-------------------------------|:-------------------------------|:---------|:---------------------|:-------------------------------|
|   1 |                                | task_id                        | uuid                           | Yes (PK) | gen_random_uuid()    |                                |
|   2 |                                | user_id                        | uuid                           | Yes      |                      |                                |
|   3 |                                | task_name                      | text                           | Yes      |                      |                                |
|   4 |                                | description                    | text                           |          |                      |                                |
|   5 |                                | target_day                     | date                           |          |                      |                                |
|   6 |                                | status_id                      | smallint                       | Yes      | 0                    |                                |
|   7 |                                | is_archived                    | boolean                        | Yes      | false                |                                |
|   8 |                                | created_at                     | timestamp(6) with time zone    | Yes      | CURRENT_TIMESTAMP    |                                |
|   9 |                                | updated_at                     | timestamp(6) with time zone    | Yes      | CURRENT_TIMESTAMP    |                                |



## インデックス情報

| No. | インデックス名                 | カラムリスト                             | ユニーク   | オプション                     | 
|----:|:-------------------------------|:-----------------------------------------|:-----------|:-------------------------------|
|   1 | tasks_pkey                     | task_id                                  | Yes        |                                |
|   2 | idx_tasks_user_archive_status  | user_id,is_archived,status_id            |            |                                |
|   3 | uq_tasks_user_name             | user_id,task_name                        | 制約       |                                |



## 制約情報

| No. | 制約名                         | 種類                           | 制約定義                       |
|----:|:-------------------------------|:-------------------------------|:-------------------------------|
|   1 | 2200_16628_1_not_null          | CHECK                          | task_id IS NOT NULL            |
|   2 | 2200_16628_2_not_null          | CHECK                          | user_id IS NOT NULL            |
|   3 | 2200_16628_3_not_null          | CHECK                          | task_name IS NOT NULL          |
|   4 | 2200_16628_6_not_null          | CHECK                          | status_id IS NOT NULL          |
|   5 | 2200_16628_7_not_null          | CHECK                          | is_archived IS NOT NULL        |
|   6 | 2200_16628_8_not_null          | CHECK                          | created_at IS NOT NULL         |
|   7 | 2200_16628_9_not_null          | CHECK                          | updated_at IS NOT NULL         |
|   8 | chk_tasks_description_length   | CHECK                          | (((description IS NULL) OR (char_length(description) \<= 500))) |
|   9 | chk_tasks_name_length          | CHECK                          | ((((char_length(btrim(task_name)) \>= 1) AND (char_length(btrim(task_name)) \<= 100)) AND (task_name = btrim(task_name)))) |
|  10 | tasks_pkey                     | PRIMARY KEY                    | task_id                        |
|  11 | uq_tasks_user_name             | UNIQUE                         | user_id,task_name              |



## 外部キー情報

| No. | 外部キー名                     | カラムリスト                             | 参照先                         | 参照先カラムリスト                       | ON DELETE    | ON UPDATE    |
|----:|:-------------------------------|:-----------------------------------------|:-------------------------------|:-----------------------------------------|:-------------|:-------------|
|   1 | tasks_status_id_fkey           | status_id                                | public.task_statuses           | status_id                                | RESTRICT     |              |
|   2 | tasks_user_id_fkey             | user_id                                  | public.users                   | user_id                                  | RESTRICT     |              |



## 外部キー情報(PK側)

| No. | 外部キー名                     | カラムリスト                             | 参照元                         | 参照元カラムリスト                       | ON DELETE    | ON UPDATE    |
|----:|:-------------------------------|:-----------------------------------------|:-------------------------------|:-----------------------------------------|:-------------|:-------------|
|   1 | records_task_id_fkey           | task_id                                  | public.records                 | task_id                                  | RESTRICT     |              |



## トリガー情報

| No. | トリガー名                     | イベント                                 | タイミング           | 条件                           |
|----:|:-------------------------------|:-----------------------------------------|:---------------------|:-------------------------------|



## RDBMS固有の情報

| No. | プロパティ名                   | プロパティ値                                                                                         |
|----:|:-------------------------------|:-----------------------------------------------------------------------------------------------------|
|   1 | schemaname                     | public                                                                                               |
|   2 | tablename                      | tasks                                                                                                |
|   3 | tableowner                     | postgres                                                                                             |
|   4 | tablespace                     |                                                                                                      |
|   5 | hasindexes                     | True                                                                                                 |
|   6 | hasrules                       | False                                                                                                |
|   7 | hastriggers                    | True                                                                                                 |
|   8 | rowsecurity                    | False                                                                                                |


