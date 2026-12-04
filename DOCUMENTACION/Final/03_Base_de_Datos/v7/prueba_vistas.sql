-- Solo en una copia vacía de estructura.sql.
BEGIN;
INSERT INTO roles(id,nom) VALUES (1,'guia');
INSERT INTO users(id,rol_id,nom,cor,clv) VALUES (1,1,'Ejemplo','guia@example.invalid','sin acceso');
INSERT INTO perfiles_guia(id,usr_id) VALUES (1,1);
INSERT INTO categorias_tour(id,nom,rta_amg) VALUES (1,'Ejemplo','ejemplo');
INSERT INTO tours(id,cat_id,cod,rta_amg,nom,niv_dif,dur_hrs,pre_bas,cap_max) VALUES (1,1,'T','ruta','Ruta','facil',12,100,8);
INSERT INTO vehiculos(id,pla,tip,cap_asi) VALUES (1,'TEST','van',8);
INSERT INTO salidas_tour(id,tur_id,fec_sal,hra_sal,prf_gui_id,veh_id,cap_max) VALUES (1,1,'2026-12-04','07:00',1,1,8);
INSERT INTO reservas(id,cod,sal_tur_id,nom_ctc,cor_ctc,tel_ctc,cnt_ptc,est,pre_tot) VALUES (1,'R',1,'Ejemplo','r@example.invalid','0000',4,'confirmada',400);
INSERT INTO participantes_reserva(id,rsv_id,nom_cpl) VALUES (1,1,'Ejemplo');
INSERT INTO tipos_equipo(id,nom) VALUES (1,'Casco');
INSERT INTO items_equipo(id,tip_eqp_id,tal) VALUES (1,1,'M');
INSERT INTO alquileres_equipo_reserva(ptc_rsv_id,itm_eqp_id,pre) VALUES (1,1,10);
INSERT INTO cola_eventos_llegada(tur_id,est,fec_evt) VALUES (1,'admitido','2026-12-04'),(1,'rechazado','2026-12-04'),(1,'cancelado','2026-12-04');
INSERT INTO resenas(tur_id,cal) VALUES (1,4),(1,5);
DO $$ BEGIN
IF (SELECT calificacion_promedio FROM vista_calificacion_promedio_tour) IS DISTINCT FROM 4.5
OR (SELECT horas_disponibles FROM vista_carga_horaria_guia) IS DISTINCT FROM 28
OR (SELECT unidades_alquiladas FROM vista_demanda_equipo_anual) IS DISTINCT FROM 1
OR (SELECT participantes FROM vista_demanda_por_tour_mes) IS DISTINCT FROM 4
OR (SELECT llegadas FROM vista_llegadas_diarias_tour) IS DISTINCT FROM 3
OR (SELECT porcentaje_ocupacion FROM vista_ocupacion_transporte) IS DISTINCT FROM 50
OR (SELECT turistas FROM vista_turistas_por_nacionalidad) IS DISTINCT FROM 1
THEN RAISE EXCEPTION 'Resultado inesperado'; END IF;
RAISE NOTICE 'Siete vistas verificadas';
END $$;
SELECT 7 AS vistas_verificadas;
ROLLBACK;
