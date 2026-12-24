from flask import Flask

from app.config import Config


def create_app() -> Flask:
    """テストごとに独立したアプリを作れるよう、ファクトリーにする。"""
    app = Flask(__name__)


    app.config.from_object(Config)

    @app.get("/api/health")
    def health() -> dict[str, str]:
        return {"status": "ok"}

    return app