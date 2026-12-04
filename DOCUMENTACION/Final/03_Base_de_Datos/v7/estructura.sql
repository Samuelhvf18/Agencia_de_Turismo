-- Reconstrucción documental. Usar una base vacía. Sin datos ni disparadores de auditoría.
BEGIN;
CREATE TABLE password_reset_tokens (
  email varchar(255) NOT NULL PRIMARY KEY,
  token varchar(255) NOT NULL,
  created_at timestamp(0)
);
CREATE TABLE cache (
  key varchar(255) NOT NULL PRIMARY KEY,
  value text NOT NULL,
  expiration integer NOT NULL
);
CREATE TABLE cache_locks (
  key varchar(255) NOT NULL PRIMARY KEY,
  owner varchar(255) NOT NULL,
  expiration integer NOT NULL
);
CREATE TABLE jobs (
  id bigserial PRIMARY KEY,
  queue varchar(255) NOT NULL,
  payload text NOT NULL,
  attempts smallint NOT NULL,
  reserved_at integer,
  available_at integer NOT NULL,
  created_at integer NOT NULL
);
CREATE TABLE job_batches (
  id varchar(255) NOT NULL PRIMARY KEY,
  name varchar(255) NOT NULL,
  total_jobs integer NOT NULL,
  pending_jobs integer NOT NULL,
  failed_jobs integer NOT NULL,
  failed_job_ids text NOT NULL,
  options text,
  cancelled_at integer,
  created_at integer NOT NULL,
  finished_at integer
);
CREATE TABLE failed_jobs (
  id bigserial PRIMARY KEY,
  uuid varchar(255) NOT NULL UNIQUE,
  connection text NOT NULL,
  queue text NOT NULL,
  payload text NOT NULL,
  exception text NOT NULL,
  failed_at timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE personal_access_tokens (
  id bigserial PRIMARY KEY,
  tokenable_type varchar(255) NOT NULL,
  tokenable_id bigint NOT NULL,
  name text NOT NULL,
  token varchar(64) NOT NULL UNIQUE,
  abilities text,
  last_used_at timestamp(0),
  expires_at timestamp(0),
  created_at timestamp(0),
  updated_at timestamp(0)
);
CREATE TABLE roles (
  id bigserial PRIMARY KEY,
  nom varchar(50) NOT NULL UNIQUE,
  des varchar(255)
);
CREATE TABLE paises (
  id bigserial PRIMARY KEY,
  nom varchar(100) NOT NULL,
  cod_iso char(2) NOT NULL UNIQUE
);
CREATE TABLE idiomas (
  id bigserial PRIMARY KEY,
  nom varchar(50) NOT NULL,
  cod_iso char(2) NOT NULL UNIQUE
);
CREATE TABLE departamentos_bolivia (
  id bigserial PRIMARY KEY,
  cod char(2) NOT NULL UNIQUE,
  nom varchar(50) NOT NULL
);
CREATE TABLE users (
  id bigserial PRIMARY KEY,
  rol_id bigint NOT NULL,
  pai_id bigint,
  nom varchar(150) NOT NULL,
  cor varchar(150) NOT NULL UNIQUE,
  cor_vrf_en timestamp(0),
  clv varchar(255) NOT NULL,
  tel varchar(20),
  tip_doc varchar(20),
  num_doc varchar(15),
  ci_cmp varchar(5) NOT NULL DEFAULT '',
  ci_dep_id bigint,
  fot_prf varchar(255),
  act boolean NOT NULL DEFAULT true,
  remember_token varchar(100),
  created_at timestamp(0),
  updated_at timestamp(0),
  eli_en timestamp(0),
  two_factor_secret text,
  two_factor_recovery_codes text,
  two_factor_confirmed_at timestamp(0),
  google_id varchar(255) UNIQUE
);
CREATE TABLE perfiles_guia (
  id bigserial PRIMARY KEY,
  usr_id bigint NOT NULL UNIQUE,
  rta_amg varchar(150) UNIQUE,
  ani_exp smallint NOT NULL DEFAULT 0,
  lim_hrs_sem smallint NOT NULL DEFAULT 40,
  bio text,
  act boolean NOT NULL DEFAULT true
);
CREATE TABLE idiomas_guia (
  id bigserial PRIMARY KEY,
  prf_gui_id bigint NOT NULL,
  idi_id bigint NOT NULL
);
CREATE TABLE perfiles_chofer (
  id bigserial PRIMARY KEY,
  usr_id bigint NOT NULL UNIQUE,
  num_lic varchar(30) NOT NULL,
  tip_lic varchar(20) NOT NULL,
  fec_ven_lic date NOT NULL,
  act boolean NOT NULL DEFAULT true
);
CREATE TABLE categorias_tour (
  id bigserial PRIMARY KEY,
  nom varchar(80) NOT NULL,
  rta_amg varchar(100) NOT NULL UNIQUE,
  des text,
  ico varchar(255)
);
CREATE TABLE tours (
  id bigserial PRIMARY KEY,
  cat_id bigint NOT NULL,
  cod varchar(20) NOT NULL UNIQUE,
  rta_amg varchar(180) NOT NULL UNIQUE,
  nom varchar(150) NOT NULL,
  des text,
  niv_dif varchar(15) NOT NULL,
  alt_min_m smallint,
  alt_max_m smallint,
  dur_hrs numeric(5,2) NOT NULL,
  req_fis text,
  pre_bas numeric(10,2) NOT NULL,
  cap_max smallint NOT NULL,
  trz_geo jsonb,
  act boolean NOT NULL DEFAULT true,
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  mod_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  eli_en timestamp(0),
  alto_riesgo boolean NOT NULL DEFAULT false,
  edad_minima smallint NOT NULL DEFAULT 0,
  admite_menores boolean NOT NULL DEFAULT true
);
CREATE TABLE fotos_tour (
  id bigserial PRIMARY KEY,
  tur_id bigint NOT NULL,
  rta_arc varchar(255) NOT NULL,
  ord_vis smallint NOT NULL DEFAULT 0,
  txt_atv varchar(150)
);
CREATE TABLE puntos_ruta (
  id bigserial PRIMARY KEY,
  tur_id bigint NOT NULL,
  ord_sec smallint NOT NULL,
  nom varchar(120),
  lat numeric(10,7) NOT NULL,
  lon numeric(10,7) NOT NULL,
  alt_m smallint,
  tip_pun varchar(15) NOT NULL DEFAULT 'checkpoint'
);
CREATE TABLE vehiculos (
  id bigserial PRIMARY KEY,
  pla varchar(15) NOT NULL UNIQUE,
  mar varchar(50),
  mdl varchar(50),
  tip varchar(15) NOT NULL,
  cap_asi smallint NOT NULL,
  tip_cmb varchar(20),
  est varchar(15) NOT NULL DEFAULT 'activo'
);
CREATE TABLE tipos_equipo (
  id bigserial PRIMARY KEY,
  nom varchar(80) NOT NULL,
  des text,
  pre_alq_bas numeric(8,2) NOT NULL DEFAULT 0,
  cos_ord numeric(10,2),
  cos_mnt_anu numeric(10,2),
  eqp_cri boolean NOT NULL DEFAULT false
);
CREATE TABLE items_equipo (
  id bigserial PRIMARY KEY,
  tip_eqp_id bigint NOT NULL,
  tal varchar(20) NOT NULL,
  cnt_tot integer NOT NULL DEFAULT 0,
  cnt_dis integer NOT NULL DEFAULT 0,
  con varchar(20) NOT NULL DEFAULT 'bueno'
);
CREATE TABLE equipo_por_tour (
  id bigserial PRIMARY KEY,
  tur_id bigint NOT NULL,
  tip_eqp_id bigint NOT NULL,
  pre_alq_esp numeric(8,2),
  act boolean NOT NULL DEFAULT true
);
CREATE TABLE salidas_tour (
  id bigserial PRIMARY KEY,
  tur_id bigint NOT NULL,
  fec_sal date NOT NULL,
  hra_sal time(0) NOT NULL,
  prf_gui_id bigint,
  prf_cho_id bigint,
  veh_id bigint,
  cap_max smallint NOT NULL,
  est varchar(15) NOT NULL DEFAULT 'programada',
  hra_ini_rea timestamp(0),
  hra_fin_rea timestamp(0),
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  mod_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE bitacora_viajes_vehiculo (
  id bigserial PRIMARY KEY,
  veh_id bigint NOT NULL,
  sal_tur_id bigint NOT NULL,
  dst_km numeric(6,2),
  cos_cmb numeric(8,2),
  reg_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE reservas (
  id bigserial PRIMARY KEY,
  cod varchar(20) NOT NULL UNIQUE,
  sal_tur_id bigint NOT NULL,
  usr_id bigint,
  nom_ctc varchar(150) NOT NULL,
  cor_ctc varchar(150) NOT NULL,
  tel_ctc varchar(20) NOT NULL,
  cnt_ptc smallint NOT NULL,
  est varchar(15) NOT NULL DEFAULT 'pendiente',
  pre_tot numeric(10,2) NOT NULL,
  est_pag varchar(15) NOT NULL DEFAULT 'pendiente',
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  mod_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  idioma varchar(2) NOT NULL DEFAULT 'es'
);
CREATE TABLE participantes_reserva (
  id bigserial PRIMARY KEY,
  rsv_id bigint NOT NULL,
  nom_cpl varchar(150) NOT NULL,
  tip_doc varchar(20),
  num_doc varchar(15),
  ci_cmp varchar(5) NOT NULL DEFAULT '',
  ci_dep_id bigint,
  eda smallint,
  pai_id bigint,
  es_ctc_pri boolean NOT NULL DEFAULT false,
  fecha_nacimiento date,
  acompanante_id bigint,
  autorizacion_menor json
);
CREATE TABLE alquileres_equipo_reserva (
  id bigserial PRIMARY KEY,
  ptc_rsv_id bigint NOT NULL,
  itm_eqp_id bigint NOT NULL,
  pre numeric(8,2) NOT NULL
);
CREATE TABLE boletos (
  id bigserial PRIMARY KEY,
  cod varchar(64) NOT NULL UNIQUE,
  ptc_rsv_id bigint NOT NULL UNIQUE,
  est varchar(15) NOT NULL DEFAULT 'emitido',
  emt_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  vld_en timestamp(0),
  vld_por bigint
);
CREATE TABLE fichas_medicas (
  id bigserial PRIMARY KEY,
  ptc_rsv_id bigint NOT NULL UNIQUE,
  con_med text,
  nom_ctc_eme varchar(150),
  tel_ctc_eme varchar(20),
  rta_fir varchar(255) NOT NULL,
  fir_en timestamp(0) NOT NULL,
  dir_ip varchar(45)
);
CREATE TABLE comprobantes_pago (
  id bigserial PRIMARY KEY,
  cod varchar(20) NOT NULL UNIQUE,
  rsv_id bigint NOT NULL UNIQUE,
  fec_emi date NOT NULL DEFAULT CURRENT_DATE,
  sub numeric(10,2) NOT NULL,
  imp numeric(10,2) NOT NULL DEFAULT 0,
  mto_tot numeric(10,2) NOT NULL,
  est varchar(15) NOT NULL DEFAULT 'pendiente'
);
CREATE TABLE pagos (
  id bigserial PRIMARY KEY,
  cmp_pag_id bigint NOT NULL,
  mtd varchar(15) NOT NULL,
  mto numeric(10,2) NOT NULL,
  ref_trx varchar(100),
  pag_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  est varchar(15) NOT NULL DEFAULT 'pendiente'
);
CREATE TABLE resenas (
  id bigserial PRIMARY KEY,
  tur_id bigint NOT NULL,
  rsv_id bigint UNIQUE,
  cal smallint NOT NULL,
  com text,
  mdt jsonb,
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE conversaciones_chatbot (
  id bigserial PRIMARY KEY,
  usr_id bigint,
  id_ses varchar(100) NOT NULL,
  can varchar(20) NOT NULL DEFAULT 'web',
  der_hum boolean NOT NULL DEFAULT false,
  ini_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  fin_en timestamp(0)
);
CREATE TABLE mensajes_chatbot (
  id bigserial PRIMARY KEY,
  cnv_id bigint NOT NULL,
  rem varchar(10) NOT NULL,
  txt_msj text NOT NULL,
  int_det varchar(50),
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  tours_ids json
);
CREATE TABLE bitacora_auditoria (
  id bigserial PRIMARY KEY,
  usr_id bigint,
  nom_tbl varchar(100) NOT NULL,
  id_reg bigint NOT NULL,
  acc varchar(10) NOT NULL,
  val_ant jsonb,
  val_nvo jsonb,
  dir_ip varchar(45),
  age_usr text,
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE registros_notificacion (
  id bigserial PRIMARY KEY,
  rsv_id bigint,
  usr_id bigint,
  can varchar(15) NOT NULL,
  tip varchar(50) NOT NULL,
  est varchar(15) NOT NULL DEFAULT 'pendiente',
  cnd jsonb,
  env_en timestamp(0),
  clave_evento varchar(150) UNIQUE,
  intentos smallint NOT NULL DEFAULT 0,
  disponible_en timestamp(0),
  bloqueado_hasta timestamp(0),
  token_entrega varchar(64)
);
CREATE TABLE proyecciones_demanda (
  id bigserial PRIMARY KEY,
  tur_id bigint NOT NULL,
  mes_per smallint NOT NULL,
  ani_per smallint NOT NULL,
  rsv_pry integer NOT NULL,
  ver_mdl varchar(30),
  gen_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE sessions (
  id varchar(255) NOT NULL PRIMARY KEY,
  user_id bigint,
  ip_address varchar(45),
  user_agent text,
  payload text NOT NULL,
  last_activity integer NOT NULL
);
CREATE TABLE cola_parametros_tour (
  id bigserial PRIMARY KEY,
  tur_id bigint NOT NULL,
  lmb numeric(8,4) NOT NULL,
  mu numeric(8,4) NOT NULL,
  c_srv smallint NOT NULL DEFAULT 1,
  k_cap smallint NOT NULL,
  cos_esp numeric(8,2),
  cos_srv numeric(8,2),
  fec_cal date NOT NULL DEFAULT CURRENT_TIMESTAMP,
  obs text,
  act boolean NOT NULL DEFAULT true,
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  mod_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE cola_eventos_llegada (
  id bigserial PRIMARY KEY,
  tur_id bigint NOT NULL,
  sal_tur_id bigint,
  rsv_id bigint,
  fec_evt timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  cnt_sol smallint NOT NULL DEFAULT 1,
  est varchar(15) NOT NULL DEFAULT 'admitido',
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE cola_metricas_diarias (
  id bigserial PRIMARY KEY,
  tur_id bigint NOT NULL,
  fec date NOT NULL,
  lmb_obs numeric(8,4),
  mu_obs numeric(8,4),
  rho numeric(6,4),
  p0 numeric(6,4),
  lq numeric(8,4),
  l_sis numeric(8,4),
  wq_hrs numeric(8,4),
  w_hrs numeric(8,4),
  pq numeric(6,4),
  p_rec numeric(6,4),
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  contexto jsonb
);
CREATE TABLE markov_estados_cliente (
  id bigserial PRIMARY KEY,
  cod varchar(20) NOT NULL UNIQUE,
  nom varchar(60) NOT NULL,
  des text,
  es_abs boolean NOT NULL DEFAULT false,
  ord_vis smallint NOT NULL DEFAULT 0,
  col_hex varchar(7),
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE markov_transiciones (
  id bigserial PRIMARY KEY,
  est_ori_id bigint NOT NULL,
  est_des_id bigint NOT NULL,
  prb numeric(6,4) NOT NULL,
  per varchar(15) NOT NULL DEFAULT 'mensual',
  fec_cal date NOT NULL DEFAULT CURRENT_TIMESTAMP,
  act boolean NOT NULL DEFAULT true,
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE markov_cliente_estado (
  id bigserial PRIMARY KEY,
  usr_id bigint NOT NULL,
  est_id bigint NOT NULL,
  est_ant_id bigint,
  fec_cmb date NOT NULL DEFAULT CURRENT_TIMESTAMP,
  obs text,
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE markov_cohorts (
  id bigserial PRIMARY KEY,
  nom varchar(80) NOT NULL,
  per_cap date NOT NULL,
  tot_cli integer NOT NULL DEFAULT 0,
  obs text,
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  mod_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE markov_cohort_distribucion (
  id bigserial PRIMARY KEY,
  coh_id bigint NOT NULL,
  per_rel smallint NOT NULL,
  est_id bigint NOT NULL,
  cnt integer NOT NULL DEFAULT 0,
  cre_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE propuestas_asignacion (
  id bigserial PRIMARY KEY,
  lote uuid NOT NULL,
  tip varchar(10) NOT NULL,
  sal_tur_id bigint NOT NULL,
  rec_act_id bigint,
  rec_pro_id bigint,
  cos numeric(12,2),
  det jsonb,
  est varchar(12) NOT NULL DEFAULT 'pendiente',
  rev_por bigint,
  rev_en timestamp(0),
  gen_en timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE codigos_correo (
  id bigserial PRIMARY KEY,
  correo varchar(150) NOT NULL,
  proposito varchar(20) NOT NULL,
  hash varchar(255) NOT NULL,
  vence_en timestamp(0) NOT NULL,
  intentos smallint NOT NULL DEFAULT 0,
  creado_en timestamp(0) NOT NULL
);
CREATE TABLE suscripciones_novedades (
  id bigserial PRIMARY KEY,
  correo varchar(150) NOT NULL UNIQUE,
  consentimiento_en timestamp(0) NOT NULL,
  version_politica varchar(30) NOT NULL,
  confirmada_en timestamp(0),
  baja_en timestamp(0),
  created_at timestamp(0),
  updated_at timestamp(0)
);
CREATE TABLE passkeys (
  id bigserial PRIMARY KEY,
  user_id bigint NOT NULL,
  name varchar(255) NOT NULL,
  credential_id varchar(255) NOT NULL UNIQUE,
  credential json NOT NULL,
  last_used_at timestamp(0),
  created_at timestamp(0),
  updated_at timestamp(0)
);
CREATE TABLE migrations (
  id serial PRIMARY KEY,
  migration varchar(255) NOT NULL,
  batch integer NOT NULL
);
CREATE INDEX jobs_queue_index ON jobs (queue);
CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON personal_access_tokens (tokenable_type, tokenable_id);
CREATE INDEX personal_access_tokens_expires_at_index ON personal_access_tokens (expires_at);
ALTER TABLE users ADD FOREIGN KEY (rol_id) REFERENCES roles(id) ON DELETE RESTRICT;
ALTER TABLE users ADD FOREIGN KEY (pai_id) REFERENCES paises(id) ON DELETE SET NULL;
ALTER TABLE users ADD FOREIGN KEY (ci_dep_id) REFERENCES departamentos_bolivia(id) ON DELETE NO ACTION;
ALTER TABLE users ADD CONSTRAINT users_num_doc_ci_cmp_unique UNIQUE (num_doc, ci_cmp);
ALTER TABLE perfiles_guia ADD FOREIGN KEY (usr_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE idiomas_guia ADD FOREIGN KEY (prf_gui_id) REFERENCES perfiles_guia(id) ON DELETE CASCADE;
ALTER TABLE idiomas_guia ADD FOREIGN KEY (idi_id) REFERENCES idiomas(id) ON DELETE RESTRICT;
ALTER TABLE idiomas_guia ADD CONSTRAINT idiomas_guia_prf_gui_id_idi_id_unique UNIQUE (prf_gui_id, idi_id);
ALTER TABLE perfiles_chofer ADD FOREIGN KEY (usr_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE tours ADD FOREIGN KEY (cat_id) REFERENCES categorias_tour(id) ON DELETE RESTRICT;
ALTER TABLE fotos_tour ADD FOREIGN KEY (tur_id) REFERENCES tours(id) ON DELETE CASCADE;
ALTER TABLE puntos_ruta ADD FOREIGN KEY (tur_id) REFERENCES tours(id) ON DELETE CASCADE;
ALTER TABLE puntos_ruta ADD CONSTRAINT puntos_ruta_tur_id_ord_sec_unique UNIQUE (tur_id, ord_sec);
ALTER TABLE items_equipo ADD FOREIGN KEY (tip_eqp_id) REFERENCES tipos_equipo(id) ON DELETE CASCADE;
ALTER TABLE items_equipo ADD CONSTRAINT items_equipo_tip_eqp_id_tal_unique UNIQUE (tip_eqp_id, tal);
ALTER TABLE equipo_por_tour ADD FOREIGN KEY (tur_id) REFERENCES tours(id) ON DELETE CASCADE;
ALTER TABLE equipo_por_tour ADD FOREIGN KEY (tip_eqp_id) REFERENCES tipos_equipo(id) ON DELETE RESTRICT;
ALTER TABLE equipo_por_tour ADD CONSTRAINT equipo_por_tour_tur_id_tip_eqp_id_unique UNIQUE (tur_id, tip_eqp_id);
ALTER TABLE salidas_tour ADD FOREIGN KEY (tur_id) REFERENCES tours(id) ON DELETE RESTRICT;
ALTER TABLE salidas_tour ADD FOREIGN KEY (prf_gui_id) REFERENCES perfiles_guia(id) ON DELETE SET NULL;
ALTER TABLE salidas_tour ADD FOREIGN KEY (prf_cho_id) REFERENCES perfiles_chofer(id) ON DELETE SET NULL;
ALTER TABLE salidas_tour ADD FOREIGN KEY (veh_id) REFERENCES vehiculos(id) ON DELETE SET NULL;
ALTER TABLE bitacora_viajes_vehiculo ADD FOREIGN KEY (veh_id) REFERENCES vehiculos(id) ON DELETE CASCADE;
ALTER TABLE bitacora_viajes_vehiculo ADD FOREIGN KEY (sal_tur_id) REFERENCES salidas_tour(id) ON DELETE CASCADE;
ALTER TABLE reservas ADD FOREIGN KEY (sal_tur_id) REFERENCES salidas_tour(id) ON DELETE RESTRICT;
ALTER TABLE reservas ADD FOREIGN KEY (usr_id) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE participantes_reserva ADD FOREIGN KEY (rsv_id) REFERENCES reservas(id) ON DELETE CASCADE;
ALTER TABLE participantes_reserva ADD FOREIGN KEY (ci_dep_id) REFERENCES departamentos_bolivia(id) ON DELETE NO ACTION;
ALTER TABLE participantes_reserva ADD FOREIGN KEY (pai_id) REFERENCES paises(id) ON DELETE SET NULL;
ALTER TABLE alquileres_equipo_reserva ADD FOREIGN KEY (ptc_rsv_id) REFERENCES participantes_reserva(id) ON DELETE CASCADE;
ALTER TABLE alquileres_equipo_reserva ADD FOREIGN KEY (itm_eqp_id) REFERENCES items_equipo(id) ON DELETE RESTRICT;
ALTER TABLE boletos ADD FOREIGN KEY (ptc_rsv_id) REFERENCES participantes_reserva(id) ON DELETE CASCADE;
ALTER TABLE boletos ADD FOREIGN KEY (vld_por) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE fichas_medicas ADD FOREIGN KEY (ptc_rsv_id) REFERENCES participantes_reserva(id) ON DELETE CASCADE;
ALTER TABLE comprobantes_pago ADD FOREIGN KEY (rsv_id) REFERENCES reservas(id) ON DELETE RESTRICT;
ALTER TABLE pagos ADD FOREIGN KEY (cmp_pag_id) REFERENCES comprobantes_pago(id) ON DELETE RESTRICT;
ALTER TABLE resenas ADD FOREIGN KEY (tur_id) REFERENCES tours(id) ON DELETE CASCADE;
ALTER TABLE resenas ADD FOREIGN KEY (rsv_id) REFERENCES reservas(id) ON DELETE SET NULL;
ALTER TABLE conversaciones_chatbot ADD FOREIGN KEY (usr_id) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE mensajes_chatbot ADD FOREIGN KEY (cnv_id) REFERENCES conversaciones_chatbot(id) ON DELETE CASCADE;
ALTER TABLE bitacora_auditoria ADD FOREIGN KEY (usr_id) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE registros_notificacion ADD FOREIGN KEY (rsv_id) REFERENCES reservas(id) ON DELETE SET NULL;
ALTER TABLE registros_notificacion ADD FOREIGN KEY (usr_id) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE proyecciones_demanda ADD FOREIGN KEY (tur_id) REFERENCES tours(id) ON DELETE CASCADE;
ALTER TABLE proyecciones_demanda ADD CONSTRAINT proyecciones_demanda_tur_id_mes_per_ani_per_unique UNIQUE (tur_id, mes_per, ani_per);
CREATE INDEX sessions_user_id_index ON sessions (user_id);
CREATE INDEX sessions_last_activity_index ON sessions (last_activity);
ALTER TABLE cola_parametros_tour ADD FOREIGN KEY (tur_id) REFERENCES tours(id) ON DELETE CASCADE;
CREATE INDEX cola_parametros_tour_tur_id_act_index ON cola_parametros_tour (tur_id, act);
ALTER TABLE cola_eventos_llegada ADD FOREIGN KEY (tur_id) REFERENCES tours(id) ON DELETE CASCADE;
ALTER TABLE cola_eventos_llegada ADD FOREIGN KEY (sal_tur_id) REFERENCES salidas_tour(id) ON DELETE SET NULL;
ALTER TABLE cola_eventos_llegada ADD FOREIGN KEY (rsv_id) REFERENCES reservas(id) ON DELETE SET NULL;
CREATE INDEX cola_eventos_llegada_tur_id_fec_evt_index ON cola_eventos_llegada (tur_id, fec_evt);
CREATE INDEX cola_eventos_llegada_est_index ON cola_eventos_llegada (est);
ALTER TABLE cola_metricas_diarias ADD FOREIGN KEY (tur_id) REFERENCES tours(id) ON DELETE CASCADE;
ALTER TABLE cola_metricas_diarias ADD CONSTRAINT cola_metricas_diarias_tur_id_fec_unique UNIQUE (tur_id, fec);
CREATE INDEX cola_metricas_diarias_fec_index ON cola_metricas_diarias (fec);
ALTER TABLE markov_transiciones ADD FOREIGN KEY (est_ori_id) REFERENCES markov_estados_cliente(id) ON DELETE CASCADE;
ALTER TABLE markov_transiciones ADD FOREIGN KEY (est_des_id) REFERENCES markov_estados_cliente(id) ON DELETE CASCADE;
ALTER TABLE markov_transiciones ADD CONSTRAINT markov_trans_unica UNIQUE (est_ori_id, est_des_id, per, fec_cal);
CREATE INDEX markov_transiciones_per_act_index ON markov_transiciones (per, act);
ALTER TABLE markov_cliente_estado ADD FOREIGN KEY (usr_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE markov_cliente_estado ADD FOREIGN KEY (est_id) REFERENCES markov_estados_cliente(id) ON DELETE RESTRICT;
ALTER TABLE markov_cliente_estado ADD FOREIGN KEY (est_ant_id) REFERENCES markov_estados_cliente(id) ON DELETE SET NULL;
CREATE INDEX markov_cliente_estado_usr_id_fec_cmb_index ON markov_cliente_estado (usr_id, fec_cmb);
CREATE INDEX markov_cliente_estado_est_id_index ON markov_cliente_estado (est_id);
ALTER TABLE markov_cohorts ADD CONSTRAINT markov_cohorts_per_cap_unique UNIQUE (per_cap);
ALTER TABLE markov_cohort_distribucion ADD FOREIGN KEY (coh_id) REFERENCES markov_cohorts(id) ON DELETE CASCADE;
ALTER TABLE markov_cohort_distribucion ADD FOREIGN KEY (est_id) REFERENCES markov_estados_cliente(id) ON DELETE RESTRICT;
ALTER TABLE markov_cohort_distribucion ADD CONSTRAINT markov_coh_dist_unica UNIQUE (coh_id, per_rel, est_id);
ALTER TABLE propuestas_asignacion ADD CONSTRAINT chk_pro_asg_tip CHECK (tip IN ('guia', 'vehiculo'));
ALTER TABLE propuestas_asignacion ADD CONSTRAINT chk_pro_asg_est CHECK (est IN ('pendiente', 'aplicada', 'ajustada', 'rechazada'));
ALTER TABLE propuestas_asignacion ADD FOREIGN KEY (sal_tur_id) REFERENCES salidas_tour(id) ON DELETE CASCADE;
ALTER TABLE propuestas_asignacion ADD FOREIGN KEY (rev_por) REFERENCES users(id) ON DELETE SET NULL;
CREATE INDEX propuestas_asignacion_tip_est_index ON propuestas_asignacion (tip, est);
CREATE INDEX propuestas_asignacion_lote_index ON propuestas_asignacion (lote);
CREATE INDEX registros_notificacion_disponible_en_index ON registros_notificacion (disponible_en);
CREATE UNIQUE INDEX cola_parametro_unico_activo ON cola_parametros_tour (tur_id) WHERE act = true;
ALTER TABLE participantes_reserva ADD FOREIGN KEY (acompanante_id) REFERENCES participantes_reserva(id) ON DELETE RESTRICT;
ALTER TABLE codigos_correo ADD CONSTRAINT codigos_correo_correo_proposito_unique UNIQUE (correo, proposito);
ALTER TABLE passkeys ADD FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;
CREATE INDEX passkeys_user_id_index ON passkeys (user_id);
ALTER TABLE users ADD CONSTRAINT chk_users_tip_doc CHECK (tip_doc IS NULL OR tip_doc IN ('CI', 'PASAPORTE'));
ALTER TABLE users ADD CONSTRAINT chk_users_ci_dep CHECK (tip_doc = 'CI' OR ci_dep_id IS NULL);
ALTER TABLE perfiles_guia ADD CONSTRAINT chk_prf_gui_ani_exp CHECK (ani_exp >= 0);
ALTER TABLE perfiles_guia ADD CONSTRAINT chk_prf_gui_lim_hrs CHECK (lim_hrs_sem BETWEEN 1 AND 60);
ALTER TABLE tours ADD CONSTRAINT chk_tours_niv_dif CHECK (niv_dif IN ('facil', 'moderado', 'dificil', 'experto'));
ALTER TABLE tours ADD CONSTRAINT chk_tours_duracion_un_dia CHECK (dur_hrs BETWEEN 1 AND 14);
ALTER TABLE tours ADD CONSTRAINT chk_tours_pre_bas CHECK (pre_bas >= 0);
ALTER TABLE tours ADD CONSTRAINT chk_tours_cap_max CHECK (cap_max > 0);
ALTER TABLE tours ADD CONSTRAINT chk_tours_altitudes CHECK (alt_min_m IS NULL OR alt_max_m IS NULL OR alt_max_m >= alt_min_m);
ALTER TABLE puntos_ruta ADD CONSTRAINT chk_pun_rta_tip CHECK (tip_pun IN ('inicio', 'checkpoint', 'mirador', 'fin'));
ALTER TABLE puntos_ruta ADD CONSTRAINT chk_pun_rta_lat CHECK (lat BETWEEN -90 AND 90);
ALTER TABLE puntos_ruta ADD CONSTRAINT chk_pun_rta_lon CHECK (lon BETWEEN -180 AND 180);
ALTER TABLE vehiculos ADD CONSTRAINT chk_veh_tip CHECK (tip IN ('minibus', 'van', 'otro'));
ALTER TABLE vehiculos ADD CONSTRAINT chk_veh_cap_asi CHECK (cap_asi > 0);
ALTER TABLE vehiculos ADD CONSTRAINT chk_veh_est CHECK (est IN ('activo', 'mantenimiento', 'inactivo'));
ALTER TABLE tipos_equipo ADD CONSTRAINT chk_tip_eqp_costos CHECK ((cos_ord IS NULL OR cos_ord > 0) AND (cos_mnt_anu IS NULL OR cos_mnt_anu > 0));
ALTER TABLE items_equipo ADD CONSTRAINT chk_itm_eqp_cantidades CHECK (cnt_tot >= 0 AND cnt_dis BETWEEN 0 AND cnt_tot);
ALTER TABLE salidas_tour ADD CONSTRAINT chk_sal_tur_est CHECK (est IN ('programada', 'en_curso', 'completada', 'cancelada'));
ALTER TABLE salidas_tour ADD CONSTRAINT chk_sal_tur_cap_max CHECK (cap_max > 0);
ALTER TABLE salidas_tour ADD CONSTRAINT chk_sal_tur_hra_real CHECK (hra_fin_rea IS NULL OR hra_ini_rea IS NULL OR hra_fin_rea >= hra_ini_rea);
ALTER TABLE bitacora_viajes_vehiculo ADD CONSTRAINT chk_btc_via_valores CHECK ((dst_km IS NULL OR dst_km >= 0) AND (cos_cmb IS NULL OR cos_cmb >= 0));
ALTER TABLE reservas ADD CONSTRAINT chk_rsv_cnt_ptc CHECK (cnt_ptc > 0);
ALTER TABLE reservas ADD CONSTRAINT chk_rsv_pre_tot CHECK (pre_tot >= 0);
ALTER TABLE reservas ADD CONSTRAINT chk_rsv_est CHECK (est IN ('pendiente', 'confirmada', 'cancelada', 'completada'));
ALTER TABLE reservas ADD CONSTRAINT chk_rsv_est_pag CHECK (est_pag IN ('pendiente', 'parcial', 'pagado', 'reembolsado'));
ALTER TABLE participantes_reserva ADD CONSTRAINT chk_ptc_tip_doc CHECK (tip_doc IS NULL OR tip_doc IN ('CI', 'PASAPORTE'));
ALTER TABLE participantes_reserva ADD CONSTRAINT chk_ptc_ci_dep CHECK (tip_doc = 'CI' OR ci_dep_id IS NULL);
ALTER TABLE participantes_reserva ADD CONSTRAINT chk_ptc_eda CHECK (eda IS NULL OR eda BETWEEN 0 AND 110);
ALTER TABLE alquileres_equipo_reserva ADD CONSTRAINT chk_alq_pre CHECK (pre >= 0);
ALTER TABLE boletos ADD CONSTRAINT chk_bol_est CHECK (est IN ('emitido', 'validado', 'cancelado'));
ALTER TABLE comprobantes_pago ADD CONSTRAINT chk_cmp_pag_montos CHECK (sub >= 0 AND imp >= 0 AND mto_tot = sub + imp);
ALTER TABLE comprobantes_pago ADD CONSTRAINT chk_cmp_pag_est CHECK (est IN ('pendiente', 'pagado', 'anulado'));
ALTER TABLE pagos ADD CONSTRAINT chk_pag_mtd CHECK (mtd IN ('tarjeta', 'qr', 'transferencia', 'efectivo'));
ALTER TABLE pagos ADD CONSTRAINT chk_pag_mto CHECK (mto > 0);
ALTER TABLE pagos ADD CONSTRAINT chk_pag_est CHECK (est IN ('completado', 'fallido', 'pendiente'));
ALTER TABLE resenas ADD CONSTRAINT chk_res_cal CHECK (cal BETWEEN 1 AND 5);
ALTER TABLE conversaciones_chatbot ADD CONSTRAINT chk_cnv_can CHECK (can IN ('web', 'whatsapp'));
ALTER TABLE mensajes_chatbot ADD CONSTRAINT chk_msj_rem CHECK (rem IN ('usuario', 'bot'));
ALTER TABLE bitacora_auditoria ADD CONSTRAINT chk_btc_aud_acc CHECK (acc IN ('CREATE', 'UPDATE', 'DELETE', 'READ'));
ALTER TABLE registros_notificacion ADD CONSTRAINT chk_reg_not_can CHECK (can IN ('whatsapp', 'email', 'sms', 'panel'));
ALTER TABLE registros_notificacion ADD CONSTRAINT chk_reg_not_est CHECK (est IN ('enviado', 'fallido', 'pendiente'));
ALTER TABLE proyecciones_demanda ADD CONSTRAINT chk_pry_mes CHECK (mes_per BETWEEN 1 AND 12);
ALTER TABLE proyecciones_demanda ADD CONSTRAINT chk_pry_rsv CHECK (rsv_pry >= 0);
ALTER TABLE cola_parametros_tour ADD CONSTRAINT chk_cola_par_tasas CHECK (lmb >= 0 AND mu > 0);
ALTER TABLE cola_parametros_tour ADD CONSTRAINT chk_cola_par_c_k CHECK (c_srv >= 1 AND k_cap >= c_srv);
ALTER TABLE cola_parametros_tour ADD CONSTRAINT chk_cola_par_costos CHECK ((cos_esp IS NULL OR cos_esp >= 0) AND (cos_srv IS NULL OR cos_srv >= 0));
ALTER TABLE cola_eventos_llegada ADD CONSTRAINT chk_cola_evt_cnt CHECK (cnt_sol > 0);
ALTER TABLE cola_eventos_llegada ADD CONSTRAINT chk_cola_evt_est CHECK (est IN ('admitido', 'rechazado', 'cancelado'));
ALTER TABLE cola_metricas_diarias ADD CONSTRAINT chk_cola_met_prob CHECK ((p0 IS NULL OR p0 BETWEEN 0 AND 1) AND (pq IS NULL OR pq BETWEEN 0 AND 1) AND (p_rec IS NULL OR p_rec BETWEEN 0 AND 1));
ALTER TABLE cola_metricas_diarias ADD CONSTRAINT chk_cola_met_pos CHECK ((lq IS NULL OR lq >= 0) AND (l_sis IS NULL OR l_sis >= 0) AND (wq_hrs IS NULL OR wq_hrs >= 0) AND (w_hrs IS NULL OR w_hrs >= 0));
ALTER TABLE markov_estados_cliente ADD CONSTRAINT chk_mkv_est_cod CHECK (cod IN ('prospecto', 'reservado', 'completado', 'fidelizado', 'perdido'));
ALTER TABLE markov_estados_cliente ADD CONSTRAINT chk_mkv_est_col CHECK (col_hex IS NULL OR col_hex ~ '^#[0-9A-Fa-f]{6}$');
ALTER TABLE markov_transiciones ADD CONSTRAINT chk_mkv_trn_prb CHECK (prb BETWEEN 0 AND 1);
ALTER TABLE markov_transiciones ADD CONSTRAINT chk_mkv_trn_per CHECK (per IN ('mensual', 'trimestral'));
ALTER TABLE markov_cliente_estado ADD CONSTRAINT chk_mkv_cli_cambio CHECK (est_ant_id IS NULL OR est_ant_id <> est_id);
ALTER TABLE markov_cohorts ADD CONSTRAINT chk_mkv_coh_tot CHECK (tot_cli >= 0);
ALTER TABLE markov_cohorts ADD CONSTRAINT chk_mkv_coh_per CHECK (EXTRACT(DAY FROM per_cap) = 1);
ALTER TABLE markov_cohort_distribucion ADD CONSTRAINT chk_mkv_dis_val CHECK (per_rel >= 0 AND cnt >= 0);
CREATE INDEX idx_tours_cat_act ON tours (cat_id, act);
CREATE INDEX idx_tours_trz_geo ON tours USING GIN (trz_geo);
CREATE INDEX idx_salidas_fecha ON salidas_tour (fec_sal, hra_sal);
CREATE INDEX idx_salidas_guia ON salidas_tour (prf_gui_id, fec_sal);
CREATE INDEX idx_salidas_vehiculo ON salidas_tour (veh_id, fec_sal);
CREATE INDEX idx_reservas_salida ON reservas (sal_tur_id, est);
CREATE INDEX idx_reservas_usuario ON reservas (usr_id);
CREATE INDEX idx_participantes_reserva ON participantes_reserva (rsv_id);
CREATE INDEX idx_pagos_comprobante ON pagos (cmp_pag_id);
CREATE INDEX idx_bitacora_tabla_registro ON bitacora_auditoria (nom_tbl, id_reg);
CREATE INDEX idx_bitacora_fecha ON bitacora_auditoria (cre_en);
CREATE INDEX idx_notificaciones_reserva ON registros_notificacion (rsv_id);
CREATE INDEX idx_mensajes_conversacion ON mensajes_chatbot (cnv_id, cre_en);
CREATE VIEW vista_carga_horaria_guia AS SELECT pg.id                                   AS prf_gui_id,
                   u.nom                                   AS guia,
                   pg.ani_exp,
                   pg.lim_hrs_sem,
                   date_trunc('week', st.fec_sal)::date    AS semana,
                   COALESCE(SUM(t.dur_hrs), 0)             AS horas_asignadas,
                   pg.lim_hrs_sem - COALESCE(SUM(t.dur_hrs), 0) AS horas_disponibles
            FROM perfiles_guia pg
            JOIN users u              ON u.id = pg.usr_id
            LEFT JOIN salidas_tour st ON st.prf_gui_id = pg.id AND st.est <> 'cancelada'
            LEFT JOIN tours t         ON t.id = st.tur_id
            WHERE pg.act
            GROUP BY pg.id, u.nom, pg.ani_exp, pg.lim_hrs_sem, date_trunc('week', st.fec_sal);
CREATE VIEW vista_ocupacion_transporte AS SELECT st.id                                     AS sal_tur_id,
                   st.fec_sal,
                   v.id                                      AS veh_id,
                   v.pla,
                   v.cap_asi,
                   COALESCE(SUM(r.cnt_ptc) FILTER (WHERE r.est IN ('confirmada', 'completada')), 0) AS pasajeros,
                   ROUND(COALESCE(SUM(r.cnt_ptc) FILTER (WHERE r.est IN ('confirmada', 'completada')), 0)::numeric
                         / NULLIF(v.cap_asi, 0) * 100, 2)    AS porcentaje_ocupacion,
                   MAX(b.dst_km)                             AS dst_km,
                   MAX(b.cos_cmb)                            AS cos_cmb
            FROM salidas_tour st
            JOIN vehiculos v                     ON v.id = st.veh_id
            LEFT JOIN reservas r                 ON r.sal_tur_id = st.id
            LEFT JOIN bitacora_viajes_vehiculo b ON b.sal_tur_id = st.id
            GROUP BY st.id, st.fec_sal, v.id, v.pla, v.cap_asi;
CREATE VIEW vista_demanda_por_tour_mes AS SELECT t.id AS tur_id, t.nom AS tour,
                   EXTRACT(YEAR  FROM st.fec_sal)::smallint AS anio,
                   EXTRACT(MONTH FROM st.fec_sal)::smallint AS mes,
                   COUNT(r.id)                              AS reservas,
                   COALESCE(SUM(r.cnt_ptc), 0)              AS participantes
            FROM tours t
            JOIN salidas_tour st ON st.tur_id = t.id
            JOIN reservas r      ON r.sal_tur_id = st.id AND r.est <> 'cancelada'
            GROUP BY t.id, t.nom, EXTRACT(YEAR FROM st.fec_sal), EXTRACT(MONTH FROM st.fec_sal);
CREATE VIEW vista_turistas_por_nacionalidad AS SELECT COALESCE(p.nom, 'Sin dato') AS pais,
                   p.cod_iso,
                   COUNT(pr.id)                AS turistas
            FROM participantes_reserva pr
            JOIN reservas r    ON r.id = pr.rsv_id AND r.est <> 'cancelada'
            LEFT JOIN paises p ON p.id = pr.pai_id
            GROUP BY p.nom, p.cod_iso;
CREATE VIEW vista_calificacion_promedio_tour AS SELECT t.id AS tur_id, t.nom AS tour,
                   ROUND(AVG(re.cal)::numeric, 2) AS calificacion_promedio,
                   COUNT(re.id)                   AS cantidad_resenas
            FROM tours t
            LEFT JOIN resenas re ON re.tur_id = t.id
            GROUP BY t.id, t.nom;
CREATE VIEW vista_demanda_equipo_anual AS SELECT te.id AS tip_eqp_id, te.nom AS tipo_equipo, te.eqp_cri,
                   te.cos_ord, te.cos_mnt_anu,
                   EXTRACT(YEAR FROM st.fec_sal)::smallint AS anio,
                   COUNT(a.id)                             AS unidades_alquiladas
            FROM tipos_equipo te
            JOIN items_equipo ie             ON ie.tip_eqp_id = te.id
            JOIN alquileres_equipo_reserva a ON a.itm_eqp_id = ie.id
            JOIN participantes_reserva pr    ON pr.id = a.ptc_rsv_id
            JOIN reservas r                  ON r.id = pr.rsv_id AND r.est IN ('confirmada', 'completada')
            JOIN salidas_tour st             ON st.id = r.sal_tur_id
            GROUP BY te.id, te.nom, te.eqp_cri, te.cos_ord, te.cos_mnt_anu, EXTRACT(YEAR FROM st.fec_sal);
CREATE VIEW vista_llegadas_diarias_tour AS SELECT e.tur_id,
                   t.nom                                       AS tour,
                   e.fec_evt::date                             AS fec,
                   COUNT(*)                                    AS llegadas,
                   COUNT(*) FILTER (WHERE e.est = 'admitido')  AS admitidas,
                   COUNT(*) FILTER (WHERE e.est = 'rechazado') AS rechazadas,
                   SUM(e.cnt_sol)                              AS cupos_solicitados
            FROM cola_eventos_llegada e
            JOIN tours t ON t.id = e.tur_id
            GROUP BY e.tur_id, t.nom, e.fec_evt::date;
COMMIT;
