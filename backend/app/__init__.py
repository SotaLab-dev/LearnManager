from flask_openapi.models.info import Info
from flask_openapi.openapi import OpenAPI

from app.config import Config


def create_app() -> OpenAPI:
    """テストごとに独立したアプリを作れるよう、ファクトリーにする。"""
    app = OpenAPI(__name__, info=Info(title="LearnManager API", version="1.0.0"))

    app.config.from_object(Config)

    # flask-openapi側のデコレーターの型が不完全なため、この行だけ警告を抑止する
    @app.get("/api/health")  # pyright: ignore[reportUnknownMemberType, reportUntypedFunctionDecorator]
    def health() -> dict[str, str]:
        return {"status": "ok"}

    return app