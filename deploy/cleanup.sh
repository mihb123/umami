#!/bin/sh
set -u
days=$((RETENTION_DAYS))
while true; do
  psql -v ON_ERROR_STOP=1 -q <<SQL && echo "$(date -Iseconds) đã xoá số liệu cũ hơn $days ngày" || echo "$(date -Iseconds) xoá lỗi, thử lại sau"
begin;
delete from event_data where created_at < now() - interval '$days days';
delete from website_event where created_at < now() - interval '$days days';
delete from session_data where created_at < now() - interval '$days days';
delete from session s where s.created_at < now() - interval '$days days'
  and not exists (select 1 from website_event e where e.website_id = s.website_id and e.session_id = s.session_id);
delete from session_link l where not exists (select 1 from session s where s.session_id = l.session_id);
commit;
SQL
  sleep 86400
done
