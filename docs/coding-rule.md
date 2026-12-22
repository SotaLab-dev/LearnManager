# コーディングルール

バージョン: 1.1.0 / 更新日: 2026-12-22

## 共通

### 命名規則

| 対象 | ルール | 例 |
|---|---|---|
| TSの変数・関数 | camelCase | userName |
| Reactコンポーネント・型 | PascalCase | CourseList |
| Pythonの変数・関数 | snake_case | user_name |
| Pythonのクラス | PascalCase | CourseService |
| 定数 | UPPER_SNAKE_CASE | MAX_COUNT |
| DBのテーブル・カラム | snake_case | created_at |

### 文言

- フロントエンドの文言は `messages.ts` に集約する
- バックエンドの文言は `messages.py` に集約する

### コメント

- コメントには「何をしているか」ではなく「なぜそうしたのか」を記載する
- TypeScriptはJSDoc形式で書く
- Pythonはdocstringで書く

```ts
/**
 * 二重登録を防ぐため、送信中はボタンを無効にする。
 */
const isDisabled = isSubmitting;
```

```python
def delete_course(course_id: int) -> None:
    """受講履歴を残すため、物理削除ではなく論理削除にする。"""
```

## フロントエンド

### フォルダー構成

- 画面ごと、コンポーネントごとにフォルダーを作成する

```
CourseList/
  CourseList.tsx    表示
  useCourseList.ts  ロジック(hooks)
  styles.ts         スタイル
  types.ts          型定義
```

- 複数のコンポーネント(画面)で使うhooksは `hooks/` にまとめる
- 純粋関数は `utils/` にまとめる

### 実装

- ロジックはhooksに集約する
- スタイルは `styles.ts` に集約する
- 色定義は `colors.ts` に集約する
- 型定義は `types.ts` に集約する
- `any` は使わない

### コミット前の確認

- `pnpm check`(フォーマット)
- `pnpm build`(ビルド)

## バックエンド

### フォルダー構成

| フォルダー | 役割 |
|---|---|
| api/ | リクエストの受付とレスポンス(Blueprintを使用) |
| services/ | 業務ロジック |
| repositories/ | DB操作 |
| schemas/ | 入力チェックと出力の形 |
| models/ | SQLAlchemyのモデル |
| utils/ | 純粋関数 |

- 呼び出しは api → services → repositories の順とする
- APIは機能ごとにBlueprintを分ける

### 実装

- 関数には型ヒントを付ける
- DBの変更はマイグレーション(Alembic)で管理する
- 接続情報や秘密情報はコードに書かず `.env` で管理する

### ログ

- ログは `.env` の `LOG_DIR` で指定したフォルダーに作成する
- パスワードなどの秘密情報はログに出力しない

### コミット前の確認

- `uv run ruff check`
- `uv run ruff format`
- `uv run pytest`

## API

- URLは複数形の名詞にする(例: `GET /api/courses/{id}`)
- JSONのキーはcamelCaseに統一する
- エラー形式を統一する: `{"error": {"code": "...", "message": "..."}}`
