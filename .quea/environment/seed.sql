-- E2E seed: reservation data layered on top of `python -m app.dev.seed`.
-- Order matters (FKs): reservations -> reservation_tables -> reservation_logs.
-- ON CONFLICT DO NOTHING keeps this idempotent if the app seed already created some rows.
BEGIN;

INSERT INTO public.reservations (id,shop_id,reservation_code,customer_id,start_at,end_at,party_size,status,"source",special_requests,internal_note,created_at,updated_at,seated_at,completed_at,final_fee,cancelled_at,cancel_reason) OVERRIDING SYSTEM VALUE VALUES
     (1,'44444444-4444-4444-8444-444444444444'::uuid,'BKP2EV6YMB','11111111-1111-4111-8111-111111111111'::uuid,'2026-12-03 14:00:00+08','2026-12-03 16:00:00+08',4,'confirmed','online',NULL,NULL,'2026-11-24 12:42:17.737194+08','2026-11-24 12:42:17.737194+08',NULL,NULL,NULL,NULL,NULL),
     (2,'44444444-4444-4444-8444-444444444444'::uuid,'BK7WWMEDXE','11111111-1111-4111-8111-111111111111'::uuid,'2026-11-28 14:00:00+08','2026-11-28 16:00:00+08',2,'confirmed','online',NULL,NULL,'2026-11-24 16:27:16.792521+08','2026-11-24 16:27:16.792521+08',NULL,NULL,NULL,NULL,NULL),
     (3,'44444444-4444-4444-8444-444444444444'::uuid,'BK652EK7ZM','11111111-1111-4111-8111-111111111111'::uuid,'2026-12-28 14:00:00+08','2026-12-28 16:00:00+08',2,'cancelled','online',NULL,NULL,'2026-11-24 16:35:01.55709+08','2026-11-24 16:56:59.416463+08',NULL,NULL,NULL,'2026-11-24 16:56:59.427416+08',NULL),
     (4,'44444444-4444-4444-8444-444444444444'::uuid,'BKK3QJHPLP','11111111-1111-4111-8111-111111111111'::uuid,'2026-11-27 15:00:00+08','2026-11-27 19:00:00+08',3,'completed','online','揪團：新手團',NULL,'2026-11-25 16:55:14.019402+08','2026-11-25 16:56:38.985186+08','2026-11-25 16:56:18.850508+08','2026-11-25 16:56:38.993029+08',180.00,NULL,NULL)
ON CONFLICT DO NOTHING;

INSERT INTO public.reservation_tables (shop_id,reservation_id,table_id,start_at,end_at,is_active) VALUES
     ('44444444-4444-4444-8444-444444444444'::uuid,1,1,'2026-12-03 14:00:00+08','2026-12-03 16:00:00+08',true),
     ('44444444-4444-4444-8444-444444444444'::uuid,3,1,'2026-12-28 14:00:00+08','2026-12-28 16:00:00+08',false),
     ('44444444-4444-4444-8444-444444444444'::uuid,2,2,'2026-11-28 14:00:00+08','2026-11-28 16:00:00+08',true),
     ('44444444-4444-4444-8444-444444444444'::uuid,4,5,'2026-11-27 15:00:00+08','2026-11-27 19:00:00+08',false)
ON CONFLICT DO NOTHING;

