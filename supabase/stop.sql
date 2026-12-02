-- 12-02 S.Lee: 대회 종료 (11-27). 시장 데이터 예약 수집을 모두 멈춤. 표 · 데이터는 그대로 남아 대시보드는 마지막 값으로 보임
-- Supabase → SQL Editor → New query 에 붙여넣고 Run. 다시 켜려면 kospi.sql · flow.sql · realtime.sql · spx.sql 을 다시 실행
select cron.unschedule(jobname) from cron.job where jobname in ('market_tick', 'kospi', 'flow', 'spx');
select jobname, schedule from cron.job;   -- 남은 예약 작업 확인 (비어 있으면 끝)
