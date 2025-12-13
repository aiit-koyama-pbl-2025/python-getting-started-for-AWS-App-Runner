FROM python:3.11

WORKDIR /app

# 依存関係をインストール
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# アプリケーションをコピー
COPY . .

# 静的ファイル収集
RUN python manage.py collectstatic --noinput

# エントリポイントスクリプトに実行権限を付与
COPY entrypoint.sh .
RUN chmod +x entrypoint.sh

# App Runner の PORT に合わせて実行
ENV PORT=8080

ENTRYPOINT ["./entrypoint.sh"]