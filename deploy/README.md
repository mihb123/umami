# Chạy Umami cho các app

```bash
mkdir -p ~/umami-prod && cp docker-compose.yml cleanup.sh ~/umami-prod/
cp .env.example ~/umami-prod/.env && chmod 600 ~/umami-prod/.env   # điền giá trị
cd ~/umami-prod && docker compose up -d
```

- Dashboard: http://127.0.0.1:7030, chỉ nghe trên máy.
- Cập nhật: `docker compose pull app && docker compose up -d`. Quay lại bản cũ: đặt `IMAGE_TAG=3.5.1-<số>`.
- App gọi `POST /api/batch` từ backend, mỗi user là một phiên: `id` = mã user, `userAgent` cố định, thiết bị ghi ở `tag`.
- `cleanup` xoá số liệu cũ hơn `RETENTION_DAYS` ngày, chạy mỗi ngày một lần.