INSERT INTO public.reservation_logs (id,shop_id,reservation_id,"action",old_data,new_data,operator_type,operator_id,operator_name,created_at) OVERRIDING SYSTEM VALUE VALUES
     (1,'44444444-4444-4444-8444-444444444444'::uuid,1,'create','null','{"end_at": "2026-12-03T16:00:00+08:00", "status": "confirmed", "tables": ["A"], "start_at": "2026-12-03T14:00:00+08:00", "party_size": 4}','customer','11111111-1111-4111-8111-111111111111','測試玩家','2026-11-24 12:42:17.737194+08'),
     (2,'44444444-4444-4444-8444-444444444444'::uuid,2,'create','null','{"end_at": "2026-11-28T16:00:00+08:00", "status": "confirmed", "tables": ["A"], "start_at": "2026-11-28T14:00:00+08:00", "party_size": 2}','customer','11111111-1111-4111-8111-111111111111','測試玩家','2026-11-24 16:27:16.792521+08'),
     (3,'44444444-4444-4444-8444-444444444444'::uuid,3,'create','null','{"end_at": "2026-12-28T16:00:00+08:00", "status": "confirmed", "tables": ["A"], "start_at": "2026-12-28T14:00:00+08:00", "party_size": 2}','customer','11111111-1111-4111-8111-111111111111','測試玩家','2026-11-24 16:35:01.55709+08'),
     (4,'44444444-4444-4444-8444-444444444444'::uuid,3,'cancel','{"end_at": "2026-12-28T16:00:00+08:00", "status": "confirmed", "tables": ["A"], "start_at": "2026-12-28T14:00:00+08:00", "party_size": 2}','{"end_at": "2026-12-28T16:00:00+08:00", "status": "cancelled", "tables": ["A"], "start_at": "2026-12-28T14:00:00+08:00", "party_size": 2}','customer','11111111-1111-4111-8111-111111111111','測試玩家','2026-11-24 16:56:59.416463+08'),
     (5,'44444444-4444-4444-8444-444444444444'::uuid,2,'change_tables','{"end_at": "2026-11-28T16:00:00+08:00", "status": "confirmed", "tables": ["A"], "start_at": "2026-11-28T14:00:00+08:00", "party_size": 2}','{"end_at": "2026-11-28T16:00:00+08:00", "status": "confirmed", "tables": ["B"], "start_at": "2026-11-28T14:00:00+08:00", "party_size": 2}','staff','22222222-2222-4222-8222-222222222222','測試店家人員','2026-11-24 17:03:40.783589+08'),
     (6,'44444444-4444-4444-8444-444444444444'::uuid,4,'create','null','{"end_at": "2026-11-27T19:00:00+08:00", "status": "confirmed", "tables": ["A"], "start_at": "2026-11-27T15:00:00+08:00", "party_size": 3}','customer','11111111-1111-4111-8111-111111111111','測試玩家','2026-11-25 16:55:14.019402+08'),
     (7,'44444444-4444-4444-8444-444444444444'::uuid,4,'change_tables','{"end_at": "2026-11-27T19:00:00+08:00", "status": "confirmed", "tables": ["A"], "start_at": "2026-11-27T15:00:00+08:00", "party_size": 3}','{"end_at": "2026-11-27T19:00:00+08:00", "status": "confirmed", "tables": ["E"], "start_at": "2026-11-27T15:00:00+08:00", "party_size": 3}','staff','22222222-2222-4222-8222-222222222222','測試店家人員','2026-11-25 16:56:12.007938+08'),
     (8,'44444444-4444-4444-8444-444444444444'::uuid,4,'seat','{"end_at": "2026-11-27T19:00:00+08:00", "status": "confirmed", "tables": ["E"], "start_at": "2026-11-27T15:00:00+08:00", "party_size": 3}','{"end_at": "2026-11-27T19:00:00+08:00", "status": "seated", "tables": ["E"], "start_at": "2026-11-27T15:00:00+08:00", "party_size": 3}','staff','22222222-2222-4222-8222-222222222222','測試店家人員','2026-11-25 16:56:18.841481+08'),
     (9,'44444444-4444-4444-8444-444444444444'::uuid,4,'complete','{"end_at": "2026-11-27T19:00:00+08:00", "status": "seated", "tables": ["E"], "start_at": "2026-11-27T15:00:00+08:00", "party_size": 3}','{"end_at": "2026-11-27T19:00:00+08:00", "status": "completed", "tables": ["E"], "start_at": "2026-11-27T15:00:00+08:00", "party_size": 3}','staff','22222222-2222-4222-8222-222222222222','測試店家人員','2026-11-25 16:56:38.985186+08')
