import os

from dotenv import load_dotenv
from sqlalchemy import URL

# flask run以外(pytestなど)でも同じ設定を使えるようにするため、ここで読み込む
load_dotenv()


class Config:
    """接続情報をコードに残さないため、環境変数から組み立てる。"""

    SQLALCHEMY_DATABASE_URI = URL.create(
        drivername="postgresql+psycopg",
        username=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        host=os.environ["DB_HOST"],
        port=int(os.environ["DB_PORT"]),
        database=os.environ["DB_NAME"],
    )
    LOG_DIR = os.environ["LOG_DIR"]