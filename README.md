# LearnManager

バージョン: 1.0.0 / 更新日: 2026-12-22

## 概要

日頃の学習内容の記録を行うアプリを制作します。

## 技術構成

| 区分 | 言語・技術 | フレームワーク・ツール |
|---|---|---|
| フロントエンド | TypeScript | React, pnpm |
| バックエンド | Python | Flask, SQLAlchemy, uv |
| DB | PostgreSQL | - |
| API | REST API | - |

## ディレクトリ構成

```
frontend/
backend/
docs/
```

## 環境準備

初回のみ実施する。依存パッケージが変更された場合は、インストールを再実行する。

### 必要なもの

- Node.js、pnpm
- Python、uv
- PostgreSQL 17

### フロントエンド

```
cd frontend
pnpm install
```

### バックエンド

1. 依存パッケージをインストールする(仮想環境も作成される)

   ```
   cd backend
   uv sync
   ```

2. PostgreSQLにデータベースを作成する
3. `.env.example` をコピーして `.env` を作成し、DB接続情報と `LOG_DIR`(ログの出力先)を設定する

## 起動方法

### フロントエンド

```
cd frontend
pnpm dev
```

### バックエンド

```
cd backend
uv run flask run
```

## 関連ドキュメント

- [コーディングルール](coding-rule.md)
- [プロジェクトルール](project-rule.md)