ON CONFLICT DO NOTHING;

-- ---- shop / menu / shop games / groups / matches (FK order: parents first) ----
INSERT INTO public.booking_shops (id,"name",phone,address,facebook_url,timezone,is_active,created_at,updated_at) VALUES
     ('44444444-4444-4444-8444-444444444444'::uuid,'測試桌遊店',NULL,NULL,NULL,'Asia/Taipei',true,'2026-11-23 15:30:07.596507+08','2026-11-23 15:30:07.596507+08')
ON CONFLICT DO NOTHING;

INSERT INTO public.menu_categories (id,shop_id,"name",sort_order,is_active) OVERRIDING SYSTEM VALUE VALUES
     (1,'44444444-4444-4444-8444-444444444444'::uuid,'飲料',1,true),
     (2,'44444444-4444-4444-8444-444444444444'::uuid,'點心',2,true),
     (3,'44444444-4444-4444-8444-444444444444'::uuid,'輕食',3,true)
ON CONFLICT DO NOTHING;

INSERT INTO public.shop_games (id,shop_id,game_id,created_at) VALUES
     ('f31ba5b1-df00-448e-aa22-7a7d1f59e150'::uuid,'44444444-4444-4444-8444-444444444444'::uuid,2,'2026-11-25 15:10:30.087073+08'),
     ('4f9b218a-c977-4716-9c1f-3bff407b83f6'::uuid,'44444444-4444-4444-8444-444444444444'::uuid,14,'2026-11-25 15:10:46.384493+08'),
     ('fa3f3968-4920-4f1b-9356-e6e11e79e2ea'::uuid,'44444444-4444-4444-8444-444444444444'::uuid,11,'2026-11-25 15:12:32.160719+08')
ON CONFLICT DO NOTHING;

INSERT INTO public."groups" (id,shop_id,organizer_id,title,description,start_at,end_at,capacity,fee,status,created_at,confirmed_at) VALUES
     ('2af4b785-cafd-4d89-add4-f0af33e65bf6'::uuid,'44444444-4444-4444-8444-444444444444'::uuid,'11111111-1111-4111-8111-111111111111'::uuid,'線上檢查測試團',NULL,'2026-11-28 14:00:00+08','2026-11-28 17:00:00+08',4,400,'open','2026-11-24 17:07:54.623374+08','2026-11-24 17:10:15.216062+08'),
     ('2f70333f-a419-4d1f-b5e4-4eae276433a4'::uuid,'44444444-4444-4444-8444-444444444444'::uuid,'22222222-2222-4222-8222-222222222222'::uuid,'新手團','新手團','2026-11-28 10:00:00+08','2026-11-28 19:00:00+08',5,250,'open','2026-11-25 14:41:58.591658+08',NULL),
     ('88ddc5df-8a9e-4715-843a-d0e534b80e0c'::uuid,'44444444-4444-4444-8444-444444444444'::uuid,'11111111-1111-4111-8111-111111111111'::uuid,'新手團',NULL,'2026-11-27 15:00:00+08','2026-11-27 19:00:00+08',3,250,'open','2026-11-25 16:52:53.604595+08','2026-11-25 16:54:35.907388+08')
ON CONFLICT DO NOTHING;

INSERT INTO public.group_games (group_id,game_id,"position") VALUES
     ('2af4b785-cafd-4d89-add4-f0af33e65bf6'::uuid,12,1),
     ('2f70333f-a419-4d1f-b5e4-4eae276433a4'::uuid,1,1),
     ('2f70333f-a419-4d1f-b5e4-4eae276433a4'::uuid,2,2),
     ('2f70333f-a419-4d1f-b5e4-4eae276433a4'::uuid,3,3),
     ('88ddc5df-8a9e-4715-843a-d0e534b80e0c'::uuid,1,1)
ON CONFLICT DO NOTHING;

INSERT INTO public.group_members (id,group_id,user_id,status,joined_at) VALUES
     ('a7b885e8-9077-42db-b14c-95776c1492e1'::uuid,'2af4b785-cafd-4d89-add4-f0af33e65bf6'::uuid,'11111111-1111-4111-8111-111111111111'::uuid,'member','2026-11-24 17:07:54.622496+08'),
     ('c7207f6d-68f4-4658-b8ab-ee8cee2e86bc'::uuid,'2af4b785-cafd-4d89-add4-f0af33e65bf6'::uuid,'33333333-3333-4333-8333-333333333333'::uuid,'member','2026-11-24 17:09:37.247041+08'),
     ('07bcb9d4-cd91-43c5-88e7-fe4414dff6ca'::uuid,'2f70333f-a419-4d1f-b5e4-4eae276433a4'::uuid,'22222222-2222-4222-8222-222222222222'::uuid,'member','2026-11-25 14:41:58.590059+08'),
     ('8f2779c6-bfe6-4787-b9a1-556d6325fcba'::uuid,'2f70333f-a419-4d1f-b5e4-4eae276433a4'::uuid,'11111111-1111-4111-8111-111111111111'::uuid,'member','2026-11-25 14:43:00.854145+08'),
     ('259f6afa-9a32-4da8-afa7-c3f9f484a864'::uuid,'88ddc5df-8a9e-4715-843a-d0e534b80e0c'::uuid,'11111111-1111-4111-8111-111111111111'::uuid,'member','2026-11-25 16:52:53.603747+08'),
     ('7a5aeaac-8e28-49e7-b4d2-af31d556b0a3'::uuid,'88ddc5df-8a9e-4715-843a-d0e534b80e0c'::uuid,'22222222-2222-4222-8222-222222222222'::uuid,'member','2026-11-25 16:53:24.122245+08'),
     ('213551f8-591e-48e9-841f-18d630c359d3'::uuid,'88ddc5df-8a9e-4715-843a-d0e534b80e0c'::uuid,'33333333-3333-4333-8333-333333333333'::uuid,'member','2026-11-25 16:53:56.494536+08')
ON CONFLICT DO NOTHING;

INSERT INTO public.groups_notifications (id,user_id,group_id,"type",read_at,created_at) VALUES
     ('69f21af5-6754-42ab-a267-6f9d522e224b'::uuid,'33333333-3333-4333-8333-333333333333'::uuid,'2af4b785-cafd-4d89-add4-f0af33e65bf6'::uuid,'group_confirmed','2026-11-24 17:11:06.954666+08','2026-11-24 17:10:15.216062+08'),
     ('7cbfa973-caaa-42ee-b8c4-75fe412fabc3'::uuid,'33333333-3333-4333-8333-333333333333'::uuid,'88ddc5df-8a9e-4715-843a-d0e534b80e0c'::uuid,'waitlist_promoted',NULL,'2026-11-25 16:54:29.575147+08'),
     ('4cb3d950-f3d8-42d0-93ef-eb8117c95a9b'::uuid,'33333333-3333-4333-8333-333333333333'::uuid,'88ddc5df-8a9e-4715-843a-d0e534b80e0c'::uuid,'group_confirmed',NULL,'2026-11-25 16:54:35.907388+08'),
     ('d4bd9a8d-5ea0-45cc-ab81-70129ea91ce7'::uuid,'22222222-2222-4222-8222-222222222222'::uuid,'88ddc5df-8a9e-4715-843a-d0e534b80e0c'::uuid,'group_confirmed','2026-11-25 20:27:09.600338+08','2026-11-25 16:54:35.907388+08')
ON CONFLICT DO NOTHING;

INSERT INTO public.matches (id,game_id,played_on,location_type,shop_id,group_id,created_by,status,"result",progress,created_at,updated_at) VALUES
     ('a5d7ae0e-e317-4ca1-b713-10a8bbdaa262'::uuid,1,'2026-11-24','home',NULL,NULL,'11111111-1111-4111-8111-111111111111'::uuid,'finished','{"type": "faction", "winning_faction": "blood_blade"}',NULL,'2026-11-24 21:40:37.382986+08','2026-11-24 21:43:27.571736+08'),
     ('9b39d2b9-cbd5-445b-9e1b-24dbf504e0c8'::uuid,1,'2026-11-27','shop','44444444-4444-4444-8444-444444444444'::uuid,'88ddc5df-8a9e-4715-843a-d0e534b80e0c'::uuid,'11111111-1111-4111-8111-111111111111'::uuid,'finished','{"type": "faction", "winning_faction": "blood_blade"}',NULL,'2026-11-25 17:59:31.998541+08','2026-11-25 18:01:26.058562+08'),
     ('ae4ad14b-b169-4bff-82e3-709b9cbcda20'::uuid,1,'2026-11-25','home',NULL,NULL,'11111111-1111-4111-8111-111111111111'::uuid,'in_progress',NULL,NULL,'2026-11-25 19:51:04.234198+08','2026-11-25 19:51:04.234198+08')
ON CONFLICT DO NOTHING;

INSERT INTO public.match_participants (id,match_id,seat_number,user_id,display_name,faction,score,placement,is_winner,is_confirmed,confirmed_at) VALUES
     ('fade709f-2b57-4433-9edd-344dec47b157'::uuid,'a5d7ae0e-e317-4ca1-b713-10a8bbdaa262'::uuid,2,NULL,'甲','rose',NULL,NULL,false,false,NULL),
     ('7d84d68d-6fe9-4d98-9a69-07e922945509'::uuid,'a5d7ae0e-e317-4ca1-b713-10a8bbdaa262'::uuid,3,NULL,'乙','rose',NULL,NULL,false,false,NULL),
     ('e4c92d17-cc4e-40e1-b535-d98a21cc7077'::uuid,'a5d7ae0e-e317-4ca1-b713-10a8bbdaa262'::uuid,4,NULL,'丙','blood_blade',NULL,NULL,true,false,NULL),
     ('76f4adfe-1518-4a48-8643-ece134d067ee'::uuid,'a5d7ae0e-e317-4ca1-b713-10a8bbdaa262'::uuid,5,NULL,'丁','blood_blade',NULL,NULL,true,false,NULL),
     ('e1b4bc0c-150e-40d7-a1d7-57bedf74ece6'::uuid,'a5d7ae0e-e317-4ca1-b713-10a8bbdaa262'::uuid,1,'11111111-1111-4111-8111-111111111111'::uuid,'測試玩家','rose',NULL,NULL,false,true,'2026-11-24 21:43:27.589798+08'),
     ('26ff1bf7-87a7-4d75-a0ad-83242f62f859'::uuid,'9b39d2b9-cbd5-445b-9e1b-24dbf504e0c8'::uuid,3,'33333333-3333-4333-8333-333333333333'::uuid,'測試管理員','rose',NULL,NULL,false,false,NULL),
     ('b915f998-5b14-479a-9ea7-690033ad18bd'::uuid,'9b39d2b9-cbd5-445b-9e1b-24dbf504e0c8'::uuid,4,NULL,'Amy','blood_blade',NULL,NULL,true,false,NULL),
     ('107d41a3-4db0-48f4-9a7e-9275609a0b9d'::uuid,'9b39d2b9-cbd5-445b-9e1b-24dbf504e0c8'::uuid,5,NULL,'Ben','rose',NULL,NULL,false,false,NULL),
     ('aaf0d497-c6a0-4016-8ec4-1501b972d8af'::uuid,'9b39d2b9-cbd5-445b-9e1b-24dbf504e0c8'::uuid,1,'11111111-1111-4111-8111-111111111111'::uuid,'測試玩家','blood_blade',NULL,NULL,true,true,'2026-11-25 18:01:26.090155+08'),
     ('438ec109-6fe3-44ef-acc5-ca59d2829c27'::uuid,'9b39d2b9-cbd5-445b-9e1b-24dbf504e0c8'::uuid,2,'22222222-2222-4222-8222-222222222222'::uuid,'測試店家人員','rose',NULL,NULL,false,true,'2026-11-25 18:02:34.840978+08'),
     ('651eadc4-cce3-4736-8aac-fd8c2caf9d28'::uuid,'ae4ad14b-b169-4bff-82e3-709b9cbcda20'::uuid,1,'11111111-1111-4111-8111-111111111111'::uuid,'測試玩家',NULL,NULL,NULL,NULL,false,NULL)
ON CONFLICT DO NOTHING;

INSERT INTO public.match_turns (id,match_id,turn_number,seat_number,game_data,recorded_by,created_at,updated_at) VALUES
     ('e7f34707-7ae5-455e-9bf8-1992e846e43d'::uuid,'a5d7ae0e-e317-4ca1-b713-10a8bbdaa262'::uuid,1,1,'{"faithful_count": 4, "has_white_rose": true, "dark_blade_count": 1, "giant_blade_count": 0, "double_blade_count": 0, "played_seat_numbers": [1, 2, 3, 4, 5]}','11111111-1111-4111-8111-111111111111'::uuid,'2026-11-24 21:42:44.111997+08','2026-11-24 21:42:44.111997+08'),
     ('b0d75c37-e85c-4b27-ad27-1255c1d682f4'::uuid,'9b39d2b9-cbd5-445b-9e1b-24dbf504e0c8'::uuid,1,NULL,'{"faithful_count": 2, "has_white_rose": false, "dark_blade_count": 0, "giant_blade_count": 0, "double_blade_count": 1, "played_seat_numbers": [1, 2, 3]}','11111111-1111-4111-8111-111111111111'::uuid,'2026-11-25 18:00:28.493971+08','2026-11-25 18:00:28.493971+08'),
     ('46d388aa-5994-4ff3-8eab-2fb8cef3d1c2'::uuid,'9b39d2b9-cbd5-445b-9e1b-24dbf504e0c8'::uuid,2,4,'{"faithful_count": 0, "has_white_rose": true, "dark_blade_count": 1, "giant_blade_count": 0, "double_blade_count": 0, "played_seat_numbers": [4, 5]}','11111111-1111-4111-8111-111111111111'::uuid,'2026-11-25 18:00:58.486662+08','2026-11-25 18:00:58.486662+08')
ON CONFLICT DO NOTHING;

SELECT setval(pg_get_serial_sequence('public.menu_categories','id'), GREATEST((SELECT max(id) FROM public.menu_categories), 1));

-- Explicit ids were inserted, so move the sequences past them (new bookings made by tests must not collide).
SELECT setval(pg_get_serial_sequence('public.reservations','id'), GREATEST((SELECT max(id) FROM public.reservations), 1));
SELECT setval(pg_get_serial_sequence('public.reservation_logs','id'), GREATEST((SELECT max(id) FROM public.reservation_logs), 1));

INSERT INTO public.auth_users (id,display_name,"role",shop_id,created_at,phone) VALUES
	 ('11111111-1111-4111-8111-111111111112'::uuid,'測試玩家bbb','player',NULL,'2026-12-01 23:18:52.89087+08','0900000002'),
	 ('11111111-1111-4111-8111-111111111113'::uuid,'測試玩家ccc','player',NULL,'2026-12-01 23:18:52.89087+08','0900000003'),
	 ('11111111-1111-4111-8111-111111111114'::uuid,'測試玩家ddd','player',NULL,'2026-12-01 23:18:52.89087+08','0900000004');

COMMIT;
