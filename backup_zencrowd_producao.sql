--
-- PostgreSQL database dump
--

\restrict GeTmAbJRoBO9Ev8qr1hPdPDG0MAfbD80bFv07fIc4CsKQdihTgD0egBrKd2KKyP

-- Dumped from database version 15.17 (Debian 15.17-1.pgdg13+1)
-- Dumped by pg_dump version 15.17 (Debian 15.17-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: active_storage_attachments; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.active_storage_attachments (
    id bigint NOT NULL,
    name character varying NOT NULL,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    blob_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.active_storage_attachments OWNER TO zencrowd_admin;

--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.active_storage_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.active_storage_attachments_id_seq OWNER TO zencrowd_admin;

--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.active_storage_attachments_id_seq OWNED BY public.active_storage_attachments.id;


--
-- Name: active_storage_blobs; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.active_storage_blobs (
    id bigint NOT NULL,
    key character varying NOT NULL,
    filename character varying NOT NULL,
    content_type character varying,
    metadata text,
    service_name character varying NOT NULL,
    byte_size bigint NOT NULL,
    checksum character varying,
    created_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.active_storage_blobs OWNER TO zencrowd_admin;

--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.active_storage_blobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.active_storage_blobs_id_seq OWNER TO zencrowd_admin;

--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.active_storage_blobs_id_seq OWNED BY public.active_storage_blobs.id;


--
-- Name: active_storage_variant_records; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.active_storage_variant_records (
    id bigint NOT NULL,
    blob_id bigint NOT NULL,
    variation_digest character varying NOT NULL
);


ALTER TABLE public.active_storage_variant_records OWNER TO zencrowd_admin;

--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.active_storage_variant_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.active_storage_variant_records_id_seq OWNER TO zencrowd_admin;

--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.active_storage_variant_records_id_seq OWNED BY public.active_storage_variant_records.id;


--
-- Name: annotation_points; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.annotation_points (
    id bigint NOT NULL,
    annotation_id bigint NOT NULL,
    x integer NOT NULL,
    y integer NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.annotation_points OWNER TO zencrowd_admin;

--
-- Name: annotation_points_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.annotation_points_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.annotation_points_id_seq OWNER TO zencrowd_admin;

--
-- Name: annotation_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.annotation_points_id_seq OWNED BY public.annotation_points.id;


--
-- Name: annotations; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.annotations (
    id bigint NOT NULL,
    image_id bigint NOT NULL,
    user_id bigint NOT NULL,
    submitted_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.annotations OWNER TO zencrowd_admin;

--
-- Name: annotations_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.annotations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.annotations_id_seq OWNER TO zencrowd_admin;

--
-- Name: annotations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.annotations_id_seq OWNED BY public.annotations.id;


--
-- Name: app_settings; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.app_settings (
    id bigint NOT NULL,
    key character varying NOT NULL,
    value character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.app_settings OWNER TO zencrowd_admin;

--
-- Name: app_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.app_settings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.app_settings_id_seq OWNER TO zencrowd_admin;

--
-- Name: app_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.app_settings_id_seq OWNED BY public.app_settings.id;


--
-- Name: ar_internal_metadata; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.ar_internal_metadata OWNER TO zencrowd_admin;

--
-- Name: assignments; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.assignments (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    image_id bigint NOT NULL,
    status integer,
    expires_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.assignments OWNER TO zencrowd_admin;

--
-- Name: assignments_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.assignments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.assignments_id_seq OWNER TO zencrowd_admin;

--
-- Name: assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.assignments_id_seq OWNED BY public.assignments.id;


--
-- Name: datasets; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.datasets (
    id bigint NOT NULL,
    name character varying NOT NULL,
    created_by_id bigint NOT NULL,
    tiles_count integer DEFAULT 0 NOT NULL,
    points_count integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.datasets OWNER TO zencrowd_admin;

--
-- Name: datasets_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.datasets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.datasets_id_seq OWNER TO zencrowd_admin;

--
-- Name: datasets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.datasets_id_seq OWNED BY public.datasets.id;


--
-- Name: drones; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.drones (
    id bigint NOT NULL,
    modelo character varying NOT NULL,
    lente character varying NOT NULL,
    fov_diag_deg numeric(6,2) NOT NULL,
    aspect_ratio character varying DEFAULT '4:3'::character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.drones OWNER TO zencrowd_admin;

--
-- Name: drones_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.drones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.drones_id_seq OWNER TO zencrowd_admin;

--
-- Name: drones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.drones_id_seq OWNED BY public.drones.id;


--
-- Name: evento_mosaic_piece_head_counts; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.evento_mosaic_piece_head_counts (
    id bigint NOT NULL,
    evento_id bigint NOT NULL,
    pasta_nome character varying NOT NULL,
    row_index integer NOT NULL,
    col_index integer NOT NULL,
    estimated_heads integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.evento_mosaic_piece_head_counts OWNER TO zencrowd_admin;

--
-- Name: evento_mosaic_piece_head_counts_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.evento_mosaic_piece_head_counts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.evento_mosaic_piece_head_counts_id_seq OWNER TO zencrowd_admin;

--
-- Name: evento_mosaic_piece_head_counts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.evento_mosaic_piece_head_counts_id_seq OWNED BY public.evento_mosaic_piece_head_counts.id;


--
-- Name: evento_pasta_head_estimates; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.evento_pasta_head_estimates (
    id bigint NOT NULL,
    evento_id bigint NOT NULL,
    pasta_nome character varying NOT NULL,
    estimated_heads integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.evento_pasta_head_estimates OWNER TO zencrowd_admin;

--
-- Name: evento_pasta_head_estimates_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.evento_pasta_head_estimates_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.evento_pasta_head_estimates_id_seq OWNER TO zencrowd_admin;

--
-- Name: evento_pasta_head_estimates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.evento_pasta_head_estimates_id_seq OWNED BY public.evento_pasta_head_estimates.id;


--
-- Name: eventos; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.eventos (
    id bigint NOT NULL,
    nome character varying NOT NULL,
    categoria integer,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    cidade character varying,
    local character varying,
    data date,
    drone_id bigint
);


ALTER TABLE public.eventos OWNER TO zencrowd_admin;

--
-- Name: eventos_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.eventos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.eventos_id_seq OWNER TO zencrowd_admin;

--
-- Name: eventos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.eventos_id_seq OWNED BY public.eventos.id;


--
-- Name: imagem_tiles; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.imagem_tiles (
    id bigint NOT NULL,
    imagem_id bigint NOT NULL,
    tile_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.imagem_tiles OWNER TO zencrowd_admin;

--
-- Name: imagem_tiles_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.imagem_tiles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.imagem_tiles_id_seq OWNER TO zencrowd_admin;

--
-- Name: imagem_tiles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.imagem_tiles_id_seq OWNED BY public.imagem_tiles.id;


--
-- Name: imagens; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.imagens (
    id bigint NOT NULL,
    data_hora timestamp(6) without time zone NOT NULL,
    gps_location character varying NOT NULL,
    cidade character varying NOT NULL,
    local character varying NOT NULL,
    nome_do_evento character varying,
    posicao integer,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    exif_metadata jsonb DEFAULT '{}'::jsonb NOT NULL,
    xmp_metadata jsonb DEFAULT '{}'::jsonb NOT NULL,
    evento_id bigint,
    pasta character varying
);


ALTER TABLE public.imagens OWNER TO zencrowd_admin;

--
-- Name: imagens_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.imagens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.imagens_id_seq OWNER TO zencrowd_admin;

--
-- Name: imagens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.imagens_id_seq OWNED BY public.imagens.id;


--
-- Name: images; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.images (
    id bigint NOT NULL,
    original_filename character varying NOT NULL,
    storage_path character varying NOT NULL,
    status integer DEFAULT 0 NOT NULL,
    task_value numeric(10,2),
    uploader_id bigint NOT NULL,
    reserver_id bigint,
    reserved_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    max_annotators integer DEFAULT 1,
    head_count integer,
    reservation_expires_at timestamp(6) without time zone
);


ALTER TABLE public.images OWNER TO zencrowd_admin;

--
-- Name: images_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.images_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.images_id_seq OWNER TO zencrowd_admin;

--
-- Name: images_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.images_id_seq OWNED BY public.images.id;


--
-- Name: reviews; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.reviews (
    id bigint NOT NULL,
    annotation_id bigint NOT NULL,
    reviewer_id bigint NOT NULL,
    status integer NOT NULL,
    comment text,
    reviewed_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.reviews OWNER TO zencrowd_admin;

--
-- Name: reviews_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.reviews_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.reviews_id_seq OWNER TO zencrowd_admin;

--
-- Name: reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.reviews_id_seq OWNED BY public.reviews.id;


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


ALTER TABLE public.schema_migrations OWNER TO zencrowd_admin;

--
-- Name: tile_point_sets; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.tile_point_sets (
    id bigint NOT NULL,
    tile_id bigint NOT NULL,
    axis character varying DEFAULT 'image'::character varying NOT NULL,
    points jsonb DEFAULT '[]'::jsonb NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    finalized_at timestamp(6) without time zone
);


ALTER TABLE public.tile_point_sets OWNER TO zencrowd_admin;

--
-- Name: tile_point_sets_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.tile_point_sets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tile_point_sets_id_seq OWNER TO zencrowd_admin;

--
-- Name: tile_point_sets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.tile_point_sets_id_seq OWNED BY public.tile_point_sets.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: zencrowd_admin
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    email character varying NOT NULL,
    name character varying NOT NULL,
    role integer DEFAULT 1 NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    password_digest character varying,
    blocked boolean DEFAULT false NOT NULL,
    requested_payment_reais numeric(12,2) DEFAULT 0.0 NOT NULL,
    requested_payment_at timestamp(6) without time zone
);


ALTER TABLE public.users OWNER TO zencrowd_admin;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: zencrowd_admin
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_id_seq OWNER TO zencrowd_admin;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: zencrowd_admin
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: active_storage_attachments id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN id SET DEFAULT nextval('public.active_storage_attachments_id_seq'::regclass);


--
-- Name: active_storage_blobs id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN id SET DEFAULT nextval('public.active_storage_blobs_id_seq'::regclass);


--
-- Name: active_storage_variant_records id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN id SET DEFAULT nextval('public.active_storage_variant_records_id_seq'::regclass);


--
-- Name: annotation_points id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.annotation_points ALTER COLUMN id SET DEFAULT nextval('public.annotation_points_id_seq'::regclass);


--
-- Name: annotations id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.annotations ALTER COLUMN id SET DEFAULT nextval('public.annotations_id_seq'::regclass);


--
-- Name: app_settings id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.app_settings ALTER COLUMN id SET DEFAULT nextval('public.app_settings_id_seq'::regclass);


--
-- Name: assignments id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.assignments ALTER COLUMN id SET DEFAULT nextval('public.assignments_id_seq'::regclass);


--
-- Name: datasets id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.datasets ALTER COLUMN id SET DEFAULT nextval('public.datasets_id_seq'::regclass);


--
-- Name: drones id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.drones ALTER COLUMN id SET DEFAULT nextval('public.drones_id_seq'::regclass);


--
-- Name: evento_mosaic_piece_head_counts id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.evento_mosaic_piece_head_counts ALTER COLUMN id SET DEFAULT nextval('public.evento_mosaic_piece_head_counts_id_seq'::regclass);


--
-- Name: evento_pasta_head_estimates id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.evento_pasta_head_estimates ALTER COLUMN id SET DEFAULT nextval('public.evento_pasta_head_estimates_id_seq'::regclass);


--
-- Name: eventos id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.eventos ALTER COLUMN id SET DEFAULT nextval('public.eventos_id_seq'::regclass);


--
-- Name: imagem_tiles id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.imagem_tiles ALTER COLUMN id SET DEFAULT nextval('public.imagem_tiles_id_seq'::regclass);


--
-- Name: imagens id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.imagens ALTER COLUMN id SET DEFAULT nextval('public.imagens_id_seq'::regclass);


--
-- Name: images id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.images ALTER COLUMN id SET DEFAULT nextval('public.images_id_seq'::regclass);


--
-- Name: reviews id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.reviews ALTER COLUMN id SET DEFAULT nextval('public.reviews_id_seq'::regclass);


--
-- Name: tile_point_sets id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.tile_point_sets ALTER COLUMN id SET DEFAULT nextval('public.tile_point_sets_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: active_storage_attachments; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.active_storage_attachments (id, name, record_type, record_id, blob_id, created_at) FROM stdin;
1	arquivo	Imagem	1	1	2026-03-26 21:30:29.564587
2	arquivo	Imagem	2	2	2026-03-26 21:30:29.587384
3	arquivo	Imagem	3	3	2026-03-26 21:30:29.610744
4	arquivo	Imagem	4	4	2026-03-26 21:30:29.633337
5	arquivo	Imagem	5	5	2026-03-26 21:30:29.654609
6	arquivo	Imagem	6	6	2026-03-26 21:30:29.678651
7	arquivo	Imagem	7	7	2026-03-26 21:30:29.70324
8	arquivo	Imagem	8	8	2026-03-26 21:30:29.758097
9	arquivo	Imagem	9	9	2026-03-26 21:30:29.825917
10	arquivo	Imagem	10	10	2026-03-26 21:30:29.891599
11	arquivo	Imagem	11	11	2026-03-26 21:30:29.965532
12	arquivo	Imagem	12	12	2026-03-26 22:03:01.242025
13	arquivo	Imagem	13	13	2026-03-26 22:03:01.277918
14	arquivo	Imagem	14	14	2026-03-26 22:03:01.318648
15	arquivo	Imagem	15	15	2026-03-26 22:03:01.359036
16	arquivo	Imagem	16	16	2026-03-27 01:06:28.223207
17	arquivo	Imagem	17	17	2026-03-27 01:06:28.554764
18	arquivo	Imagem	18	18	2026-03-27 01:08:21.443328
19	arquivo	Imagem	19	19	2026-03-27 01:10:44.001836
20	arquivo	Imagem	20	20	2026-03-27 01:10:55.263225
21	arquivo	Imagem	21	21	2026-03-27 01:11:01.970795
22	arquivo	Imagem	22	22	2026-03-27 01:11:09.227952
23	arquivo	Imagem	23	23	2026-03-27 01:11:18.27264
24	arquivo	Imagem	24	24	2026-03-27 01:11:24.498767
25	arquivo	Imagem	25	25	2026-03-27 01:11:31.420212
26	arquivo	Imagem	26	26	2026-03-27 01:11:43.149391
27	arquivo	Imagem	27	27	2026-03-27 01:11:52.986375
28	arquivo	Imagem	28	28	2026-03-27 01:12:49.266384
29	arquivo	Imagem	29	29	2026-03-27 01:12:54.999152
30	arquivo	Imagem	30	30	2026-03-27 01:13:09.826488
31	arquivo	Imagem	31	31	2026-03-27 01:14:12.124657
32	arquivo	Imagem	32	32	2026-03-27 01:14:18.689439
33	arquivo	Imagem	33	33	2026-03-27 01:14:24.205175
34	arquivo	Imagem	34	34	2026-03-27 01:14:31.863531
35	arquivo	Imagem	35	35	2026-03-27 01:18:19.335384
36	arquivo	Imagem	36	36	2026-03-27 01:18:19.547028
37	arquivo	Imagem	37	37	2026-03-27 01:18:19.58084
38	arquivo	Imagem	38	38	2026-03-27 01:18:19.608411
39	arquivo	Imagem	39	39	2026-03-27 01:18:19.635284
40	arquivo	Imagem	40	40	2026-03-27 01:22:00.071182
41	arquivo	Imagem	41	41	2026-03-27 01:22:00.097066
42	arquivo	Imagem	42	42	2026-03-27 01:22:00.120258
43	arquivo	Imagem	43	43	2026-03-27 01:22:00.151243
44	arquivo	Imagem	44	44	2026-03-27 01:27:44.752942
45	arquivo	Imagem	45	45	2026-03-27 01:27:44.990683
46	arquivo	Imagem	46	46	2026-03-27 01:29:24.353956
47	arquivo	Imagem	47	47	2026-03-27 01:29:30.735311
48	arquivo	Imagem	48	48	2026-03-27 01:29:39.503793
49	arquivo	Imagem	49	49	2026-03-27 01:31:04.225116
50	arquivo	Imagem	50	50	2026-03-27 01:31:25.612222
51	arquivo	Imagem	51	51	2026-03-27 01:31:35.178912
53	arquivo	Imagem	53	53	2026-03-27 01:32:39.46994
54	arquivo	Imagem	54	54	2026-03-27 01:32:49.222775
55	arquivo	Imagem	55	55	2026-03-27 01:33:03.731785
56	arquivo	Imagem	56	56	2026-03-27 01:34:18.751381
57	arquivo	Imagem	57	57	2026-03-27 01:34:52.400248
58	arquivo	Imagem	58	58	2026-03-27 01:35:07.321789
59	arquivo	Imagem	59	59	2026-03-27 01:35:18.375814
60	arquivo	Imagem	60	60	2026-03-27 01:35:58.349605
61	arquivo	Imagem	61	61	2026-03-27 01:36:16.229171
62	arquivo	Imagem	62	62	2026-03-27 01:38:22.376382
63	arquivo	Imagem	63	63	2026-03-27 01:38:56.642095
64	arquivo	Imagem	64	64	2026-03-27 01:39:36.773745
65	arquivo	Imagem	65	65	2026-03-27 01:40:45.468952
66	arquivo	Imagem	66	66	2026-03-27 01:41:25.536171
67	arquivo	Imagem	67	67	2026-03-27 01:42:30.631065
68	arquivo	Imagem	68	68	2026-03-27 01:42:36.715105
69	arquivo	Imagem	69	69	2026-03-27 01:42:44.250245
70	arquivo	Imagem	70	70	2026-03-27 19:36:32.348316
71	arquivo	Imagem	71	71	2026-03-27 19:36:32.567767
72	arquivo	Imagem	72	72	2026-03-27 19:36:32.811564
73	arquivo	Imagem	73	73	2026-03-27 19:36:33.000177
74	arquivo	Imagem	74	74	2026-03-27 19:36:33.212406
75	arquivo	Imagem	75	75	2026-03-27 19:36:33.45682
76	arquivo	Imagem	76	76	2026-03-27 19:36:33.892
77	arquivo	Imagem	77	77	2026-03-27 19:36:34.094035
78	arquivo	Imagem	78	78	2026-03-27 19:36:34.338417
79	arquivo	Imagem	79	79	2026-03-27 19:36:34.693251
80	arquivo	Imagem	80	80	2026-03-27 19:36:35.066081
81	arquivo	Imagem	81	81	2026-03-27 19:36:35.420782
82	arquivo	Imagem	82	82	2026-03-27 19:36:35.625203
83	arquivo	Imagem	83	83	2026-03-27 19:36:35.991257
84	arquivo	Imagem	84	84	2026-03-27 19:36:36.719519
\.


--
-- Data for Name: active_storage_blobs; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.active_storage_blobs (id, key, filename, content_type, metadata, service_name, byte_size, checksum, created_at) FROM stdin;
2	gqps5pg1ysleuzlvay9r1ge18b0c	B10.JPG	image/jpeg	{"identified":true,"width":1101,"height":1269,"analyzed":true}	local	1638431	NRkc3vprtOOCEk4LInG+yQ==	2026-03-26 21:30:29.585201
1	cmibpr4go7anp24qwk8htrsd3knu	B11.JPG	image/jpeg	{"identified":true,"width":1227,"height":1218,"analyzed":true}	local	1648914	XFckN7ARpuYQRDiwRE4Wfw==	2026-03-26 21:30:29.561253
3	lu5ikxsr6ks3h1a10roq9guzfof1	B09.JPG	image/jpeg	{"identified":true,"width":1269,"height":1233,"analyzed":true}	local	1798996	Z7wUS6Nx7FooCV+AkCYemQ==	2026-03-26 21:30:29.605773
4	rqz4ny6vxynl2865vl7hs4vux962	B08.JPG	image/jpeg	{"identified":true,"width":1251,"height":1188,"analyzed":true}	local	1580098	YvT7vhpTYgZd5afd+sEgrA==	2026-03-26 21:30:29.630311
5	lgsgrs8hmfxfyz0n2ztnxh39c8k0	B07.JPG	image/jpeg	{"identified":true,"width":1191,"height":1155,"analyzed":true}	local	1654038	f6xIbWpBJ5/4Yl2wjb7tPg==	2026-03-26 21:30:29.652911
9	dl89eund2t32hkepoiiccwwhtwar	B03.JPG	image/jpeg	{"identified":true,"width":774,"height":1674,"analyzed":true}	local	1346973	dl7c7+Gk8uaGWo0kSRxt9A==	2026-03-26 21:30:29.816872
7	k0ohfp9vsgtm5vmcf8nio7171j7w	B05.JPG	image/jpeg	{"identified":true,"width":1077,"height":1659,"analyzed":true}	local	1920671	mzW50xu5daB9IeNmGkQGZQ==	2026-03-26 21:30:29.701296
10	tcx7huw16z1bzdezjiy1p0j2iizm	B02.JPG	image/jpeg	{"identified":true,"width":1209,"height":1071,"analyzed":true}	local	1362479	QWGZ3U9K2RS/Z+gAKxNjJA==	2026-03-26 21:30:29.88942
6	r51rdjupuv34ebcwerdmps8t9wka	B06.JPG	image/jpeg	{"identified":true,"width":1143,"height":2058,"analyzed":true}	local	2771241	GXRJTLQ/fUeURs9E4zulcQ==	2026-03-26 21:30:29.677039
8	md2uhb0bcqfm9e8m8fo0g4nya62b	B04.JPG	image/jpeg	{"identified":true,"width":1143,"height":2727,"analyzed":true}	local	3476382	sDTiSTS+35wIhWWmQBn3Ig==	2026-03-26 21:30:29.756445
11	mgnp4mh8s4fuj7bg0evfmm03i5ul	B01.JPG	image/jpeg	{"identified":true,"width":1698,"height":2217,"analyzed":true}	local	4289668	wyQ8S7hCoaYwBAaClaaoTg==	2026-03-26 21:30:29.963833
12	u3yp177dokz483nzf7oaqpd3v59z	recife 4.jpg	image/jpeg	{"identified":true,"width":2034,"height":1368,"analyzed":true}	local	1444065	4vUNt+wcxcPFrp/65+JzVQ==	2026-03-26 22:03:01.239052
13	ds7uz5qv4kexps0v7437enq8mzlz	recife3.JPG	image/jpeg	{"identified":true,"width":4032,"height":1512,"analyzed":true}	local	2922510	G/i2loZueEBpyRMvK11RIQ==	2026-03-26 22:03:01.275055
15	mcvorioqi8ufjhwct3wpujdh2p39	recife1.JPG	image/jpeg	{"identified":true,"width":4011,"height":1575,"analyzed":true}	local	3300727	P14d57MMlCdIQXj4mucNIw==	2026-03-26 22:03:01.354102
14	jtr586ttadt1d85ldvf3ijnw0p4w	recife2.JPG	image/jpeg	{"identified":true,"width":4017,"height":1710,"analyzed":true}	local	3555351	lO2GHlizpLq+uCeq573wcw==	2026-03-26 22:03:01.316282
16	6flm6lsy6osfybw5rth27408savp	dji_fly_20250507_153834_0003_1746643540945_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	10346496	Ngm8l1TNQsKAI2thMd3MQA==	2026-03-27 01:06:28.218866
17	aiz320pq8cw9b9p9e1x2c0fs2oxo	dji_fly_20250507_153930_0004_1746643540944_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	10940416	iMI87OcmeFrDqCVOpSGJNQ==	2026-03-27 01:06:28.532622
18	yd8s5ediqjy2eu00astzdkqzqggm	dji_fly_20250507_160402_0012_1746644749575_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	11870208	A7ACMDsVagoWsUYN5EHTzA==	2026-03-27 01:08:21.441407
19	l7162nrrxd3zs9fslzu6jzat4goz	dji_fly_20250507_162124_0020_1746645966206_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	11292672	OE/TyAoHyCYBJ+rvFPQW5A==	2026-03-27 01:10:43.997575
20	9rzfxzovzcf43k1zt6luxt0n8f8i	dji_fly_20250507_162934_0025_1746646396033_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	10424320	AGHK0e0quURD8r4QapFU3w==	2026-03-27 01:10:55.261796
21	hlrj0f055uimktsavzguilq7ovni	dji_fly_20250507_162938_0026_1746646395580_photo.jpg	image/jpeg	{"identified":true,"width":2665,"height":3024,"analyzed":true}	local	6039602	WDf4B8rI1HmivzydGad5zg==	2026-03-27 01:11:01.968254
22	ah4tcd8bu7arqvs0c2bznq4w1euk	dji_fly_20250507_162952_0028_1746646395124_photo.jpg	image/jpeg	{"identified":true,"width":2641,"height":3024,"analyzed":true}	local	6578781	CfuaMgI4qfcw8RvIbblkFw==	2026-03-27 01:11:09.226262
23	p7x356dj1ckah69hl4s1ypg1kp4p	dji_fly_20250507_163006_0029_1746646394575_photo.jpg	image/jpeg	{"identified":true,"width":2825,"height":3024,"analyzed":true}	local	8008669	cJnMrNiT7Zey9pPgwiDJPg==	2026-03-27 01:11:18.262558
24	ocw4vcq9d4wz582bcybbxuqe7g2b	dji_fly_20250507_163014_0030_1746646393966_photo.jpg	image/jpeg	{"identified":true,"width":1986,"height":3024,"analyzed":true}	local	5848932	xy8dwF4Ln5RE49uFzvwPHQ==	2026-03-27 01:11:24.496902
25	lectsybhope0wm5gypcdynyxrur9	dji_fly_20250507_163028_0031_1746646393292_photo.jpg	image/jpeg	{"identified":true,"width":3041,"height":3024,"analyzed":true}	local	8791691	1cAK+DLFQCgVhRkF7arAEA==	2026-03-27 01:11:31.41871
26	xy7h4zlniqhdn2oqo85hu21pm9ho	dji_fly_20250507_163040_0032_1746646392681_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	12148736	InPH5CaXKXNwS4M5rllsxw==	2026-03-27 01:11:43.147609
27	9wa4edho9qwatyzq3n87jdu0n92y	dji_fly_20250507_163054_0034_1746646391485_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	11243520	HlcZcxZ7JDp1OkMcpwJocg==	2026-03-27 01:11:52.983556
28	vndjoli0xf83yuvub2s94xvulq5o	dji_fly_20250507_171856_0051_1746649439493_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	7966720	7n7yQWKG2K2vHXgHZ2LMXw==	2026-03-27 01:12:49.2641
29	zktpl5ilsikt6ntahc9b8z57s0vq	dji_fly_20250507_171914_0053_1746649438768_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	8929280	iYXfGMWxqoP2JEWcD+nA8A==	2026-03-27 01:12:54.995843
30	5lb8wu50oaijwfe47b5rp2nvm1sg	dji_fly_20250507_171934_0055_1746649437933_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	10203136	I8ZhHZ7J2kmNqBjJJRtpwg==	2026-03-27 01:13:09.823903
31	thlwpqn2uot60djax2kn5ws4borw	dji_fly_20250507_171948_0057_1746649436674_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	10035200	HsR3UCdm+2HvlCS8ksAVjA==	2026-03-27 01:14:12.121713
32	wrzbkprgnnvph2hu2kyikkh22khx	dji_fly_20250507_172004_0059_1746649435690_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	8744960	ZkG0v0ObXCliM5w4PV8Sgg==	2026-03-27 01:14:18.687414
33	xn2jqoxh4vaz1s1rel2n2dpd3z1l	dji_fly_20250507_172022_0061_1746649434797_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	8949760	PVLmj15a5yHkjstsdH7CSQ==	2026-03-27 01:14:24.203446
41	94bapeoapsqql2lylxiif53816tu	goianialadoesquerdo.JPG	image/jpeg	{"identified":true,"width":1522,"height":947,"analyzed":true}	local	642789	+0jcY4ragRef58kgePY6Xg==	2026-03-27 01:22:00.089657
34	wo0wxli8y82eee17pr921stnl5ol	dji_fly_20250507_172036_0063_1746649433953_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":3024,"analyzed":true}	local	8552448	xFhBLoa7k2QeUrZY0Js5Jg==	2026-03-27 01:14:31.857004
38	turopfobypmxrejayxsubhoxjkmm	dji_fly_20260125_150458_0025_1769364732700_photo.jpg	image/jpeg	{"identified":true,"width":1419,"height":2268,"analyzed":true}	local	3124619	e228YIfR3mdTtLD2YwaHnw==	2026-03-27 01:18:19.606494
39	i7ujgx4tfzjfls5hqasj9jokzhw6	dji_fly_20260125_150512_0027_1769364730577_photo.jpg	image/jpeg	{"identified":true,"width":1470,"height":2268,"analyzed":true}	local	3292760	1io/8pBFNWmGOM44dey2xA==	2026-03-27 01:18:19.633977
37	dz6no9bom1o6nwvo7vhk25prtim9	dji_fly_20260125_150442_0024_1769364733776_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":1047,"analyzed":true}	local	4396183	6DQN4FwY1U1vMY38+4eIFQ==	2026-03-27 01:18:19.578888
36	y5kefiti213wuu3rgt4sztnjm1km	dji_fly_20260125_150436_0023_1769364735088_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":2268,"analyzed":true}	local	10596352	zbhM30mBdfQ0VOEhq6FLKQ==	2026-03-27 01:18:19.545508
35	lh6kd37hoetctpgfy344beu30wx8	dji_fly_20260125_150420_0021_1769364737403_photo.jpg	image/jpeg	{"identified":true,"width":4032,"height":2028,"analyzed":true}	local	9603272	nTgJ0Ifr+BRdLsNGvWuKgw==	2026-03-27 01:18:19.333585
44	j661zzdz3ha7dnzih2iwz15va318	DJI_20260301094854_0003_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	10158080	Gtl5LQLVnCluAGwb0+WTNQ==	2026-03-27 01:27:44.750825
45	mjqqub9zds1d8r2vzv6lmx77z1l4	DJI_20260301094937_0007_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12267520	o2Ip1fBsHvXRSPvUlVY9yA==	2026-03-27 01:27:44.987306
40	xwjabvjo1bb3o7g2h4oigm6ugrxo	goianialadodireitoembaixodaarvore.JPG	image/jpeg	{"identified":true,"width":937,"height":368,"analyzed":true}	local	178890	Y2IjO2wc0ZKDmzjRKHrXJA==	2026-03-27 01:22:00.068187
42	78w0g4k9g8z6oq03lzea0nhahcvz	ladodireitogoiania.JPG	image/jpeg	{"identified":true,"width":1065,"height":1029,"analyzed":true}	local	516106	oNkT3f6aUz/LevvWdm9ttQ==	2026-03-27 01:22:00.117553
43	mt5dsx2i3p6wbmkepqjk8dnu2r4r	meiogoiania.jpg	image/jpeg	{"identified":true,"width":3991,"height":1461,"analyzed":true}	local	2854644	uTgXJbGJCORKPtLGbzSgTA==	2026-03-27 01:22:00.148258
46	g6x3shynh1ef8xvvc57mtjpn4icx	DJI_20260301100249_0014_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":2691,"analyzed":true}	local	10509681	8K1Lfx8S5I4ZDDxOILYo0w==	2026-03-27 01:29:24.351381
47	jgj1tdotl9wwil7p06evcvtzgg0u	DJI_20260301100334_0018_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12148736	09+MWeLyZ/E+Cmvxa6CFlg==	2026-03-27 01:29:30.733717
48	s9mm0aqohp8b8cxahk350goleckr	DJI_20260301100404_0021_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":2409,"analyzed":true}	local	11698033	/Zwqs16Ew2V71yqAqmR1gg==	2026-03-27 01:29:39.500308
49	s9njfp112nnzw2tbbk6gwaenjtg0	DJI_20260301103244_0027_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":1539,"analyzed":true}	local	6429971	E2s18Q1pBVT/LEPdgXYEcg==	2026-03-27 01:31:04.223222
50	2vhz2clujrwcuv6hvlrpt7vqb34g	DJI_20260301103303_0029_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":2829,"analyzed":true}	local	11527943	GKM3K5eTfkj9D+NM+56AQA==	2026-03-27 01:31:25.609827
51	wvhleu7vxh1wjn2ma6jg8vhc3ygr	DJI_20260301103344_0033_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12939264	TBz/sxDJhpDo2omnU0aiGw==	2026-03-27 01:31:35.176839
53	rudkpgx57zt5kmypwba30wtj1r3k	DJI_20260301110249_0043_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":2529,"analyzed":true}	local	10567755	j8GUd18mnNPw3w7eCh7RuA==	2026-03-27 01:32:39.468854
54	3228dmaexv5uo4tccox4knz2bwyc	DJI_20260301110317_0046_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	13758464	iU+ghD5Jz0LjsAaaLSgLOQ==	2026-03-27 01:32:49.219824
55	g5jri2fvw0j1tmp41gdg20sdzee4	DJI_20260301110351_0050_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	13590528	c5qvI2luxxz8YqmJyJ5hYg==	2026-03-27 01:33:03.729038
56	zfr3pneymbaa7i6tcyskl5porxc9	DJI_20260301112147_0055_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":2616,"analyzed":true}	local	10587059	KZ0L/rr//HEtdB7+qHu47g==	2026-03-27 01:34:18.748789
57	df9q7oonrgb8o7oitglp9msgwe99	DJI_20260301112211_0058_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12417949	AgGhpwL7/SyxZBR24XjFfg==	2026-03-27 01:34:52.398116
58	x6u0pifdkrf9s0ulkck0rxwsyhnd	DJI_20260301112252_0062_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":2922,"analyzed":true}	local	13660302	ZX2Jus9/BbqjGcy8BFty5g==	2026-03-27 01:35:07.319348
59	t4of15496l9f4s5moepdcihteahc	DJI_20260301112326_0066_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12890112	Iqv9/ztC+mwJWqx4hw/5mg==	2026-03-27 01:35:18.37365
60	e844o02r4n0ajx887s5onkx2qogw	DJI_20260301114658_0074_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":1689,"analyzed":true}	local	6308099	rqZ+EprcAULdkxozKCuzIQ==	2026-03-27 01:35:58.347522
61	exxnbseuzupgibxig5exkbr778wa	DJI_20260301114717_0076_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":2361,"analyzed":true}	local	9373989	bwsfopbG64W/cSTAvCm56w==	2026-03-27 01:36:16.226512
62	vkvf0t4agymk7kfabo0ke873a9oh	DJI_20260301114746_0079_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":2895,"analyzed":true}	local	13231937	AfBLcTbDARMxefU/EgTaYA==	2026-03-27 01:38:22.37295
63	f2hw8hi1jszhdmby3kdaibd7qdjj	DJI_20260301114859_0083_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12726272	TCH+ZofeDGP9+2JVOpYCMw==	2026-03-27 01:38:56.640664
64	nf94wzuqw8zopi7f1o2zwagq5oxk	DJI_20260301120316_0091_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12020156	gwf908cil6GfHxZr5Y+xSA==	2026-03-27 01:39:36.771143
65	ihsix4sruxjvplkcv2wuo3bx48ml	DJI_20260301120354_0095_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12496896	qof+Ogaw9Vnz80Xw/UdZdA==	2026-03-27 01:40:45.466974
66	i2ir0am7qmntfd99s5ndfg743qz1	DJI_20260301120431_0099_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12496896	F41WYNej0yPnDTsp3zFu5Q==	2026-03-27 01:41:25.533478
67	8698aox68z1c2btzl6cc5supy2uv	DJI_20260301123227_0108_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	11987969	wvy9FQtrEx3HigWhjHW4bQ==	2026-03-27 01:42:30.62961
68	3adugploee83oyfm77h76lokc2qg	DJI_20260301123303_0112_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12943360	UwFepqFC+PsIlGjgdMoZqg==	2026-03-27 01:42:36.713015
69	c5klitluv55m3vq136hd99opbckp	DJI_20260301123339_0116_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":2847,"analyzed":true}	local	13008373	hBQwzCJQyloAednbGELUGQ==	2026-03-27 01:42:44.248167
72	hwjvh5kuv9aiq6f712xooobbulpf	DJI_20260308110115_0037_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12611584	Q1L0wjY7Vt3WQk3MwHnvPw==	2026-03-27 19:36:32.809356
73	q4k6qpjhqo2g3kswbmt8v1h6t5a6	DJI_20260308110142_0038_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	11259904	Nhf4ytG7M8jhiOhWnNpUmg==	2026-03-27 19:36:32.998093
74	0l6vegw8idkqzhyheatr9f9ob93v	DJI_20260308110202_0039_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	11157504	hg9GvGgUoLYJcfg5Z50kkA==	2026-03-27 19:36:33.210547
75	yki794wt6c5k1uvs6uvc5lk48us8	DJI_20260308110234_0040_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	10682368	8zyrtK6hSmPRv1z8z7uJPg==	2026-03-27 19:36:33.451068
76	op5d53b7f0yyttsa13ntryrfr0f4	DJI_20260308110243_0041_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	11067392	RCG+SPScavaVjD0msyS60Q==	2026-03-27 19:36:33.889746
77	baxv8utaf0ss4pfkfnykbckc4ra3	DJI_20260308110251_0042_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	11808768	3Z4g8UiBu9nWt7oeFdXOBQ==	2026-03-27 19:36:34.092371
79	81la4qk6webwn9v7vdca1th8f0gu	DJI_20260308110308_0044_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12632064	2leHyFTe6Km7f2DcGshUrQ==	2026-03-27 19:36:34.691394
80	cp6szgv18bjxccynngnupd1q8azx	DJI_20260308110319_0045_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12398592	3HQAHFTUTP6b8pL0damjFg==	2026-03-27 19:36:35.063784
70	tutwboh1ie35ey18ocg0q95c1uax	DJI_20260308110020_0035_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	10002432	h8s4EUvbuZfAsr91zcaGlw==	2026-03-27 19:36:32.344774
71	jmpma63twvshamdzf6n6cs9jzmd0	DJI_20260308110043_0036_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	9891840	4zrKNN3JwxgBFWKTo95WRQ==	2026-03-27 19:36:32.566033
78	vf4f8zf76sc5mt0yxvnbv2blrpop	DJI_20260308110300_0043_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12210176	OwdxuC4JxVB5yhTIw/O3Lg==	2026-03-27 19:36:34.336968
81	zb74fty8g1fmldox6c6gn8e0cgn5	DJI_20260308110327_0046_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	12079104	j/5ppvaJXZEt4fKzcWkROw==	2026-03-27 19:36:35.418355
82	3beu7cwcv9dvdlosfiksx0hzkxs2	DJI_20260308110334_0047_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	11501568	xUnzAXb8hPhPyiyR9pkiUg==	2026-03-27 19:36:35.623783
83	14w8ve1ujpp4t5z41v2myileys38	DJI_20260308110342_0048_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	10838016	HOeBDhHIxPVx40yqksXufQ==	2026-03-27 19:36:35.989497
84	gnqtdyjh9oqajlbi8wf91n6wxji1	DJI_20260308110349_0049_D.JPG	image/jpeg	{"identified":true,"width":4096,"height":3072,"analyzed":true}	local	10440704	89E9dmsQ1UC6o2hj4AY6/Q==	2026-03-27 19:36:36.717855
\.


--
-- Data for Name: active_storage_variant_records; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.active_storage_variant_records (id, blob_id, variation_digest) FROM stdin;
\.


--
-- Data for Name: annotation_points; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.annotation_points (id, annotation_id, x, y, created_at, updated_at) FROM stdin;
1	1	707	99	2026-03-27 02:15:57.841353	2026-03-27 02:15:57.841353
2	1	702	82	2026-03-27 02:15:57.845569	2026-03-27 02:15:57.845569
3	1	722	76	2026-03-27 02:15:57.84764	2026-03-27 02:15:57.84764
4	1	771	39	2026-03-27 02:15:57.848906	2026-03-27 02:15:57.848906
5	1	787	47	2026-03-27 02:15:57.85041	2026-03-27 02:15:57.85041
6	1	674	22	2026-03-27 02:15:57.85202	2026-03-27 02:15:57.85202
7	1	671	46	2026-03-27 02:15:57.853239	2026-03-27 02:15:57.853239
8	1	676	133	2026-03-27 02:15:57.853939	2026-03-27 02:15:57.853939
9	1	793	183	2026-03-27 02:15:57.854719	2026-03-27 02:15:57.854719
10	1	699	247	2026-03-27 02:15:57.855543	2026-03-27 02:15:57.855543
11	1	1178	19	2026-03-27 02:15:57.856342	2026-03-27 02:15:57.856342
12	1	1177	59	2026-03-27 02:15:57.857179	2026-03-27 02:15:57.857179
13	1	1172	39	2026-03-27 02:15:57.857946	2026-03-27 02:15:57.857946
14	1	1217	46	2026-03-27 02:15:57.859352	2026-03-27 02:15:57.859352
15	1	1206	87	2026-03-27 02:15:57.860065	2026-03-27 02:15:57.860065
16	1	1199	122	2026-03-27 02:15:57.861002	2026-03-27 02:15:57.861002
17	1	1271	48	2026-03-27 02:15:57.861932	2026-03-27 02:15:57.861932
18	1	1283	72	2026-03-27 02:15:57.862939	2026-03-27 02:15:57.862939
19	1	1259	124	2026-03-27 02:15:57.863924	2026-03-27 02:15:57.863924
20	1	1289	182	2026-03-27 02:15:57.86474	2026-03-27 02:15:57.86474
21	1	1381	147	2026-03-27 02:15:57.865565	2026-03-27 02:15:57.865565
22	1	1356	41	2026-03-27 02:15:57.866353	2026-03-27 02:15:57.866353
23	1	1399	28	2026-03-27 02:15:57.867435	2026-03-27 02:15:57.867435
24	1	1429	34	2026-03-27 02:15:57.868337	2026-03-27 02:15:57.868337
25	1	1439	13	2026-03-27 02:15:57.869158	2026-03-27 02:15:57.869158
26	1	1388	82	2026-03-27 02:15:57.869885	2026-03-27 02:15:57.869885
27	1	1409	84	2026-03-27 02:15:57.871535	2026-03-27 02:15:57.871535
28	1	1413	187	2026-03-27 02:15:57.873634	2026-03-27 02:15:57.873634
29	1	1351	228	2026-03-27 02:15:57.875761	2026-03-27 02:15:57.875761
30	1	1351	248	2026-03-27 02:15:57.879562	2026-03-27 02:15:57.879562
31	1	1273	233	2026-03-27 02:15:57.882685	2026-03-27 02:15:57.882685
32	1	1293	341	2026-03-27 02:15:57.885891	2026-03-27 02:15:57.885891
33	1	1302	362	2026-03-27 02:15:57.888332	2026-03-27 02:15:57.888332
34	1	1316	378	2026-03-27 02:15:57.890197	2026-03-27 02:15:57.890197
35	1	1348	348	2026-03-27 02:15:57.891579	2026-03-27 02:15:57.891579
36	1	1357	379	2026-03-27 02:15:57.892668	2026-03-27 02:15:57.892668
37	1	1343	434	2026-03-27 02:15:57.893618	2026-03-27 02:15:57.893618
38	1	1348	459	2026-03-27 02:15:57.894406	2026-03-27 02:15:57.894406
39	1	1283	446	2026-03-27 02:15:57.895415	2026-03-27 02:15:57.895415
40	1	1261	426	2026-03-27 02:15:57.89625	2026-03-27 02:15:57.89625
41	1	1224	506	2026-03-27 02:15:57.897141	2026-03-27 02:15:57.897141
42	1	1249	527	2026-03-27 02:15:57.897949	2026-03-27 02:15:57.897949
43	1	1273	568	2026-03-27 02:15:57.898734	2026-03-27 02:15:57.898734
44	1	877	784	2026-03-27 02:15:57.900193	2026-03-27 02:15:57.900193
45	1	889	806	2026-03-27 02:15:57.902676	2026-03-27 02:15:57.902676
46	1	924	804	2026-03-27 02:15:57.904969	2026-03-27 02:15:57.904969
47	1	928	727	2026-03-27 02:15:57.907489	2026-03-27 02:15:57.907489
48	1	912	699	2026-03-27 02:15:57.908845	2026-03-27 02:15:57.908845
49	1	989	553	2026-03-27 02:15:57.910409	2026-03-27 02:15:57.910409
50	1	997	538	2026-03-27 02:15:57.911778	2026-03-27 02:15:57.911778
51	1	1081	516	2026-03-27 02:15:57.913155	2026-03-27 02:15:57.913155
52	1	1088	538	2026-03-27 02:15:57.914804	2026-03-27 02:15:57.914804
53	1	1111	544	2026-03-27 02:15:57.916146	2026-03-27 02:15:57.916146
54	1	1121	518	2026-03-27 02:15:57.918136	2026-03-27 02:15:57.918136
55	1	1091	492	2026-03-27 02:15:57.919179	2026-03-27 02:15:57.919179
56	1	1119	471	2026-03-27 02:15:57.921185	2026-03-27 02:15:57.921185
57	1	1092	449	2026-03-27 02:15:57.922736	2026-03-27 02:15:57.922736
58	1	1119	434	2026-03-27 02:15:57.92383	2026-03-27 02:15:57.92383
59	1	1043	423	2026-03-27 02:15:57.924788	2026-03-27 02:15:57.924788
60	1	1016	437	2026-03-27 02:15:57.925636	2026-03-27 02:15:57.925636
61	1	972	508	2026-03-27 02:15:57.926566	2026-03-27 02:15:57.926566
62	1	901	433	2026-03-27 02:15:57.927323	2026-03-27 02:15:57.927323
63	1	1317	541	2026-03-27 02:15:57.929087	2026-03-27 02:15:57.929087
64	1	1364	521	2026-03-27 02:15:57.930095	2026-03-27 02:15:57.930095
65	1	1371	498	2026-03-27 02:15:57.932161	2026-03-27 02:15:57.932161
66	1	1377	478	2026-03-27 02:15:57.933063	2026-03-27 02:15:57.933063
67	1	1411	541	2026-03-27 02:15:57.933852	2026-03-27 02:15:57.933852
68	1	1439	552	2026-03-27 02:15:57.935571	2026-03-27 02:15:57.935571
69	1	1369	582	2026-03-27 02:15:57.938997	2026-03-27 02:15:57.938997
70	1	1363	599	2026-03-27 02:15:57.941936	2026-03-27 02:15:57.941936
71	1	1373	618	2026-03-27 02:15:57.943856	2026-03-27 02:15:57.943856
72	1	1384	546	2026-03-27 02:15:57.945293	2026-03-27 02:15:57.945293
73	1	1381	667	2026-03-27 02:15:57.946285	2026-03-27 02:15:57.946285
74	1	1383	687	2026-03-27 02:15:57.947238	2026-03-27 02:15:57.947238
75	1	1439	718	2026-03-27 02:15:57.948104	2026-03-27 02:15:57.948104
76	1	1463	712	2026-03-27 02:15:57.949033	2026-03-27 02:15:57.949033
77	1	1346	741	2026-03-27 02:15:57.950004	2026-03-27 02:15:57.950004
78	1	1294	844	2026-03-27 02:15:57.95093	2026-03-27 02:15:57.95093
79	1	1311	863	2026-03-27 02:15:57.951864	2026-03-27 02:15:57.951864
80	1	1054	752	2026-03-27 02:15:57.952787	2026-03-27 02:15:57.952787
81	1	1069	771	2026-03-27 02:15:57.953758	2026-03-27 02:15:57.953758
82	1	1121	748	2026-03-27 02:15:57.955239	2026-03-27 02:15:57.955239
83	1	1116	777	2026-03-27 02:15:57.956194	2026-03-27 02:15:57.956194
84	1	1148	776	2026-03-27 02:15:57.957669	2026-03-27 02:15:57.957669
85	1	1154	733	2026-03-27 02:15:57.958575	2026-03-27 02:15:57.958575
86	1	1169	752	2026-03-27 02:15:57.959773	2026-03-27 02:15:57.959773
87	1	1126	664	2026-03-27 02:15:57.960973	2026-03-27 02:15:57.960973
88	1	943	963	2026-03-27 02:15:57.963666	2026-03-27 02:15:57.963666
89	1	933	914	2026-03-27 02:15:57.967007	2026-03-27 02:15:57.967007
90	1	904	907	2026-03-27 02:15:57.970352	2026-03-27 02:15:57.970352
91	1	912	883	2026-03-27 02:15:57.972228	2026-03-27 02:15:57.972228
92	1	1316	997	2026-03-27 02:15:57.973904	2026-03-27 02:15:57.973904
93	1	1328	1006	2026-03-27 02:15:57.976859	2026-03-27 02:15:57.976859
94	1	1351	1094	2026-03-27 02:15:57.979779	2026-03-27 02:15:57.979779
95	1	1344	1203	2026-03-27 02:15:57.982893	2026-03-27 02:15:57.982893
96	1	1423	1211	2026-03-27 02:15:57.984919	2026-03-27 02:15:57.984919
97	1	1378	1241	2026-03-27 02:15:57.986414	2026-03-27 02:15:57.986414
98	1	1412	1243	2026-03-27 02:15:57.987716	2026-03-27 02:15:57.987716
99	1	1247	1471	2026-03-27 02:15:57.989551	2026-03-27 02:15:57.989551
100	1	1481	313	2026-03-27 02:15:57.991129	2026-03-27 02:15:57.991129
101	1	1484	34	2026-03-27 02:15:57.992664	2026-03-27 02:15:57.992664
102	1	1502	49	2026-03-27 02:15:57.99439	2026-03-27 02:15:57.99439
103	1	1556	4	2026-03-27 02:15:57.996251	2026-03-27 02:15:57.996251
104	1	1537	78	2026-03-27 02:15:57.998446	2026-03-27 02:15:57.998446
105	1	1514	101	2026-03-27 02:15:58.00118	2026-03-27 02:15:58.00118
106	1	1597	71	2026-03-27 02:15:58.003571	2026-03-27 02:15:58.003571
107	1	1611	91	2026-03-27 02:15:58.005808	2026-03-27 02:15:58.005808
108	1	1697	41	2026-03-27 02:15:58.00843	2026-03-27 02:15:58.00843
109	1	1728	58	2026-03-27 02:15:58.010649	2026-03-27 02:15:58.010649
110	1	1718	78	2026-03-27 02:15:58.013168	2026-03-27 02:15:58.013168
111	1	1751	61	2026-03-27 02:15:58.016012	2026-03-27 02:15:58.016012
112	1	1766	21	2026-03-27 02:15:58.019556	2026-03-27 02:15:58.019556
113	1	1686	149	2026-03-27 02:15:58.023162	2026-03-27 02:15:58.023162
114	1	1678	137	2026-03-27 02:15:58.02576	2026-03-27 02:15:58.02576
115	1	1672	187	2026-03-27 02:15:58.02897	2026-03-27 02:15:58.02897
116	1	1642	217	2026-03-27 02:15:58.030729	2026-03-27 02:15:58.030729
117	1	1609	162	2026-03-27 02:15:58.03164	2026-03-27 02:15:58.03164
118	1	1608	243	2026-03-27 02:15:58.032509	2026-03-27 02:15:58.032509
119	1	1556	307	2026-03-27 02:15:58.034217	2026-03-27 02:15:58.034217
120	1	1566	342	2026-03-27 02:15:58.035841	2026-03-27 02:15:58.035841
121	1	1561	354	2026-03-27 02:15:58.036679	2026-03-27 02:15:58.036679
122	1	1592	351	2026-03-27 02:15:58.040174	2026-03-27 02:15:58.040174
123	1	1553	408	2026-03-27 02:15:58.043118	2026-03-27 02:15:58.043118
124	1	1579	426	2026-03-27 02:15:58.045584	2026-03-27 02:15:58.045584
125	1	1592	433	2026-03-27 02:15:58.047896	2026-03-27 02:15:58.047896
126	1	1499	624	2026-03-27 02:15:58.049732	2026-03-27 02:15:58.049732
127	1	1511	643	2026-03-27 02:15:58.051854	2026-03-27 02:15:58.051854
128	1	1533	659	2026-03-27 02:15:58.054448	2026-03-27 02:15:58.054448
129	1	1642	519	2026-03-27 02:15:58.058788	2026-03-27 02:15:58.058788
130	1	1679	536	2026-03-27 02:15:58.06113	2026-03-27 02:15:58.06113
131	1	1692	547	2026-03-27 02:15:58.062243	2026-03-27 02:15:58.062243
132	1	1687	444	2026-03-27 02:15:58.06571	2026-03-27 02:15:58.06571
133	1	1664	438	2026-03-27 02:15:58.06839	2026-03-27 02:15:58.06839
134	1	1663	412	2026-03-27 02:15:58.071011	2026-03-27 02:15:58.071011
135	1	1727	416	2026-03-27 02:15:58.073816	2026-03-27 02:15:58.073816
136	1	1489	999	2026-03-27 02:15:58.075785	2026-03-27 02:15:58.075785
137	1	1542	991	2026-03-27 02:15:58.07761	2026-03-27 02:15:58.07761
138	1	1559	1004	2026-03-27 02:15:58.07962	2026-03-27 02:15:58.07962
139	1	1606	1047	2026-03-27 02:15:58.081887	2026-03-27 02:15:58.081887
140	1	1608	1071	2026-03-27 02:15:58.083367	2026-03-27 02:15:58.083367
141	1	1624	1102	2026-03-27 02:15:58.084502	2026-03-27 02:15:58.084502
142	1	1637	1063	2026-03-27 02:15:58.085645	2026-03-27 02:15:58.085645
143	1	1632	1164	2026-03-27 02:15:58.087742	2026-03-27 02:15:58.087742
144	1	1571	1209	2026-03-27 02:15:58.090724	2026-03-27 02:15:58.090724
145	1	1773	1466	2026-03-27 02:15:58.094833	2026-03-27 02:15:58.094833
146	1	1808	1447	2026-03-27 02:15:58.097297	2026-03-27 02:15:58.097297
147	1	1901	1331	2026-03-27 02:15:58.098664	2026-03-27 02:15:58.098664
148	1	1887	1317	2026-03-27 02:15:58.100219	2026-03-27 02:15:58.100219
149	1	1952	1354	2026-03-27 02:15:58.101922	2026-03-27 02:15:58.101922
150	1	1958	1143	2026-03-27 02:15:58.103395	2026-03-27 02:15:58.103395
151	1	1992	1142	2026-03-27 02:15:58.104601	2026-03-27 02:15:58.104601
152	1	1941	1138	2026-03-27 02:15:58.1066	2026-03-27 02:15:58.1066
153	1	1967	1114	2026-03-27 02:15:58.108193	2026-03-27 02:15:58.108193
154	1	1914	1129	2026-03-27 02:15:58.10917	2026-03-27 02:15:58.10917
155	1	1778	1143	2026-03-27 02:15:58.110184	2026-03-27 02:15:58.110184
156	1	1758	1133	2026-03-27 02:15:58.111283	2026-03-27 02:15:58.111283
157	1	1719	1131	2026-03-27 02:15:58.112878	2026-03-27 02:15:58.112878
158	1	1814	1072	2026-03-27 02:15:58.114517	2026-03-27 02:15:58.114517
159	1	1814	1111	2026-03-27 02:15:58.11725	2026-03-27 02:15:58.11725
160	1	1874	1056	2026-03-27 02:15:58.120057	2026-03-27 02:15:58.120057
161	1	1844	1067	2026-03-27 02:15:58.122422	2026-03-27 02:15:58.122422
162	1	1897	1008	2026-03-27 02:15:58.124411	2026-03-27 02:15:58.124411
163	1	1848	961	2026-03-27 02:15:58.126385	2026-03-27 02:15:58.126385
164	1	1823	931	2026-03-27 02:15:58.127632	2026-03-27 02:15:58.127632
165	1	1801	928	2026-03-27 02:15:58.129351	2026-03-27 02:15:58.129351
166	1	1781	908	2026-03-27 02:15:58.130518	2026-03-27 02:15:58.130518
167	1	1733	919	2026-03-27 02:15:58.131561	2026-03-27 02:15:58.131561
168	1	1718	911	2026-03-27 02:15:58.132592	2026-03-27 02:15:58.132592
169	1	1889	974	2026-03-27 02:15:58.13341	2026-03-27 02:15:58.13341
170	1	1897	951	2026-03-27 02:15:58.13419	2026-03-27 02:15:58.13419
171	1	1892	1409	2026-03-27 02:15:58.13505	2026-03-27 02:15:58.13505
172	1	1522	728	2026-03-27 02:15:58.136045	2026-03-27 02:15:58.136045
173	1	1534	742	2026-03-27 02:15:58.137071	2026-03-27 02:15:58.137071
174	1	1641	724	2026-03-27 02:15:58.137993	2026-03-27 02:15:58.137993
175	1	1664	733	2026-03-27 02:15:58.138887	2026-03-27 02:15:58.138887
176	1	1709	797	2026-03-27 02:15:58.139892	2026-03-27 02:15:58.139892
177	1	1752	811	2026-03-27 02:15:58.140858	2026-03-27 02:15:58.140858
178	1	1774	848	2026-03-27 02:15:58.141809	2026-03-27 02:15:58.141809
179	1	1781	786	2026-03-27 02:15:58.142856	2026-03-27 02:15:58.142856
180	1	1772	753	2026-03-27 02:15:58.143737	2026-03-27 02:15:58.143737
181	1	1876	803	2026-03-27 02:15:58.144661	2026-03-27 02:15:58.144661
182	1	1884	896	2026-03-27 02:15:58.145671	2026-03-27 02:15:58.145671
183	1	1774	721	2026-03-27 02:15:58.146658	2026-03-27 02:15:58.146658
184	1	1767	679	2026-03-27 02:15:58.147611	2026-03-27 02:15:58.147611
185	1	1743	662	2026-03-27 02:15:58.148504	2026-03-27 02:15:58.148504
186	1	1773	609	2026-03-27 02:15:58.149266	2026-03-27 02:15:58.149266
187	1	1772	579	2026-03-27 02:15:58.150047	2026-03-27 02:15:58.150047
188	1	1738	601	2026-03-27 02:15:58.150885	2026-03-27 02:15:58.150885
189	1	1726	581	2026-03-27 02:15:58.152007	2026-03-27 02:15:58.152007
190	1	1769	533	2026-03-27 02:15:58.152988	2026-03-27 02:15:58.152988
191	1	1742	533	2026-03-27 02:15:58.154164	2026-03-27 02:15:58.154164
192	1	1883	596	2026-03-27 02:15:58.155436	2026-03-27 02:15:58.155436
193	1	1888	628	2026-03-27 02:15:58.157165	2026-03-27 02:15:58.157165
194	1	1888	667	2026-03-27 02:15:58.159643	2026-03-27 02:15:58.159643
195	1	1934	696	2026-03-27 02:15:58.162051	2026-03-27 02:15:58.162051
196	1	1966	691	2026-03-27 02:15:58.164317	2026-03-27 02:15:58.164317
197	1	1966	784	2026-03-27 02:15:58.166288	2026-03-27 02:15:58.166288
198	1	1904	767	2026-03-27 02:15:58.169253	2026-03-27 02:15:58.169253
199	1	1887	754	2026-03-27 02:15:58.1721	2026-03-27 02:15:58.1721
200	1	2021	847	2026-03-27 02:15:58.174434	2026-03-27 02:15:58.174434
201	1	1976	518	2026-03-27 02:15:58.175711	2026-03-27 02:15:58.175711
202	1	1886	486	2026-03-27 02:15:58.176747	2026-03-27 02:15:58.176747
203	1	1876	467	2026-03-27 02:15:58.177861	2026-03-27 02:15:58.177861
204	1	1781	497	2026-03-27 02:15:58.179117	2026-03-27 02:15:58.179117
205	1	1771	469	2026-03-27 02:15:58.180244	2026-03-27 02:15:58.180244
206	1	1767	441	2026-03-27 02:15:58.181195	2026-03-27 02:15:58.181195
207	1	1762	413	2026-03-27 02:15:58.182529	2026-03-27 02:15:58.182529
208	1	1764	353	2026-03-27 02:15:58.183852	2026-03-27 02:15:58.183852
209	1	1768	341	2026-03-27 02:15:58.185151	2026-03-27 02:15:58.185151
210	1	1733	339	2026-03-27 02:15:58.186294	2026-03-27 02:15:58.186294
211	1	1733	316	2026-03-27 02:15:58.187543	2026-03-27 02:15:58.187543
212	1	1701	234	2026-03-27 02:15:58.188721	2026-03-27 02:15:58.188721
213	1	1676	297	2026-03-27 02:15:58.189815	2026-03-27 02:15:58.189815
214	1	1708	293	2026-03-27 02:15:58.191202	2026-03-27 02:15:58.191202
215	1	1703	317	2026-03-27 02:15:58.192448	2026-03-27 02:15:58.192448
216	1	1729	256	2026-03-27 02:15:58.193552	2026-03-27 02:15:58.193552
217	1	1741	269	2026-03-27 02:15:58.194777	2026-03-27 02:15:58.194777
218	1	1763	263	2026-03-27 02:15:58.195995	2026-03-27 02:15:58.195995
219	1	1769	283	2026-03-27 02:15:58.197233	2026-03-27 02:15:58.197233
220	1	1772	306	2026-03-27 02:15:58.198272	2026-03-27 02:15:58.198272
221	1	1758	224	2026-03-27 02:15:58.199359	2026-03-27 02:15:58.199359
222	1	1733	188	2026-03-27 02:15:58.200551	2026-03-27 02:15:58.200551
223	1	1762	168	2026-03-27 02:15:58.201447	2026-03-27 02:15:58.201447
224	1	1766	201	2026-03-27 02:15:58.202297	2026-03-27 02:15:58.202297
225	1	1738	161	2026-03-27 02:15:58.203185	2026-03-27 02:15:58.203185
226	1	1763	141	2026-03-27 02:15:58.204125	2026-03-27 02:15:58.204125
227	1	1768	109	2026-03-27 02:15:58.204866	2026-03-27 02:15:58.204866
228	1	1764	91	2026-03-27 02:15:58.205674	2026-03-27 02:15:58.205674
229	1	1871	27	2026-03-27 02:15:58.206496	2026-03-27 02:15:58.206496
230	1	1874	59	2026-03-27 02:15:58.207325	2026-03-27 02:15:58.207325
231	1	1872	83	2026-03-27 02:15:58.208179	2026-03-27 02:15:58.208179
232	1	1891	88	2026-03-27 02:15:58.209113	2026-03-27 02:15:58.209113
233	1	1884	106	2026-03-27 02:15:58.21012	2026-03-27 02:15:58.21012
234	1	1877	121	2026-03-27 02:15:58.210853	2026-03-27 02:15:58.210853
235	1	1869	158	2026-03-27 02:15:58.211937	2026-03-27 02:15:58.211937
236	1	1874	183	2026-03-27 02:15:58.21321	2026-03-27 02:15:58.21321
237	1	1919	29	2026-03-27 02:15:58.214331	2026-03-27 02:15:58.214331
238	1	1989	47	2026-03-27 02:15:58.216108	2026-03-27 02:15:58.216108
239	1	1977	42	2026-03-27 02:15:58.217754	2026-03-27 02:15:58.217754
240	1	2034	31	2026-03-27 02:15:58.219777	2026-03-27 02:15:58.219777
241	1	1972	214	2026-03-27 02:15:58.221128	2026-03-27 02:15:58.221128
242	1	1938	233	2026-03-27 02:15:58.222242	2026-03-27 02:15:58.222242
243	1	1872	284	2026-03-27 02:15:58.223305	2026-03-27 02:15:58.223305
244	1	1877	313	2026-03-27 02:15:58.224789	2026-03-27 02:15:58.224789
245	1	1881	333	2026-03-27 02:15:58.225928	2026-03-27 02:15:58.225928
246	1	1878	373	2026-03-27 02:15:58.226909	2026-03-27 02:15:58.226909
247	1	1878	388	2026-03-27 02:15:58.227807	2026-03-27 02:15:58.227807
248	1	1879	426	2026-03-27 02:15:58.228694	2026-03-27 02:15:58.228694
249	1	1949	401	2026-03-27 02:15:58.229862	2026-03-27 02:15:58.229862
250	1	1934	368	2026-03-27 02:15:58.230696	2026-03-27 02:15:58.230696
251	1	1957	339	2026-03-27 02:15:58.231507	2026-03-27 02:15:58.231507
252	1	1941	326	2026-03-27 02:15:58.232259	2026-03-27 02:15:58.232259
253	1	1979	261	2026-03-27 02:15:58.233008	2026-03-27 02:15:58.233008
254	1	2019	269	2026-03-27 02:15:58.233789	2026-03-27 02:15:58.233789
255	1	2019	301	2026-03-27 02:15:58.234585	2026-03-27 02:15:58.234585
256	1	1994	347	2026-03-27 02:15:58.235352	2026-03-27 02:15:58.235352
257	1	1997	372	2026-03-27 02:15:58.236264	2026-03-27 02:15:58.236264
258	1	1984	436	2026-03-27 02:15:58.237365	2026-03-27 02:15:58.237365
259	1	1959	433	2026-03-27 02:15:58.238413	2026-03-27 02:15:58.238413
260	1	1923	463	2026-03-27 02:15:58.240225	2026-03-27 02:15:58.240225
261	1	1911	497	2026-03-27 02:15:58.241442	2026-03-27 02:15:58.241442
262	1	1886	557	2026-03-27 02:15:58.242583	2026-03-27 02:15:58.242583
263	1	1871	529	2026-03-27 02:15:58.243707	2026-03-27 02:15:58.243707
264	1	1973	466	2026-03-27 02:15:58.244627	2026-03-27 02:15:58.244627
265	1	2014	373	2026-03-27 02:15:58.246284	2026-03-27 02:15:58.246284
266	1	1887	862	2026-03-27 02:15:58.248493	2026-03-27 02:15:58.248493
267	1	1891	842	2026-03-27 02:15:58.25134	2026-03-27 02:15:58.25134
268	1	1297	96	2026-03-27 02:15:58.254098	2026-03-27 02:15:58.254098
269	1	772	222	2026-03-27 02:15:58.255701	2026-03-27 02:15:58.255701
270	1	1314	12	2026-03-27 02:15:58.256689	2026-03-27 02:15:58.256689
271	1	1326	33	2026-03-27 02:15:58.258002	2026-03-27 02:15:58.258002
272	1	2006	183	2026-03-27 02:15:58.258974	2026-03-27 02:15:58.258974
273	1	2046	137	2026-03-27 02:15:58.260494	2026-03-27 02:15:58.260494
274	1	2044	91	2026-03-27 02:15:58.261776	2026-03-27 02:15:58.261776
275	1	1701	1049	2026-03-27 02:15:58.262734	2026-03-27 02:15:58.262734
276	1	1382	1216	2026-03-27 02:15:58.264249	2026-03-27 02:15:58.264249
277	1	1878	232	2026-03-27 02:15:58.265592	2026-03-27 02:15:58.265592
278	2	299	1294	2026-03-27 13:20:01.586588	2026-03-27 13:20:01.586588
279	2	296	1255	2026-03-27 13:20:01.58917	2026-03-27 13:20:01.58917
280	2	297	1221	2026-03-27 13:20:01.5914	2026-03-27 13:20:01.5914
281	2	395	1263	2026-03-27 13:20:01.593089	2026-03-27 13:20:01.593089
282	2	453	1212	2026-03-27 13:20:01.595793	2026-03-27 13:20:01.595793
283	2	298	1104	2026-03-27 13:20:01.597129	2026-03-27 13:20:01.597129
284	2	298	1089	2026-03-27 13:20:01.598117	2026-03-27 13:20:01.598117
285	2	392	1059	2026-03-27 13:20:01.598985	2026-03-27 13:20:01.598985
286	2	420	995	2026-03-27 13:20:01.600507	2026-03-27 13:20:01.600507
287	2	453	994	2026-03-27 13:20:01.601657	2026-03-27 13:20:01.601657
288	2	454	1021	2026-03-27 13:20:01.602737	2026-03-27 13:20:01.602737
289	2	274	932	2026-03-27 13:20:01.603735	2026-03-27 13:20:01.603735
290	2	294	1004	2026-03-27 13:20:01.604748	2026-03-27 13:20:01.604748
291	2	274	887	2026-03-27 13:20:01.609309	2026-03-27 13:20:01.609309
292	2	358	877	2026-03-27 13:20:01.61272	2026-03-27 13:20:01.61272
293	2	430	810	2026-03-27 13:20:01.614322	2026-03-27 13:20:01.614322
294	2	585	868	2026-03-27 13:20:01.615385	2026-03-27 13:20:01.615385
295	2	629	849	2026-03-27 13:20:01.616218	2026-03-27 13:20:01.616218
296	2	624	779	2026-03-27 13:20:01.617234	2026-03-27 13:20:01.617234
297	2	667	801	2026-03-27 13:20:01.618012	2026-03-27 13:20:01.618012
298	2	681	747	2026-03-27 13:20:01.618914	2026-03-27 13:20:01.618914
299	2	697	726	2026-03-27 13:20:01.619775	2026-03-27 13:20:01.619775
300	2	705	864	2026-03-27 13:20:01.620682	2026-03-27 13:20:01.620682
301	2	754	852	2026-03-27 13:20:01.621584	2026-03-27 13:20:01.621584
302	2	734	959	2026-03-27 13:20:01.62282	2026-03-27 13:20:01.62282
303	2	666	919	2026-03-27 13:20:01.623934	2026-03-27 13:20:01.623934
304	2	583	1006	2026-03-27 13:20:01.624993	2026-03-27 13:20:01.624993
305	2	573	1043	2026-03-27 13:20:01.626103	2026-03-27 13:20:01.626103
306	2	597	1199	2026-03-27 13:20:01.627544	2026-03-27 13:20:01.627544
307	2	74	1429	2026-03-27 13:20:01.628771	2026-03-27 13:20:01.628771
308	2	83	1459	2026-03-27 13:20:01.631017	2026-03-27 13:20:01.631017
309	2	382	1442	2026-03-27 13:20:01.633689	2026-03-27 13:20:01.633689
310	2	410	1460	2026-03-27 13:20:01.637141	2026-03-27 13:20:01.637141
311	2	435	1408	2026-03-27 13:20:01.640208	2026-03-27 13:20:01.640208
312	2	410	1385	2026-03-27 13:20:01.642512	2026-03-27 13:20:01.642512
313	2	430	1373	2026-03-27 13:20:01.644266	2026-03-27 13:20:01.644266
314	2	465	1357	2026-03-27 13:20:01.645997	2026-03-27 13:20:01.645997
315	2	493	1346	2026-03-27 13:20:01.647805	2026-03-27 13:20:01.647805
316	2	484	1368	2026-03-27 13:20:01.649237	2026-03-27 13:20:01.649237
317	2	281	1477	2026-03-27 13:20:01.651735	2026-03-27 13:20:01.651735
318	2	694	1328	2026-03-27 13:20:01.653886	2026-03-27 13:20:01.653886
319	2	689	1289	2026-03-27 13:20:01.655528	2026-03-27 13:20:01.655528
320	2	732	1288	2026-03-27 13:20:01.65819	2026-03-27 13:20:01.65819
321	2	723	1269	2026-03-27 13:20:01.66012	2026-03-27 13:20:01.66012
322	2	784	1253	2026-03-27 13:20:01.662802	2026-03-27 13:20:01.662802
323	2	800	1240	2026-03-27 13:20:01.664665	2026-03-27 13:20:01.664665
324	2	802	1280	2026-03-27 13:20:01.665716	2026-03-27 13:20:01.665716
325	2	788	1204	2026-03-27 13:20:01.666715	2026-03-27 13:20:01.666715
326	2	846	1189	2026-03-27 13:20:01.668064	2026-03-27 13:20:01.668064
327	2	883	1190	2026-03-27 13:20:01.669402	2026-03-27 13:20:01.669402
328	2	910	1180	2026-03-27 13:20:01.670755	2026-03-27 13:20:01.670755
329	2	923	1173	2026-03-27 13:20:01.675435	2026-03-27 13:20:01.675435
330	2	916	1149	2026-03-27 13:20:01.678875	2026-03-27 13:20:01.678875
331	2	860	1150	2026-03-27 13:20:01.683918	2026-03-27 13:20:01.683918
332	2	847	1124	2026-03-27 13:20:01.689052	2026-03-27 13:20:01.689052
333	2	812	1094	2026-03-27 13:20:01.691975	2026-03-27 13:20:01.691975
334	2	704	1093	2026-03-27 13:20:01.696444	2026-03-27 13:20:01.696444
335	2	684	1071	2026-03-27 13:20:01.70007	2026-03-27 13:20:01.70007
336	2	654	1038	2026-03-27 13:20:01.702824	2026-03-27 13:20:01.702824
337	2	728	983	2026-03-27 13:20:01.705138	2026-03-27 13:20:01.705138
338	2	752	980	2026-03-27 13:20:01.706674	2026-03-27 13:20:01.706674
339	2	815	980	2026-03-27 13:20:01.70812	2026-03-27 13:20:01.70812
340	2	821	950	2026-03-27 13:20:01.710374	2026-03-27 13:20:01.710374
341	2	832	931	2026-03-27 13:20:01.712572	2026-03-27 13:20:01.712572
342	2	825	915	2026-03-27 13:20:01.715441	2026-03-27 13:20:01.715441
343	2	853	929	2026-03-27 13:20:01.71864	2026-03-27 13:20:01.71864
344	2	838	886	2026-03-27 13:20:01.720373	2026-03-27 13:20:01.720373
345	2	802	831	2026-03-27 13:20:01.723034	2026-03-27 13:20:01.723034
346	2	816	807	2026-03-27 13:20:01.727363	2026-03-27 13:20:01.727363
347	2	792	765	2026-03-27 13:20:01.729432	2026-03-27 13:20:01.729432
348	2	884	723	2026-03-27 13:20:01.73153	2026-03-27 13:20:01.73153
349	2	894	713	2026-03-27 13:20:01.733795	2026-03-27 13:20:01.733795
350	2	900	773	2026-03-27 13:20:01.735682	2026-03-27 13:20:01.735682
351	2	883	798	2026-03-27 13:20:01.742758	2026-03-27 13:20:01.742758
352	2	875	838	2026-03-27 13:20:01.748351	2026-03-27 13:20:01.748351
353	2	857	863	2026-03-27 13:20:01.752523	2026-03-27 13:20:01.752523
354	2	881	868	2026-03-27 13:20:01.756307	2026-03-27 13:20:01.756307
355	2	816	868	2026-03-27 13:20:01.758939	2026-03-27 13:20:01.758939
356	2	942	832	2026-03-27 13:20:01.761615	2026-03-27 13:20:01.761615
357	2	922	826	2026-03-27 13:20:01.763642	2026-03-27 13:20:01.763642
358	2	971	799	2026-03-27 13:20:01.767571	2026-03-27 13:20:01.767571
359	2	994	748	2026-03-27 13:20:01.76935	2026-03-27 13:20:01.76935
360	2	1027	733	2026-03-27 13:20:01.772644	2026-03-27 13:20:01.772644
361	2	994	685	2026-03-27 13:20:01.776327	2026-03-27 13:20:01.776327
362	2	1020	669	2026-03-27 13:20:01.784048	2026-03-27 13:20:01.784048
363	2	973	645	2026-03-27 13:20:01.788931	2026-03-27 13:20:01.788931
364	2	892	1094	2026-03-27 13:20:01.793231	2026-03-27 13:20:01.793231
365	2	932	1094	2026-03-27 13:20:01.795437	2026-03-27 13:20:01.795437
366	2	973	1115	2026-03-27 13:20:01.797533	2026-03-27 13:20:01.797533
367	2	980	1136	2026-03-27 13:20:01.801431	2026-03-27 13:20:01.801431
368	2	952	1154	2026-03-27 13:20:01.80537	2026-03-27 13:20:01.80537
369	2	982	1169	2026-03-27 13:20:01.807997	2026-03-27 13:20:01.807997
370	2	997	1097	2026-03-27 13:20:01.809716	2026-03-27 13:20:01.809716
371	2	938	1072	2026-03-27 13:20:01.81171	2026-03-27 13:20:01.81171
372	2	946	1052	2026-03-27 13:20:01.814742	2026-03-27 13:20:01.814742
373	2	914	1025	2026-03-27 13:20:01.818835	2026-03-27 13:20:01.818835
374	2	906	1051	2026-03-27 13:20:01.822041	2026-03-27 13:20:01.822041
375	2	895	1043	2026-03-27 13:20:01.82392	2026-03-27 13:20:01.82392
376	2	877	1021	2026-03-27 13:20:01.825547	2026-03-27 13:20:01.825547
377	2	864	994	2026-03-27 13:20:01.827294	2026-03-27 13:20:01.827294
378	2	873	945	2026-03-27 13:20:01.830049	2026-03-27 13:20:01.830049
379	2	884	956	2026-03-27 13:20:01.833195	2026-03-27 13:20:01.833195
380	2	913	930	2026-03-27 13:20:01.835448	2026-03-27 13:20:01.835448
381	2	866	908	2026-03-27 13:20:01.83834	2026-03-27 13:20:01.83834
382	2	991	920	2026-03-27 13:20:01.8407	2026-03-27 13:20:01.8407
383	2	971	893	2026-03-27 13:20:01.842425	2026-03-27 13:20:01.842425
384	2	932	875	2026-03-27 13:20:01.844	2026-03-27 13:20:01.844
385	2	973	874	2026-03-27 13:20:01.846061	2026-03-27 13:20:01.846061
386	2	930	892	2026-03-27 13:20:01.848341	2026-03-27 13:20:01.848341
387	2	987	858	2026-03-27 13:20:01.853012	2026-03-27 13:20:01.853012
388	2	1008	840	2026-03-27 13:20:01.854999	2026-03-27 13:20:01.854999
389	2	1012	872	2026-03-27 13:20:01.856234	2026-03-27 13:20:01.856234
390	2	1057	839	2026-03-27 13:20:01.857184	2026-03-27 13:20:01.857184
391	2	1067	814	2026-03-27 13:20:01.858374	2026-03-27 13:20:01.858374
392	2	1106	774	2026-03-27 13:20:01.859845	2026-03-27 13:20:01.859845
393	2	1088	725	2026-03-27 13:20:01.861768	2026-03-27 13:20:01.861768
394	2	1063	713	2026-03-27 13:20:01.86306	2026-03-27 13:20:01.86306
395	2	689	1497	2026-03-27 13:20:01.864078	2026-03-27 13:20:01.864078
396	2	728	1494	2026-03-27 13:20:01.865202	2026-03-27 13:20:01.865202
397	2	670	1483	2026-03-27 13:20:01.866564	2026-03-27 13:20:01.866564
398	2	1071	590	2026-03-27 13:20:01.867856	2026-03-27 13:20:01.867856
399	2	1007	606	2026-03-27 13:20:01.869443	2026-03-27 13:20:01.869443
400	2	941	656	2026-03-27 13:20:01.871719	2026-03-27 13:20:01.871719
401	2	1150	582	2026-03-27 13:20:01.873058	2026-03-27 13:20:01.873058
402	2	1079	570	2026-03-27 13:20:01.87437	2026-03-27 13:20:01.87437
403	2	1099	569	2026-03-27 13:20:01.879569	2026-03-27 13:20:01.879569
404	2	1256	530	2026-03-27 13:20:01.882593	2026-03-27 13:20:01.882593
405	2	1238	484	2026-03-27 13:20:01.884561	2026-03-27 13:20:01.884561
406	2	1297	490	2026-03-27 13:20:01.88748	2026-03-27 13:20:01.88748
407	2	1305	529	2026-03-27 13:20:01.89357	2026-03-27 13:20:01.89357
408	2	1337	466	2026-03-27 13:20:01.896004	2026-03-27 13:20:01.896004
409	2	1334	491	2026-03-27 13:20:01.90462	2026-03-27 13:20:01.90462
410	2	1308	551	2026-03-27 13:20:01.908203	2026-03-27 13:20:01.908203
411	2	1334	557	2026-03-27 13:20:01.912045	2026-03-27 13:20:01.912045
412	2	1236	609	2026-03-27 13:20:01.920015	2026-03-27 13:20:01.920015
413	2	1254	608	2026-03-27 13:20:01.922332	2026-03-27 13:20:01.922332
414	2	1225	627	2026-03-27 13:20:01.924164	2026-03-27 13:20:01.924164
415	2	1239	650	2026-03-27 13:20:01.927608	2026-03-27 13:20:01.927608
416	2	1214	654	2026-03-27 13:20:01.931087	2026-03-27 13:20:01.931087
417	2	1281	623	2026-03-27 13:20:01.93385	2026-03-27 13:20:01.93385
418	2	1315	611	2026-03-27 13:20:01.936025	2026-03-27 13:20:01.936025
419	2	1329	620	2026-03-27 13:20:01.938782	2026-03-27 13:20:01.938782
420	2	1358	606	2026-03-27 13:20:01.940795	2026-03-27 13:20:01.940795
421	2	1379	600	2026-03-27 13:20:01.942747	2026-03-27 13:20:01.942747
422	2	1394	591	2026-03-27 13:20:01.945208	2026-03-27 13:20:01.945208
423	2	1422	576	2026-03-27 13:20:01.947018	2026-03-27 13:20:01.947018
424	2	1443	557	2026-03-27 13:20:01.948651	2026-03-27 13:20:01.948651
425	2	1460	546	2026-03-27 13:20:01.950401	2026-03-27 13:20:01.950401
426	2	1430	523	2026-03-27 13:20:01.952541	2026-03-27 13:20:01.952541
427	2	1414	534	2026-03-27 13:20:01.954322	2026-03-27 13:20:01.954322
428	2	1117	609	2026-03-27 13:20:01.956427	2026-03-27 13:20:01.956427
429	2	1138	624	2026-03-27 13:20:01.958994	2026-03-27 13:20:01.958994
430	2	1114	841	2026-03-27 13:20:01.961654	2026-03-27 13:20:01.961654
431	2	1103	889	2026-03-27 13:20:01.963743	2026-03-27 13:20:01.963743
432	2	1056	975	2026-03-27 13:20:01.965416	2026-03-27 13:20:01.965416
433	2	1017	974	2026-03-27 13:20:01.966378	2026-03-27 13:20:01.966378
434	2	1058	1072	2026-03-27 13:20:01.967236	2026-03-27 13:20:01.967236
435	2	1060	1097	2026-03-27 13:20:01.968088	2026-03-27 13:20:01.968088
436	2	1082	1106	2026-03-27 13:20:01.968849	2026-03-27 13:20:01.968849
437	2	1141	1095	2026-03-27 13:20:01.970031	2026-03-27 13:20:01.970031
438	2	1030	1152	2026-03-27 13:20:01.970994	2026-03-27 13:20:01.970994
439	2	1074	1221	2026-03-27 13:20:01.972661	2026-03-27 13:20:01.972661
440	2	1067	1236	2026-03-27 13:20:01.974144	2026-03-27 13:20:01.974144
441	2	1196	1188	2026-03-27 13:20:01.975372	2026-03-27 13:20:01.975372
442	2	1184	1267	2026-03-27 13:20:01.977969	2026-03-27 13:20:01.977969
443	2	1194	1289	2026-03-27 13:20:01.980242	2026-03-27 13:20:01.980242
444	2	1250	1221	2026-03-27 13:20:01.981914	2026-03-27 13:20:01.981914
445	2	1259	1243	2026-03-27 13:20:01.983326	2026-03-27 13:20:01.983326
446	2	1246	1312	2026-03-27 13:20:01.98598	2026-03-27 13:20:01.98598
447	2	1250	1337	2026-03-27 13:20:01.987341	2026-03-27 13:20:01.987341
448	2	1266	1357	2026-03-27 13:20:01.988753	2026-03-27 13:20:01.988753
449	2	1248	1384	2026-03-27 13:20:01.989948	2026-03-27 13:20:01.989948
450	2	1196	1400	2026-03-27 13:20:01.991403	2026-03-27 13:20:01.991403
451	2	1197	1417	2026-03-27 13:20:01.99355	2026-03-27 13:20:01.99355
452	2	1218	1443	2026-03-27 13:20:01.995184	2026-03-27 13:20:01.995184
453	2	1219	1455	2026-03-27 13:20:01.996985	2026-03-27 13:20:01.996985
454	2	1240	1519	2026-03-27 13:20:02.00183	2026-03-27 13:20:02.00183
455	2	1257	1463	2026-03-27 13:20:02.005407	2026-03-27 13:20:02.005407
456	2	1271	1484	2026-03-27 13:20:02.008878	2026-03-27 13:20:02.008878
457	2	1301	1494	2026-03-27 13:20:02.010867	2026-03-27 13:20:02.010867
458	2	1328	1490	2026-03-27 13:20:02.01306	2026-03-27 13:20:02.01306
459	2	1354	1497	2026-03-27 13:20:02.014711	2026-03-27 13:20:02.014711
460	2	1378	1418	2026-03-27 13:20:02.016451	2026-03-27 13:20:02.016451
461	2	1326	1429	2026-03-27 13:20:02.019205	2026-03-27 13:20:02.019205
462	2	1336	1454	2026-03-27 13:20:02.022295	2026-03-27 13:20:02.022295
463	2	1391	1424	2026-03-27 13:20:02.024213	2026-03-27 13:20:02.024213
464	2	1433	1411	2026-03-27 13:20:02.025332	2026-03-27 13:20:02.025332
465	2	1397	1499	2026-03-27 13:20:02.026167	2026-03-27 13:20:02.026167
466	2	1475	1498	2026-03-27 13:20:02.027148	2026-03-27 13:20:02.027148
467	2	1517	1442	2026-03-27 13:20:02.02799	2026-03-27 13:20:02.02799
\.


--
-- Data for Name: annotations; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.annotations (id, image_id, user_id, submitted_at, created_at, updated_at) FROM stdin;
1	7	7	2026-03-27 02:15:57.731816	2026-03-27 02:15:57.836869	2026-03-27 02:15:57.836869
2	5	7	2026-03-27 13:20:01.482109	2026-03-27 13:20:01.582056	2026-03-27 13:20:01.582056
\.


--
-- Data for Name: app_settings; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.app_settings (id, key, value, created_at, updated_at) FROM stdin;
1	task_value_per_head_cents	7	2026-03-27 01:46:14.744868	2026-03-27 01:46:14.744868
2	task_expiration_hours	48	2026-03-27 01:46:14.751943	2026-03-27 01:46:14.751943
5	zenith_tolerance_degrees	5	2026-03-27 01:46:14.772394	2026-03-27 01:46:14.772394
4	min_payment_reais	200	2026-03-27 01:46:14.761696	2026-03-27 01:46:22.017319
3	budget_limit_reais	5000	2026-03-27 01:46:14.756175	2026-03-27 18:54:20.128984
\.


--
-- Data for Name: ar_internal_metadata; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.ar_internal_metadata (key, value, created_at, updated_at) FROM stdin;
environment	production	2026-03-26 13:40:51.937034	2026-03-26 13:40:51.93704
schema_sha1	15bb0144e0fdb5a794c2b9501fa91078105b2e29	2026-03-26 13:40:51.945131	2026-03-26 13:40:51.945136
\.


--
-- Data for Name: assignments; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.assignments (id, user_id, image_id, status, expires_at, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: datasets; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.datasets (id, name, created_by_id, tiles_count, points_count, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: drones; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.drones (id, modelo, lente, fov_diag_deg, aspect_ratio, created_at, updated_at) FROM stdin;
1	air3s	wide	84.00	4:3	2026-03-27 19:42:00.626767	2026-03-27 19:42:00.626767
\.


--
-- Data for Name: evento_mosaic_piece_head_counts; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.evento_mosaic_piece_head_counts (id, evento_id, pasta_nome, row_index, col_index, estimated_heads, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: evento_pasta_head_estimates; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.evento_pasta_head_estimates (id, evento_id, pasta_nome, estimated_heads, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: eventos; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.eventos (id, nome, categoria, created_at, updated_at, cidade, local, data, drone_id) FROM stdin;
1	Ato Sem Liberdade Não Há Independência	0	2026-03-26 21:30:29.487218	2026-03-26 21:40:31.838343	Belem	Av. Nazaré	2025-09-07	\N
2	Ato Reaja Brasil	0	2026-03-26 22:03:01.15774	2026-03-26 22:03:26.124383	Recife	Av. Boa Viagem	2025-09-07	\N
3	Ato a favor da Anistia	0	2026-03-27 01:06:27.910594	2026-03-27 01:06:28.228041	Brasília	Ciclovia S1 Oeste	2025-05-07	\N
4	Caminhada pela Liberdade	0	2026-03-27 01:18:19.270656	2026-03-27 01:18:19.549307	Brasília	Praça do Cruzeiro	2026-01-25	\N
5	7 de setembro	0	2026-03-27 01:22:00.055202	2026-03-27 01:24:04.519983	Goiânia	\N	2025-09-07	\N
6	Acorda Brasil	0	2026-03-27 01:27:44.327769	2026-03-27 01:27:44.756645	Rio de Janeiro	Avenida Atlântica	2026-03-01	\N
\.


--
-- Data for Name: imagem_tiles; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.imagem_tiles (id, imagem_id, tile_id, created_at, updated_at) FROM stdin;
5	68	5	2026-03-27 01:46:46.022972	2026-03-27 01:46:46.022972
6	68	6	2026-03-27 01:47:07.279275	2026-03-27 01:47:07.279275
7	68	7	2026-03-27 01:47:27.939517	2026-03-27 01:47:27.939517
8	68	8	2026-03-27 01:47:49.806675	2026-03-27 01:47:49.806675
9	66	9	2026-03-27 01:49:57.841274	2026-03-27 01:49:57.841274
10	65	10	2026-03-27 01:51:54.279172	2026-03-27 01:51:54.279172
11	65	11	2026-03-27 01:52:19.05169	2026-03-27 01:52:19.05169
12	65	12	2026-03-27 01:52:41.569949	2026-03-27 01:52:41.569949
13	65	13	2026-03-27 01:53:05.059759	2026-03-27 01:53:05.059759
14	63	14	2026-03-27 01:54:38.997164	2026-03-27 01:54:38.997164
15	59	15	2026-03-27 01:57:39.033116	2026-03-27 01:57:39.033116
16	55	16	2026-03-27 01:59:37.793339	2026-03-27 01:59:37.793339
17	54	17	2026-03-27 02:02:59.249073	2026-03-27 02:02:59.249073
18	54	18	2026-03-27 02:03:14.472198	2026-03-27 02:03:14.472198
19	54	19	2026-03-27 02:03:28.104974	2026-03-27 02:03:28.104974
20	54	20	2026-03-27 02:03:42.703144	2026-03-27 02:03:42.703144
21	54	21	2026-03-27 02:03:56.591091	2026-03-27 02:03:56.591091
22	54	22	2026-03-27 02:04:10.079159	2026-03-27 02:04:10.079159
23	54	23	2026-03-27 02:04:24.461295	2026-03-27 02:04:24.461295
24	54	24	2026-03-27 02:04:37.408919	2026-03-27 02:04:37.408919
25	54	25	2026-03-27 02:04:51.06503	2026-03-27 02:04:51.06503
\.


--
-- Data for Name: imagens; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.imagens (id, data_hora, gps_location, cidade, local, nome_do_evento, posicao, created_at, updated_at, exif_metadata, xmp_metadata, evento_id, pasta) FROM stdin;
16	2025-05-07 15:38:34	-15.790826,-47.892696	Brasília	Ciclovia S1 Oeste	\N	\N	2026-03-27 01:06:28.202392	2026-03-27 01:06:29.163616	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T15:38:34+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.00625, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 150, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T15:38:34+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T15:38:34+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00625, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T15:38:34-03:00", "@xmp:ModifyDate": "2025-05-07T15:38:34-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.790825887", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "-0.1", "@drone-dji:FlightYSpeed": "-0.1", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.892695584", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+109.50", "@drone-dji:GimbalYawDegree": "+129.70", "@drone-dji:WhiteBalanceCCT": "4890", "@drone-dji:AbsoluteAltitude": "+1194.833", "@drone-dji:FlightRollDegree": "-5.60", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+48.300", "@drone-dji:FlightPitchDegree": "-3.30", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "37.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	15h30
2	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.577567	2026-03-26 21:30:30.447972	{}	{}	1	unico
1	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.550978	2026-03-26 21:30:30.456239	{}	{}	1	unico
3	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.600873	2026-03-26 21:30:30.533784	{}	{}	1	unico
4	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.624253	2026-03-26 21:30:30.551283	{}	{}	1	unico
5	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.646806	2026-03-26 21:30:30.628006	{}	{}	1	unico
9	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.802619	2026-03-26 21:30:30.728413	{}	{}	1	unico
7	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.696105	2026-03-26 21:30:30.757805	{}	{}	1	unico
10	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.870212	2026-03-26 21:30:30.82669	{}	{}	1	unico
6	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.672082	2026-03-26 21:30:30.86609	{}	{}	1	unico
8	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.739945	2026-03-26 21:30:30.931412	{}	{}	1	unico
11	2026-03-26 21:30:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 21:30:29.952426	2026-03-26 21:30:31.052021	{}	{}	1	unico
12	2026-03-26 22:03:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 22:03:01.230012	2026-03-26 22:03:01.830358	{}	{}	2	unico
13	2026-03-26 22:03:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 22:03:01.267527	2026-03-26 22:03:02.051865	{}	{}	2	unico
15	2026-03-26 22:03:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 22:03:01.345527	2026-03-26 22:03:02.065264	{}	{}	2	unico
14	2026-03-26 22:03:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-26 22:03:01.308116	2026-03-26 22:03:02.084168	{}	{}	2	unico
17	2025-05-07 15:39:30	-15.791020,-47.896354	Brasília	Ciclovia S1 Oeste	\N	\N	2026-03-27 01:06:28.49597	2026-03-27 01:06:29.211895	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T15:39:30+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.005, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 170, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T15:39:30+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T15:39:30+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.005, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T15:39:30-03:00", "@xmp:ModifyDate": "2025-05-07T15:39:30-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.791019713", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "-0.2", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.896354352", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "-73.40", "@drone-dji:GimbalYawDegree": "-52.80", "@drone-dji:WhiteBalanceCCT": "5298", "@drone-dji:AbsoluteAltitude": "+1199.233", "@drone-dji:FlightRollDegree": "+2.90", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+52.700", "@drone-dji:FlightPitchDegree": "+6.20", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "38.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	15h30
18	2025-05-07 16:04:02	-15.791125,-47.896311	Brasília	Ciclovia S1 Oeste	\N	\N	2026-03-27 01:08:21.432256	2026-03-27 01:08:21.801981	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T16:04:02+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.005555555555555556, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 200, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T16:04:02+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T16:04:02+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00558659217877095, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T16:04:02-03:00", "@xmp:ModifyDate": "2025-05-07T16:04:02-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.791124913", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "-0.1", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.896311447", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "-163.80", "@drone-dji:GimbalYawDegree": "-157.80", "@drone-dji:WhiteBalanceCCT": "5410", "@drone-dji:AbsoluteAltitude": "+1229.332", "@drone-dji:FlightRollDegree": "-2.90", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.800", "@drone-dji:FlightPitchDegree": "+5.90", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "37.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	16h
20	2025-05-07 16:29:31	-15.792028,-47.893791	Brasília	S1	\N	\N	2026-03-27 01:10:55.254971	2026-03-27 01:10:55.562053	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T16:29:31+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.008, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 150, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T16:29:31+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T16:29:31+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.008064516129032258, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T16:29:31-03:00", "@xmp:ModifyDate": "2025-05-07T16:29:31-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.792027607", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.893790764", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "-164.10", "@drone-dji:GimbalYawDegree": "-128.80", "@drone-dji:WhiteBalanceCCT": "5177", "@drone-dji:AbsoluteAltitude": "+1228.788", "@drone-dji:FlightRollDegree": "-3.20", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+32.500", "@drone-dji:FlightPitchDegree": "+0.70", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "38.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	16h30
19	2025-05-07 16:21:25	-15.791480,-47.895467	Brasília	ETO	\N	\N	2026-03-27 01:10:43.970145	2026-03-27 01:10:44.36486	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T16:21:25+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.01, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 110, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T16:21:25+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T16:21:25+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.01, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T16:21:25-03:00", "@xmp:ModifyDate": "2025-05-07T16:21:25-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.791479754", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "-0.3", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.895466832", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "-167.50", "@drone-dji:GimbalYawDegree": "-160.20", "@drone-dji:WhiteBalanceCCT": "5325", "@drone-dji:AbsoluteAltitude": "+1224.714", "@drone-dji:FlightRollDegree": "-7.50", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+72.100", "@drone-dji:FlightPitchDegree": "+1.90", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "37.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	16h30
21	2025-05-07 16:29:37	0.000000,0.000000	Brasília	Ciclovia S1 Oeste	\N	\N	2026-03-27 01:11:01.957257	2026-03-27 01:11:02.230966	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "Adobe Photoshop 21.0 (Windows)", "date_time": "2025-05-07T17:01:59+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.00625, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 150, "pixel_x_dimension": 2665, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T16:29:37+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T16:29:37+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00625, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@xmlns:stEvt": "http://ns.adobe.com/xap/1.0/sType/ResourceEvent#", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "xmpMM:History": {"rdf:Seq": {"rdf:li": {"@stEvt:when": "2025-05-07T17:01:59-03:00", "@stEvt:action": "saved", "@stEvt:changed": "/", "@stEvt:instanceID": "xmp.iid:d9067541-e76a-d54e-80f4-8c9360935e0b", "@stEvt:softwareAgent": "Adobe Photoshop 21.0 (Windows)"}}}, "dc:description": {"rdf:Alt": {"rdf:li": {"_text": "default", "@xml:lang": "x-default"}}}, "@xmp:CreateDate": "2025-05-07T16:29:37", "@xmp:ModifyDate": "2025-05-07T17:01:59-03:00", "@xmlns:photoshop": "http://ns.adobe.com/photoshop/1.0/", "@xmp:CreatorTool": "10.01.02.06", "@xmp:MetadataDate": "2025-05-07T17:01:59-03:00", "@xmpMM:DocumentID": "xmp.did:d9067541-e76a-d54e-80f4-8c9360935e0b", "@xmpMM:InstanceID": "xmp.iid:d9067541-e76a-d54e-80f4-8c9360935e0b", "@photoshop:ColorMode": "3", "@photoshop:ICCProfile": "sRGB IEC61966-2.1", "@photoshop:DateCreated": "2025-05-07T16:29:37", "@xmpMM:OriginalDocumentID": "xmp.did:d9067541-e76a-d54e-80f4-8c9360935e0b"}}, "@x:xmptk": "Adobe XMP Core 5.6-c148 79.164036, 2019/08/13-01:06:57        ", "@xmlns:x": "adobe:ns:meta/"}	3	16h30
27	2025-05-07 16:30:54	-15.791474,-47.895768	Brasília	S1	\N	\N	2026-03-27 01:11:52.97275	2026-03-27 01:11:53.293792	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T16:30:54+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.008, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 150, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T16:30:54+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T16:30:54+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.008064516129032258, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T16:30:54-03:00", "@xmp:ModifyDate": "2025-05-07T16:30:54-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.791474469", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "-0.1", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.895768200", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "-163.80", "@drone-dji:GimbalYawDegree": "-128.00", "@drone-dji:WhiteBalanceCCT": "5296", "@drone-dji:AbsoluteAltitude": "+1246.688", "@drone-dji:FlightRollDegree": "-5.10", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+50.400", "@drone-dji:FlightPitchDegree": "+4.50", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "39.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	16h30
22	2025-05-07 16:29:52	0.000000,0.000000	Brasília	Ciclovia S1 Oeste	\N	\N	2026-03-27 01:11:09.219249	2026-03-27 01:11:09.462021	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "Adobe Photoshop 21.0 (Windows)", "date_time": "2025-05-07T17:01:03+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.011111111111111112, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 140, "pixel_x_dimension": 2641, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T16:29:52+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T16:29:52+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.011235955056179775, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@xmlns:stEvt": "http://ns.adobe.com/xap/1.0/sType/ResourceEvent#", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "xmpMM:History": {"rdf:Seq": {"rdf:li": {"@stEvt:when": "2025-05-07T17:01:03-03:00", "@stEvt:action": "saved", "@stEvt:changed": "/", "@stEvt:instanceID": "xmp.iid:7625f95e-5b74-534d-9ad8-0859631d6dfa", "@stEvt:softwareAgent": "Adobe Photoshop 21.0 (Windows)"}}}, "dc:description": {"rdf:Alt": {"rdf:li": {"_text": "default", "@xml:lang": "x-default"}}}, "@xmp:CreateDate": "2025-05-07T16:29:52", "@xmp:ModifyDate": "2025-05-07T17:01:03-03:00", "@xmlns:photoshop": "http://ns.adobe.com/photoshop/1.0/", "@xmp:CreatorTool": "10.01.02.06", "@xmp:MetadataDate": "2025-05-07T17:01:03-03:00", "@xmpMM:DocumentID": "xmp.did:7625f95e-5b74-534d-9ad8-0859631d6dfa", "@xmpMM:InstanceID": "xmp.iid:7625f95e-5b74-534d-9ad8-0859631d6dfa", "@photoshop:ColorMode": "3", "@photoshop:ICCProfile": "sRGB IEC61966-2.1", "@photoshop:DateCreated": "2025-05-07T16:29:52", "@xmpMM:OriginalDocumentID": "xmp.did:7625f95e-5b74-534d-9ad8-0859631d6dfa"}}, "@x:xmptk": "Adobe XMP Core 5.6-c148 79.164036, 2019/08/13-01:06:57        ", "@xmlns:x": "adobe:ns:meta/"}	3	16h30
23	2025-05-07 16:30:05	0.000000,0.000000	Brasília	Ciclovia S1 Oeste	\N	\N	2026-03-27 01:11:18.246525	2026-03-27 01:11:18.6327	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "Adobe Photoshop 21.0 (Windows)", "date_time": "2025-05-07T17:00:42+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.00625, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 210, "pixel_x_dimension": 2825, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T16:30:05+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T16:30:05+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00625, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@xmlns:stEvt": "http://ns.adobe.com/xap/1.0/sType/ResourceEvent#", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "xmpMM:History": {"rdf:Seq": {"rdf:li": {"@stEvt:when": "2025-05-07T17:00:42-03:00", "@stEvt:action": "saved", "@stEvt:changed": "/", "@stEvt:instanceID": "xmp.iid:b3642bb5-8e81-a94e-a07d-555d3acc79b5", "@stEvt:softwareAgent": "Adobe Photoshop 21.0 (Windows)"}}}, "dc:description": {"rdf:Alt": {"rdf:li": {"_text": "default", "@xml:lang": "x-default"}}}, "@xmp:CreateDate": "2025-05-07T16:30:05", "@xmp:ModifyDate": "2025-05-07T17:00:42-03:00", "@xmlns:photoshop": "http://ns.adobe.com/photoshop/1.0/", "@xmp:CreatorTool": "10.01.02.06", "@xmp:MetadataDate": "2025-05-07T17:00:42-03:00", "@xmpMM:DocumentID": "xmp.did:b3642bb5-8e81-a94e-a07d-555d3acc79b5", "@xmpMM:InstanceID": "xmp.iid:b3642bb5-8e81-a94e-a07d-555d3acc79b5", "@photoshop:ColorMode": "3", "@photoshop:ICCProfile": "sRGB IEC61966-2.1", "@photoshop:DateCreated": "2025-05-07T16:30:05", "@xmpMM:OriginalDocumentID": "xmp.did:b3642bb5-8e81-a94e-a07d-555d3acc79b5"}}, "@x:xmptk": "Adobe XMP Core 5.6-c148 79.164036, 2019/08/13-01:06:57        ", "@xmlns:x": "adobe:ns:meta/"}	3	16h30
25	2025-05-07 16:30:27	0.000000,0.000000	Brasília	Ciclovia S1 Oeste	\N	\N	2026-03-27 01:11:31.412859	2026-03-27 01:11:31.728992	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "Adobe Photoshop 21.0 (Windows)", "date_time": "2025-05-07T16:57:15+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.005, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 260, "pixel_x_dimension": 3041, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T16:30:27+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T16:30:27+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.005, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@xmlns:stEvt": "http://ns.adobe.com/xap/1.0/sType/ResourceEvent#", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "xmpMM:History": {"rdf:Seq": {"rdf:li": {"@stEvt:when": "2025-05-07T16:57:15-03:00", "@stEvt:action": "saved", "@stEvt:changed": "/", "@stEvt:instanceID": "xmp.iid:9f1f91ac-e295-3d4f-9b34-7a1cab0d9064", "@stEvt:softwareAgent": "Adobe Photoshop 21.0 (Windows)"}}}, "dc:description": {"rdf:Alt": {"rdf:li": {"_text": "default", "@xml:lang": "x-default"}}}, "@xmp:CreateDate": "2025-05-07T16:30:27", "@xmp:ModifyDate": "2025-05-07T16:57:15-03:00", "@xmlns:photoshop": "http://ns.adobe.com/photoshop/1.0/", "@xmp:CreatorTool": "10.01.02.06", "@xmp:MetadataDate": "2025-05-07T16:57:15-03:00", "@xmpMM:DocumentID": "xmp.did:9f1f91ac-e295-3d4f-9b34-7a1cab0d9064", "@xmpMM:InstanceID": "xmp.iid:9f1f91ac-e295-3d4f-9b34-7a1cab0d9064", "@photoshop:ColorMode": "3", "@photoshop:ICCProfile": "sRGB IEC61966-2.1", "@photoshop:DateCreated": "2025-05-07T16:30:27", "@xmpMM:OriginalDocumentID": "xmp.did:9f1f91ac-e295-3d4f-9b34-7a1cab0d9064"}}, "@x:xmptk": "Adobe XMP Core 5.6-c148 79.164036, 2019/08/13-01:06:57        ", "@xmlns:x": "adobe:ns:meta/"}	3	16h30
24	2025-05-07 16:30:14	0.000000,0.000000	Brasília	Ciclovia S1 Oeste	\N	\N	2026-03-27 01:11:24.485116	2026-03-27 01:11:24.736419	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "Adobe Photoshop 21.0 (Windows)", "date_time": "2025-05-07T17:00:12+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.005, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 250, "pixel_x_dimension": 1986, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T16:30:14+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T16:30:14+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.005, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@xmlns:stEvt": "http://ns.adobe.com/xap/1.0/sType/ResourceEvent#", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "xmpMM:History": {"rdf:Seq": {"rdf:li": {"@stEvt:when": "2025-05-07T17:00:12-03:00", "@stEvt:action": "saved", "@stEvt:changed": "/", "@stEvt:instanceID": "xmp.iid:b859fba3-1412-df45-a159-35a35c04b16d", "@stEvt:softwareAgent": "Adobe Photoshop 21.0 (Windows)"}}}, "dc:description": {"rdf:Alt": {"rdf:li": {"_text": "default", "@xml:lang": "x-default"}}}, "@xmp:CreateDate": "2025-05-07T16:30:14", "@xmp:ModifyDate": "2025-05-07T17:00:12-03:00", "@xmlns:photoshop": "http://ns.adobe.com/photoshop/1.0/", "@xmp:CreatorTool": "10.01.02.06", "@xmp:MetadataDate": "2025-05-07T17:00:12-03:00", "@xmpMM:DocumentID": "xmp.did:b859fba3-1412-df45-a159-35a35c04b16d", "@xmpMM:InstanceID": "xmp.iid:b859fba3-1412-df45-a159-35a35c04b16d", "@photoshop:ColorMode": "3", "@photoshop:ICCProfile": "sRGB IEC61966-2.1", "@photoshop:DateCreated": "2025-05-07T16:30:14", "@xmpMM:OriginalDocumentID": "xmp.did:b859fba3-1412-df45-a159-35a35c04b16d"}}, "@x:xmptk": "Adobe XMP Core 5.6-c148 79.164036, 2019/08/13-01:06:57        ", "@xmlns:x": "adobe:ns:meta/"}	3	16h30
32	2025-05-07 17:20:05	-15.796509,-47.877572	Brasília	S1	\N	\N	2026-03-27 01:14:18.680153	2026-03-27 01:14:18.945663	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T17:20:05+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.06666666666666667, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 110, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T17:20:05+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T17:20:05+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.07142857142857142, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T17:20:05-03:00", "@xmp:ModifyDate": "2025-05-07T17:20:05-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.796509102", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "-0.4", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.877572035", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+11.60", "@drone-dji:GimbalYawDegree": "+25.00", "@drone-dji:WhiteBalanceCCT": "8213", "@drone-dji:AbsoluteAltitude": "+1148.963", "@drone-dji:FlightRollDegree": "+10.50", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+38.100", "@drone-dji:FlightPitchDegree": "-0.70", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "37.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	17h40
26	2025-05-07 16:30:39	-15.791594,-47.895320	Brasília	S1	\N	\N	2026-03-27 01:11:43.140054	2026-03-27 01:11:43.508058	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T16:30:39+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.00625, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 210, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T16:30:39+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T16:30:39+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00625, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T16:30:39-03:00", "@xmp:ModifyDate": "2025-05-07T16:30:39-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.791593584", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.895319824", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "-163.70", "@drone-dji:GimbalYawDegree": "-128.10", "@drone-dji:WhiteBalanceCCT": "5312", "@drone-dji:AbsoluteAltitude": "+1238.588", "@drone-dji:FlightRollDegree": "-4.20", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+42.300", "@drone-dji:FlightPitchDegree": "+5.60", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "39.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	16h30
30	2025-05-07 17:19:33	-15.796715,-47.876669	Brasília	Ciclovia Esplanada	\N	\N	2026-03-27 01:13:09.817646	2026-03-27 01:13:10.114915	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T17:19:33+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.06666666666666667, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 130, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T17:19:33+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T17:19:33+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.07142857142857142, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T17:19:33-03:00", "@xmp:ModifyDate": "2025-05-07T17:19:33-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.796715489", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.876669489", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+11.40", "@drone-dji:GimbalYawDegree": "+24.80", "@drone-dji:WhiteBalanceCCT": "7297", "@drone-dji:AbsoluteAltitude": "+1152.563", "@drone-dji:FlightRollDegree": "+5.90", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+41.700", "@drone-dji:FlightPitchDegree": "+1.00", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "36.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	17h40
28	2025-05-07 17:18:55	-15.796903,-47.876211	Brasília	Brasília, Plano Piloto, Região Geográfica Imediata do Distrito Federal, Região Integrada de Desenvolvimento do Distrito Federal e Entorno, Região Geográfica Intermediária do Distrito Federal, Distrito Federal, Região Centro-Oeste, 70040-906, Brasil	\N	\N	2026-03-27 01:12:49.255763	2026-03-27 01:12:49.50072	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T17:18:55+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.06666666666666667, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 100, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T17:18:55+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T17:18:55+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.07142857142857142, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T17:18:55-03:00", "@xmp:ModifyDate": "2025-05-07T17:18:55-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.796902542", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.876210917", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+10.90", "@drone-dji:GimbalYawDegree": "+24.10", "@drone-dji:WhiteBalanceCCT": "7164", "@drone-dji:AbsoluteAltitude": "+1133.363", "@drone-dji:FlightRollDegree": "+5.10", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+22.500", "@drone-dji:FlightPitchDegree": "+0.60", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "35.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	17h40
33	2025-05-07 17:20:21	-15.796395,-47.877943	Brasília	S1	\N	\N	2026-03-27 01:14:24.196626	2026-03-27 01:14:24.450055	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T17:20:21+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.06666666666666667, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 120, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T17:20:21+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T17:20:21+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.07142857142857142, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T17:20:21-03:00", "@xmp:ModifyDate": "2025-05-07T17:20:21-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.796394721", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "-0.1", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.877942772", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+11.60", "@drone-dji:GimbalYawDegree": "+25.00", "@drone-dji:WhiteBalanceCCT": "8198", "@drone-dji:AbsoluteAltitude": "+1146.563", "@drone-dji:FlightRollDegree": "+6.80", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+35.700", "@drone-dji:FlightPitchDegree": "-2.30", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "37.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	17h40
34	2025-05-07 17:20:36	-15.796310,-47.878219	Brasília	S1	\N	\N	2026-03-27 01:14:31.844246	2026-03-27 01:14:32.14042	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T17:20:36+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.06666666666666667, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 110, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T17:20:36+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T17:20:36+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.07142857142857142, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T17:20:36-03:00", "@xmp:ModifyDate": "2025-05-07T17:20:36-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.796309845", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "-0.4", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.878219329", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+11.60", "@drone-dji:GimbalYawDegree": "+25.00", "@drone-dji:WhiteBalanceCCT": "8403", "@drone-dji:AbsoluteAltitude": "+1146.663", "@drone-dji:FlightRollDegree": "+10.10", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+35.800", "@drone-dji:FlightPitchDegree": "-0.90", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "37.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	17h40
29	2025-05-07 17:19:13	-15.796822,-47.876513	Brasília	S1	\N	\N	2026-03-27 01:12:54.98448	2026-03-27 01:12:55.244707	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T17:19:13+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.06666666666666667, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 120, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T17:19:13+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T17:19:13+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.07142857142857142, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T17:19:13-03:00", "@xmp:ModifyDate": "2025-05-07T17:19:13-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.796822128", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "-0.2", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.876512778", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+11.40", "@drone-dji:GimbalYawDegree": "+24.70", "@drone-dji:WhiteBalanceCCT": "8060", "@drone-dji:AbsoluteAltitude": "+1136.363", "@drone-dji:FlightRollDegree": "+5.10", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+25.500", "@drone-dji:FlightPitchDegree": "+1.50", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "36.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	17h40
31	2025-05-07 17:19:49	-15.796629,-47.877106	Brasília	S1	\N	\N	2026-03-27 01:14:12.113124	2026-03-27 01:14:12.411346	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.01.02.06", "date_time": "2025-05-07T17:19:49+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.06666666666666667, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 120, "pixel_x_dimension": 4032, "pixel_y_dimension": 3024, "date_time_original": "2025-05-07T17:19:49+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2025-05-07T17:19:49+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.07142857142857142, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2025-05-07T17:19:49-03:00", "@xmp:ModifyDate": "2025-05-07T17:19:49-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.796628785", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.877105575", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+11.80", "@drone-dji:GimbalYawDegree": "+25.00", "@drone-dji:WhiteBalanceCCT": "8303", "@drone-dji:AbsoluteAltitude": "+1148.763", "@drone-dji:FlightRollDegree": "+7.60", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+37.900", "@drone-dji:FlightPitchDegree": "-0.20", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "37.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	3	17h40
44	2026-03-01 09:48:54	-22.976420,-43.188134	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:27:44.742384	2026-03-27 01:27:45.354631	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T09:48:54+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 88.755, "gps_latitude": -22.976419611111112, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.001, "gps_longitude": -43.18813388888889, "gps_map_datum": "WGS-84", "metering_mode": 1, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 100, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T09:48:54+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T09:48:54+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.001001001001001001, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T09:48:54-03:00", "@xmp:ModifyDate": "2026-03-01T09:48:54-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.976419639", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.188133898", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+24.70", "@drone-dji:GimbalYawDegree": "+65.70", "@drone-dji:LensTemperature": "36.900000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+88.755", "@drone-dji:FlightRollDegree": "+0.00", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+60.600", "@drone-dji:FlightPitchDegree": "+5.90", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "38.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "130"}}, "@xmlns:x": "adobe:ns:meta/"}	6	9h45
40	2026-03-27 01:22:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-27 01:22:00.062155	2026-03-27 01:22:00.261968	{}	{}	5	Horário 1
38	2026-03-27 01:18:00	0.000000,0.000000	Brasília	Praça do Cruzeiro	\N	\N	2026-03-27 01:18:19.601074	2026-03-27 01:18:20.25899	{}	{}	4	15h05
39	2026-03-27 01:18:00	0.000000,0.000000	Brasília	Praça do Cruzeiro	\N	\N	2026-03-27 01:18:19.629159	2026-03-27 01:18:20.275844	{}	{}	4	15h05
37	2026-03-27 01:18:00	0.000000,0.000000	Brasília	Praça do Cruzeiro	\N	\N	2026-03-27 01:18:19.573823	2026-03-27 01:18:20.294494	{}	{}	4	15h05
36	2026-01-25 15:04:36	-15.783380,-47.915937	Brasília	Praça do Cruzeiro	\N	\N	2026-03-27 01:18:19.539523	2026-03-27 01:18:20.296975	{"make": "DJI", "flash": 0, "model": "FC8482", "contrast": 0, "f_number": 1.7, "software": "10.08.08.35", "date_time": "2026-01-25T15:04:36+00:00", "sharpness": 0, "gps_status": "", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 6.72, "gain_control": 0, "gps_altitude": null, "light_source": 1, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.001379310344827586, "gps_map_datum": "", "metering_mode": 1, "white_balance": 0, "aperture_value": 1.7, "gps_version_id": "", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "", "subject_distance": 0.0, "gps_longitude_ref": "", "image_description": "default", "iso_speed_ratings": 120, "pixel_x_dimension": 4032, "pixel_y_dimension": 2268, "date_time_original": "2026-01-25T15:04:36+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.53, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-01-25T15:04:36+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.001379310344827586, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC8482", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-01-25T15:04:36-03:00", "@xmp:ModifyDate": "2026-01-25T15:04:36-03:00", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-15.783379676", "@drone-dji:ProductName": "Mini4 Pro", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.2", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-47.915937354", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+17.70", "@drone-dji:GimbalYawDegree": "+100.20", "@drone-dji:WhiteBalanceCCT": "5257", "@drone-dji:AbsoluteAltitude": "+1241.443", "@drone-dji:FlightRollDegree": "+6.70", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+82.800", "@drone-dji:FlightPitchDegree": "+0.80", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "29.0", "@drone-dji:CameraSerialNumber": "6TVQLAB0M20LDW"}}, "@xmlns:x": "adobe:ns:meta/"}	4	15h05
35	2026-03-27 01:18:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-27 01:18:19.328619	2026-03-27 01:18:20.330603	{}	{}	4	15h05
41	2026-03-27 01:22:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-27 01:22:00.082019	2026-03-27 01:22:00.319686	{}	{}	5	Horário 1
42	2026-03-27 01:22:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-27 01:22:00.110483	2026-03-27 01:22:00.335288	{}	{}	5	Horário 1
43	2026-03-27 01:22:00	0.000000,0.000000	Nao informada	Nao informado	\N	\N	2026-03-27 01:22:00.136983	2026-03-27 01:22:00.564548	{}	{}	5	Horário 1
45	2026-03-01 09:49:37	-22.975874,-43.187851	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:27:44.980052	2026-03-27 01:27:45.447393	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T09:49:37+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 89.055, "gps_latitude": -22.97587383333333, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.001, "gps_longitude": -43.18785141666666, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 160, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T09:49:37+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T09:49:37+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.001001001001001001, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T09:49:37-03:00", "@xmp:ModifyDate": "2026-03-01T09:49:37-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.975873847", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.1", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.187851444", "@drone-dji:LensPosition": "129", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+25.00", "@drone-dji:GimbalYawDegree": "+65.70", "@drone-dji:LensTemperature": "36.600000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+89.055", "@drone-dji:FlightRollDegree": "+2.70", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+60.900", "@drone-dji:FlightPitchDegree": "+8.60", "@drone-dji:GimbalPitchDegree": "-89.90", "@drone-dji:SensorTemperature": "38.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "130"}}, "@xmlns:x": "adobe:ns:meta/"}	6	9h45
46	2026-03-27 01:29:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:29:24.339826	2026-03-27 01:29:25.018397	{}	{}	6	10h
47	2026-03-01 10:03:34	-22.976057,-43.187981	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:29:30.726349	2026-03-27 01:29:31.056413	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T10:03:34+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 88.035, "gps_latitude": -22.976057388888886, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0006666666666666666, "gps_longitude": -43.18798052777778, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 160, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T10:03:34+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T10:03:34+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0006666666666666666, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T10:03:34-03:00", "@xmp:ModifyDate": "2026-03-01T10:03:34-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.976057395", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.187980538", "@drone-dji:LensPosition": "127", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+24.00", "@drone-dji:GimbalYawDegree": "+63.20", "@drone-dji:LensTemperature": "36.600000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+88.035", "@drone-dji:FlightRollDegree": "-1.10", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+60.100", "@drone-dji:FlightPitchDegree": "+3.00", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "38.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "130"}}, "@xmlns:x": "adobe:ns:meta/"}	6	10h
51	2026-03-01 10:33:44	-22.976139,-43.188005	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:31:35.169874	2026-03-27 01:31:35.516641	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T10:33:44+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 88.497, "gps_latitude": -22.97613913888889, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0004, "gps_longitude": -43.18800547222222, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 180, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T10:33:44+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T10:33:44+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00040016006402561027, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T10:33:44-03:00", "@xmp:ModifyDate": "2026-03-01T10:33:44-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.976139158", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.188005495", "@drone-dji:LensPosition": "125", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+23.20", "@drone-dji:GimbalYawDegree": "+37.10", "@drone-dji:LensTemperature": "39.100000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+88.497", "@drone-dji:FlightRollDegree": "+0.60", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+60.300", "@drone-dji:FlightPitchDegree": "+1.50", "@drone-dji:GimbalPitchDegree": "-89.90", "@drone-dji:SensorTemperature": "40.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "130"}}, "@xmlns:x": "adobe:ns:meta/"}	6	10h30
48	2026-03-27 01:29:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:29:39.48723	2026-03-27 01:29:40.195973	{}	{}	6	10h
49	2026-03-27 01:31:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:31:04.2166	2026-03-27 01:31:04.706436	{}	{}	6	10h30
50	2026-03-27 01:31:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:31:25.593018	2026-03-27 01:31:26.461547	{}	{}	6	10h30
54	2026-03-01 11:03:17	-22.976256,-43.188072	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:32:49.21145	2026-03-27 01:32:49.568575	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T11:03:17+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 90.319, "gps_latitude": -22.97625613888889, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0003333333333333333, "gps_longitude": -43.18807238888889, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 160, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T11:03:17+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T11:03:17+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0003333333333333333, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T11:03:17-03:00", "@xmp:ModifyDate": "2026-03-01T11:03:17-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.976256140", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.1", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.188072408", "@drone-dji:LensPosition": "130", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+25.10", "@drone-dji:GimbalYawDegree": "+57.00", "@drone-dji:LensTemperature": "38.800000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+90.319", "@drone-dji:FlightRollDegree": "+3.50", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+60.400", "@drone-dji:FlightPitchDegree": "+5.50", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "40.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "130"}}, "@xmlns:x": "adobe:ns:meta/"}	6	11h
53	2026-03-27 01:32:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:32:39.46375	2026-03-27 01:32:40.191738	{}	{}	6	11h
56	2026-03-27 01:34:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:34:18.739142	2026-03-27 01:34:19.654549	{}	{}	6	11h20
55	2026-03-01 11:03:51	-22.975717,-43.187774	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:33:03.721766	2026-03-27 01:33:04.05953	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T11:03:51+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 90.419, "gps_latitude": -22.975717, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0003333333333333333, "gps_longitude": -43.187774, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 220, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T11:03:51+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T11:03:51+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0003333333333333333, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T11:03:51-03:00", "@xmp:ModifyDate": "2026-03-01T11:03:51-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.975717016", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.187774001", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+24.90", "@drone-dji:GimbalYawDegree": "+57.00", "@drone-dji:LensTemperature": "38.700000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+90.419", "@drone-dji:FlightRollDegree": "+0.50", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+60.500", "@drone-dji:FlightPitchDegree": "+2.50", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "40.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "130"}}, "@xmlns:x": "adobe:ns:meta/"}	6	11h
57	2026-03-27 01:34:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:34:52.390144	2026-03-27 01:34:53.309137	{}	{}	6	11h20
58	2026-03-27 01:35:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:35:07.289705	2026-03-27 01:35:08.257815	{}	{}	6	11h20
62	2026-03-27 01:38:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:38:22.367159	2026-03-27 01:38:23.388954	{}	{}	6	11h45
59	2026-03-01 11:23:26	-22.975732,-43.187780	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:35:18.364437	2026-03-27 01:35:18.772159	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T11:23:26+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 89.923, "gps_latitude": -22.975732027777777, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0008, "gps_longitude": -43.1877795, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 200, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T11:23:26+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T11:23:26+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0008006405124099279, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T11:23:26-03:00", "@xmp:ModifyDate": "2026-03-01T11:23:26-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.975732049", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.1", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.187779506", "@drone-dji:LensPosition": "130", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+21.70", "@drone-dji:GimbalYawDegree": "+79.70", "@drone-dji:LensTemperature": "37.300000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+89.923", "@drone-dji:FlightRollDegree": "+0.80", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+60.300", "@drone-dji:FlightPitchDegree": "+5.30", "@drone-dji:GimbalPitchDegree": "-89.90", "@drone-dji:SensorTemperature": "39.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "130"}}, "@xmlns:x": "adobe:ns:meta/"}	6	11h20
60	2026-03-27 01:35:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:35:58.339495	2026-03-27 01:35:58.802681	{}	{}	6	11h45
61	2026-03-27 01:36:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:36:16.218905	2026-03-27 01:36:17.024565	{}	{}	6	11h45
63	2026-03-01 11:48:59	-22.975646,-43.187716	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:38:56.635118	2026-03-27 01:38:56.990828	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T11:48:59+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 100.155, "gps_latitude": -22.975645999999998, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.001, "gps_longitude": -43.18771563888889, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 180, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T11:48:59+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T11:48:59+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.001001001001001001, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T11:48:59-03:00", "@xmp:ModifyDate": "2026-03-01T11:48:59-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.975646016", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "-0.1", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.187715643", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+25.10", "@drone-dji:GimbalYawDegree": "+75.00", "@drone-dji:LensTemperature": "34.500000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+100.155", "@drone-dji:FlightRollDegree": "+0.20", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+69.500", "@drone-dji:FlightPitchDegree": "+6.50", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "36.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "132"}}, "@xmlns:x": "adobe:ns:meta/"}	6	11h45
64	2026-03-27 01:39:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:39:36.76507	2026-03-27 01:39:37.768336	{}	{}	6	12h
65	2026-03-01 12:03:54	-22.976286,-43.188087	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:40:45.460789	2026-03-27 01:40:45.795841	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T12:03:54+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 99.594, "gps_latitude": -22.97628577777778, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.001, "gps_longitude": -43.18808683333333, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 130, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T12:03:54+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T12:03:54+00:00", "exposure_bias_value": -0.3, "shutter_speed_value": 0.001001001001001001, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T12:03:54-03:00", "@xmp:ModifyDate": "2026-03-01T12:03:54-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.976285782", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.2", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.188086842", "@drone-dji:LensPosition": "131", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+23.30", "@drone-dji:GimbalYawDegree": "+68.70", "@drone-dji:LensTemperature": "34.900000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+99.594", "@drone-dji:FlightRollDegree": "-5.10", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+69.500", "@drone-dji:FlightPitchDegree": "+1.00", "@drone-dji:GimbalPitchDegree": "-89.90", "@drone-dji:SensorTemperature": "37.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "131"}}, "@xmlns:x": "adobe:ns:meta/"}	6	12h
67	2026-03-27 01:42:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:42:30.623565	2026-03-27 01:42:31.564604	{}	{}	6	12h30
69	2026-03-27 01:42:00	0.000000,0.000000	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:42:44.24167	2026-03-27 01:42:45.16566	{}	{}	6	12h30
66	2026-03-01 12:04:31	-22.975676,-43.187739	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:41:25.523636	2026-03-27 01:41:25.871983	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T12:04:31+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 99.694, "gps_latitude": -22.975675638888887, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.001, "gps_longitude": -43.18773913888889, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 170, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T12:04:31+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T12:04:31+00:00", "exposure_bias_value": -0.3, "shutter_speed_value": 0.001001001001001001, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T12:04:31-03:00", "@xmp:ModifyDate": "2026-03-01T12:04:31-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.975675644", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "-0.1", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.187739149", "@drone-dji:LensPosition": "131", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+23.40", "@drone-dji:GimbalYawDegree": "+68.70", "@drone-dji:LensTemperature": "34.000000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+99.694", "@drone-dji:FlightRollDegree": "-3.70", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+69.600", "@drone-dji:FlightPitchDegree": "-0.10", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "35.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "131"}}, "@xmlns:x": "adobe:ns:meta/"}	6	12h
68	2026-03-01 12:33:03	-22.976280,-43.188051	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 01:42:36.705699	2026-03-27 01:42:37.08595	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-01T12:33:03+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 101.014, "gps_latitude": -22.97627961111111, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.002, "gps_longitude": -43.18805058333333, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 150, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-01T12:33:03+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-01T12:33:03+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.002004008016032064, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-01T12:33:03-03:00", "@xmp:ModifyDate": "2026-03-01T12:33:03-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.976279623", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.188050604", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+26.40", "@drone-dji:GimbalYawDegree": "+61.60", "@drone-dji:LensTemperature": "33.700000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+101.014", "@drone-dji:FlightRollDegree": "-7.20", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+69.700", "@drone-dji:FlightPitchDegree": "+3.30", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "35.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "131"}}, "@xmlns:x": "adobe:ns:meta/"}	6	12h30
70	2026-03-08 11:00:20	-22.969388,-43.180912	Rio de Janeiro	Orla Copacabana	\N	\N	2026-03-27 19:36:32.336013	2026-03-27 19:36:37.216111	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:00:20+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 89.644, "gps_latitude": -22.96938788888889, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0004, "gps_longitude": -43.18091202777778, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 130, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:00:20+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:00:20+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00040016006402561027, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:00:20-03:00", "@xmp:ModifyDate": "2026-03-08T11:00:20-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.969387905", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.180912046", "@drone-dji:LensPosition": "128", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "-107.60", "@drone-dji:GimbalYawDegree": "-89.70", "@drone-dji:LensTemperature": "38.900000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+89.644", "@drone-dji:FlightRollDegree": "-0.20", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+40.600", "@drone-dji:FlightPitchDegree": "+2.10", "@drone-dji:GimbalPitchDegree": "-10.50", "@drone-dji:SensorTemperature": "41.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "130"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
72	2026-03-08 11:01:15	-22.970671,-43.182227	Rio de Janeiro	Orla Copacabana	\N	\N	2026-03-27 19:36:32.802723	2026-03-27 19:36:37.418361	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:01:15+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 100.644, "gps_latitude": -22.970670777777777, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.000625, "gps_longitude": -43.18222747222222, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 110, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:01:15+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:01:15+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.000625, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:01:15-03:00", "@xmp:ModifyDate": "2026-03-08T11:01:15-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.970670803", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.182227475", "@drone-dji:LensPosition": "129", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+10.60", "@drone-dji:GimbalYawDegree": "+28.50", "@drone-dji:LensTemperature": "38.100000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+100.644", "@drone-dji:FlightRollDegree": "+1.00", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+51.600", "@drone-dji:FlightPitchDegree": "-0.10", "@drone-dji:GimbalPitchDegree": "-33.10", "@drone-dji:SensorTemperature": "39.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "130"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
79	2026-03-08 11:03:08	-22.969904,-43.182258	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:34.684989	2026-03-27 19:36:38.007074	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:03:08+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 119.444, "gps_latitude": -22.96990422222222, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0004, "gps_longitude": -43.18225780555556, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 180, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:03:08+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:03:08+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00040016006402561027, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:03:08-03:00", "@xmp:ModifyDate": "2026-03-08T11:03:08-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.969904227", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.182257818", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+49.90", "@drone-dji:GimbalYawDegree": "+67.90", "@drone-dji:LensTemperature": "40.800000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+119.444", "@drone-dji:FlightRollDegree": "+0.70", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.400", "@drone-dji:FlightPitchDegree": "-1.70", "@drone-dji:GimbalPitchDegree": "-89.90", "@drone-dji:SensorTemperature": "43.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "133"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
73	2026-03-08 11:01:42	-22.970507,-43.182806	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:32.98971	2026-03-27 19:36:37.534371	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:01:42+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 90.844, "gps_latitude": -22.97050686111111, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0005, "gps_longitude": -43.18280633333333, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 110, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:01:42+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:01:42+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0005002501250625312, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:01:42-03:00", "@xmp:ModifyDate": "2026-03-08T11:01:42-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.970506879", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.182806356", "@drone-dji:LensPosition": "130", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+50.60", "@drone-dji:GimbalYawDegree": "+68.60", "@drone-dji:LensTemperature": "38.500000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+90.844", "@drone-dji:FlightRollDegree": "+0.90", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+41.800", "@drone-dji:FlightPitchDegree": "-1.60", "@drone-dji:GimbalPitchDegree": "-17.30", "@drone-dji:SensorTemperature": "40.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "130"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
74	2026-03-08 11:02:02	-22.970366,-43.182730	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:33.202732	2026-03-27 19:36:37.583163	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:02:02+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 85.444, "gps_latitude": -22.970366305555558, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0005, "gps_longitude": -43.18273022222222, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 100, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:02:02+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:02:02+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0005002501250625312, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:02:02-03:00", "@xmp:ModifyDate": "2026-03-08T11:02:02-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.970366306", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "-0.1", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.182730246", "@drone-dji:LensPosition": "127", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+67.10", "@drone-dji:GimbalYawDegree": "+85.10", "@drone-dji:LensTemperature": "39.000000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+85.444", "@drone-dji:FlightRollDegree": "+1.00", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+36.400", "@drone-dji:FlightPitchDegree": "-1.50", "@drone-dji:GimbalPitchDegree": "-17.90", "@drone-dji:SensorTemperature": "41.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "129"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
75	2026-03-08 11:02:34	-22.970282,-43.182734	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:33.439793	2026-03-27 19:36:37.61677	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:02:34+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 119.444, "gps_latitude": -22.97028238888889, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0003125, "gps_longitude": -43.18273447222222, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 150, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:02:34+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:02:34+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0003125, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:02:34-03:00", "@xmp:ModifyDate": "2026-03-08T11:02:34-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.970282392", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.182734482", "@drone-dji:LensPosition": "129", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+49.90", "@drone-dji:GimbalYawDegree": "+67.90", "@drone-dji:LensTemperature": "39.900000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+119.444", "@drone-dji:FlightRollDegree": "+0.90", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.400", "@drone-dji:FlightPitchDegree": "-1.10", "@drone-dji:GimbalPitchDegree": "-89.90", "@drone-dji:SensorTemperature": "42.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "129"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
76	2026-03-08 11:02:43	-22.970199,-43.182633	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:33.881937	2026-03-27 19:36:37.799621	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:02:43+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 119.444, "gps_latitude": -22.970198916666668, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0003125, "gps_longitude": -43.18263322222222, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 160, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:02:43+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:02:43+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0003125, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:02:43-03:00", "@xmp:ModifyDate": "2026-03-08T11:02:43-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.970198917", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.182633226", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+49.90", "@drone-dji:GimbalYawDegree": "+67.90", "@drone-dji:LensTemperature": "40.200000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+119.444", "@drone-dji:FlightRollDegree": "+0.40", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.400", "@drone-dji:FlightPitchDegree": "-3.30", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "42.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "133"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
77	2026-03-08 11:02:51	-22.970094,-43.182504	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:34.086773	2026-03-27 19:36:37.891635	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:02:51+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 119.444, "gps_latitude": -22.970094333333336, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0003333333333333333, "gps_longitude": -43.18250391666667, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 170, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:02:51+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:02:51+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0003333333333333333, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:02:51-03:00", "@xmp:ModifyDate": "2026-03-08T11:02:51-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.970094354", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.182503931", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+49.90", "@drone-dji:GimbalYawDegree": "+67.90", "@drone-dji:LensTemperature": "40.400000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+119.444", "@drone-dji:FlightRollDegree": "+0.30", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.400", "@drone-dji:FlightPitchDegree": "-1.60", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "42.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "133"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
80	2026-03-08 11:03:19	-22.969810,-43.182123	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:35.052658	2026-03-27 19:36:38.186401	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:03:19+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 119.444, "gps_latitude": -22.96980963888889, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0004, "gps_longitude": -43.18212255555556, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 150, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:03:19+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:03:19+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00040016006402561027, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:03:19-03:00", "@xmp:ModifyDate": "2026-03-08T11:03:19-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.969809645", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.182122569", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+49.90", "@drone-dji:GimbalYawDegree": "+67.90", "@drone-dji:LensTemperature": "41.000000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+119.444", "@drone-dji:FlightRollDegree": "+0.50", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.400", "@drone-dji:FlightPitchDegree": "+0.50", "@drone-dji:GimbalPitchDegree": "-89.90", "@drone-dji:SensorTemperature": "43.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "133"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
81	2026-03-08 11:03:27	-22.969712,-43.181999	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:35.410996	2026-03-27 19:36:38.261404	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:03:27+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 119.444, "gps_latitude": -22.969711722222222, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0004, "gps_longitude": -43.18199938888889, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 150, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:03:27+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:03:27+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00040016006402561027, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:03:27-03:00", "@xmp:ModifyDate": "2026-03-08T11:03:27-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.969711733", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.181999406", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+49.90", "@drone-dji:GimbalYawDegree": "+67.90", "@drone-dji:LensTemperature": "41.100000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+119.444", "@drone-dji:FlightRollDegree": "+0.50", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.400", "@drone-dji:FlightPitchDegree": "-1.40", "@drone-dji:GimbalPitchDegree": "-89.90", "@drone-dji:SensorTemperature": "43.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "133"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
82	2026-03-08 11:03:34	-22.969618,-43.181876	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:35.61857	2026-03-27 19:36:38.321559	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:03:34+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 119.444, "gps_latitude": -22.969617555555555, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0003333333333333333, "gps_longitude": -43.181875999999995, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 170, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:03:34+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:03:34+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0003333333333333333, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:03:34-03:00", "@xmp:ModifyDate": "2026-03-08T11:03:34-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.969617577", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.181876007", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+49.90", "@drone-dji:GimbalYawDegree": "+67.90", "@drone-dji:LensTemperature": "41.200000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+119.444", "@drone-dji:FlightRollDegree": "+1.30", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.400", "@drone-dji:FlightPitchDegree": "-2.00", "@drone-dji:GimbalPitchDegree": "-89.90", "@drone-dji:SensorTemperature": "43.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "133"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
83	2026-03-08 11:03:42	-22.969500,-43.181694	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:35.980674	2026-03-27 19:36:38.375667	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:03:42+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 119.444, "gps_latitude": -22.96950027777778, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0003125, "gps_longitude": -43.181694444444446, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 160, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:03:42+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:03:42+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0003125, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:03:42-03:00", "@xmp:ModifyDate": "2026-03-08T11:03:42-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.969500304", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.181694459", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+49.90", "@drone-dji:GimbalYawDegree": "+67.90", "@drone-dji:LensTemperature": "41.300000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+119.444", "@drone-dji:FlightRollDegree": "+1.20", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.400", "@drone-dji:FlightPitchDegree": "-0.80", "@drone-dji:GimbalPitchDegree": "-89.90", "@drone-dji:SensorTemperature": "43.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "133"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
84	2026-03-08 11:03:49	-22.969400,-43.181566	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:36.712126	2026-03-27 19:36:38.472906	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:03:49+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 119.444, "gps_latitude": -22.96939961111111, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0003333333333333333, "gps_longitude": -43.18156622222222, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 140, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:03:49+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:03:49+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.0003333333333333333, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:03:49-03:00", "@xmp:ModifyDate": "2026-03-08T11:03:49-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.969399617", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.181566234", "@drone-dji:LensPosition": "134", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+49.90", "@drone-dji:GimbalYawDegree": "+67.90", "@drone-dji:LensTemperature": "41.400000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+119.444", "@drone-dji:FlightRollDegree": "+1.40", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.400", "@drone-dji:FlightPitchDegree": "-0.90", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "43.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "133"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
71	2026-03-08 11:00:43	-22.969352,-43.181317	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:32.560181	2026-03-27 19:36:37.223923	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:00:43+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 88.644, "gps_latitude": -22.969351555555555, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0004, "gps_longitude": -43.18131730555556, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 100, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:00:43+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:00:43+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00040016006402561027, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:00:43-03:00", "@xmp:ModifyDate": "2026-03-08T11:00:43-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.969351580", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.181317320", "@drone-dji:LensPosition": "134", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "-147.20", "@drone-dji:GimbalYawDegree": "-129.10", "@drone-dji:LensTemperature": "39.000000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+88.644", "@drone-dji:FlightRollDegree": "-1.90", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+39.600", "@drone-dji:FlightPitchDegree": "+1.40", "@drone-dji:GimbalPitchDegree": "-15.90", "@drone-dji:SensorTemperature": "41.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "129"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
78	2026-03-08 11:03:00	-22.970010,-43.182388	Rio de Janeiro	Avenida Atlântica	\N	\N	2026-03-27 19:36:34.33104	2026-03-27 19:36:37.971921	{"make": "DJI", "flash": 0, "model": "FC9113", "contrast": 0, "f_number": 1.8, "software": "10.00.09.72", "date_time": "2026-03-08T11:03:00+00:00", "sharpness": 0, "gps_status": "A", "saturation": 0, "color_space": 1, "orientation": "#<EXIFR::TIFF::Orientation:0x00007afb2de3c238>", "focal_length": 8.67, "gain_control": 0, "gps_altitude": 119.444, "gps_latitude": -22.97001047222222, "light_source": 0, "x_resolution": 72.0, "y_resolution": 72.0, "exposure_mode": 0, "exposure_time": 0.0004, "gps_longitude": -43.182388027777776, "gps_map_datum": "WGS-84", "metering_mode": 3, "white_balance": 1, "aperture_value": 1.8, "gps_version_id": "\\u0002\\u0003", "custom_rendered": 0, "resolution_unit": 2, "exposure_program": 2, "gps_altitude_ref": "", "gps_latitude_ref": "S", "subject_distance": 0.0, "gps_longitude_ref": "W", "image_description": "default", "iso_speed_ratings": 170, "pixel_x_dimension": 4096, "pixel_y_dimension": 3072, "date_time_original": "2026-03-08T11:03:00+00:00", "digital_zoom_ratio": 1.0, "max_aperture_value": 1.7, "scene_capture_type": 0, "ycb_cr_positioning": 2, "date_time_digitized": "2026-03-08T11:03:00+00:00", "exposure_bias_value": 0.0, "shutter_speed_value": 0.00040016006402561027, "focal_length_in_35mm_film": 24}	{"rdf:RDF": {"@xmlns:rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:Description": {"@xmlns:dc": "http://purl.org/dc/elements/1.1/", "@dc:format": "image/jpeg", "@rdf:about": "DJI Meta Data", "@tiff:Make": "DJI", "@xmlns:crs": "http://ns.adobe.com/camera-raw-settings/1.0/", "@xmlns:xmp": "http://ns.adobe.com/xap/1.0/", "@tiff:Model": "FC9113", "@xmlns:exif": "http://ns.adobe.com/exif/1.0/", "@xmlns:tiff": "http://ns.adobe.com/tiff/1.0/", "@crs:HasCrop": "False", "@crs:Version": "7.0", "@xmlns:GPano": "http://ns.google.com/photos/1.0/panorama/", "@xmlns:xmpMM": "http://ns.adobe.com/xap/1.0/mm/", "@xmlns:Camera": "http://pix4d.com/camera/1.0", "@xmp:CreateDate": "2026-03-08T11:03:00-03:00", "@xmp:ModifyDate": "2026-03-08T11:03:00-03:00", "@Camera:FileType": "single", "@crs:HasSettings": "False", "@xmlns:drone-dji": "http://www.dji.com/drone-dji/1.0/", "@drone-dji:Version": "1.6", "@crs:AlreadyApplied": "False", "@drone-dji:SelfData": "", "@drone-dji:GpsStatus": "Normal", "@drone-dji:SensorFPS": "2997/100", "@drone-dji:CamReverse": "0", "@drone-dji:GpsLatitude": "-22.970010493", "@drone-dji:ProductName": "Air3s", "@drone-dji:SelectAngle": "", "@drone-dji:ShutterType": "Electronic", "@drone-dji:AltitudeType": "GpsFusionAlt", "@drone-dji:FlightXSpeed": "0.0", "@drone-dji:FlightYSpeed": "0.0", "@drone-dji:FlightZSpeed": "0.0", "@drone-dji:GpsLongitude": "-43.182388031", "@drone-dji:LensPosition": "132", "@drone-dji:GimbalReverse": "0", "@drone-dji:SurveyingMode": "0", "@drone-dji:FlightYawDegree": "+49.90", "@drone-dji:GimbalYawDegree": "+67.90", "@drone-dji:LensTemperature": "40.600000", "@drone-dji:WhiteBalanceCCT": "5500", "@drone-dji:AbsoluteAltitude": "+119.444", "@drone-dji:FlightRollDegree": "+0.80", "@drone-dji:GimbalRollDegree": "+0.00", "@drone-dji:RelativeAltitude": "+70.400", "@drone-dji:FlightPitchDegree": "-1.40", "@drone-dji:GimbalPitchDegree": "-90.00", "@drone-dji:SensorTemperature": "43.0", "@drone-dji:CameraSerialNumber": "86LFN1C2S00D2C", "@drone-dji:LensInfinitePosition": "133"}}, "@xmlns:x": "adobe:ns:meta/"}	\N	11h
\.


--
-- Data for Name: images; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.images (id, original_filename, storage_path, status, task_value, uploader_id, reserver_id, reserved_at, created_at, updated_at, max_annotators, head_count, reservation_expires_at) FROM stdin;
20	DJI_20260301110317_0046_D_r2_c1.jpg	storage/uploads/images/20260327020258_img54_r2c1_309ec7698ede3190.jpg	0	5.00	1	\N	\N	2026-03-27 02:03:42.693878	2026-03-27 02:03:42.693878	1	67	\N
21	DJI_20260301110317_0046_D_r2_c2.jpg	storage/uploads/images/20260327020258_img54_r2c2_baff9f8d0f1095c4.jpg	0	40.00	1	\N	\N	2026-03-27 02:03:56.58582	2026-03-27 02:03:56.58582	1	576	\N
6	DJI_20260301123303_0112_D_r1_c2.jpg	storage/uploads/images/20260327014645_img68_r1c2_db1fd42186c17c6f.jpg	0	60.00	1	\N	\N	2026-03-27 01:47:07.269343	2026-03-27 01:47:07.269343	1	884	\N
8	DJI_20260301123303_0112_D_r2_c2.jpg	storage/uploads/images/20260327014645_img68_r2c2_22bb0d1f53a34155.jpg	0	50.00	1	\N	\N	2026-03-27 01:47:49.79807	2026-03-27 01:47:49.79807	1	711	\N
9	DJI_20260301120431_0099_D_r1_c1.jpg	storage/uploads/images/20260327014957_img66_r1c1_15d08d8c8ec1cf04.jpg	0	40.00	1	\N	\N	2026-03-27 01:49:57.833849	2026-03-27 01:49:57.833849	1	604	\N
11	DJI_20260301120354_0095_D_r1_c2.jpg	storage/uploads/images/20260327015154_img65_r1c2_b222d1f26b4f4133.jpg	0	75.00	1	\N	\N	2026-03-27 01:52:19.045771	2026-03-27 01:52:19.045771	1	1046	\N
12	DJI_20260301120354_0095_D_r2_c1.jpg	storage/uploads/images/20260327015154_img65_r2c1_eabf6fb284682ac1.jpg	0	20.00	1	\N	\N	2026-03-27 01:52:41.56236	2026-03-27 01:52:41.56236	1	265	\N
13	DJI_20260301120354_0095_D_r2_c2.jpg	storage/uploads/images/20260327015154_img65_r2c2_d48c45b38bb144a5.jpg	0	50.00	1	\N	\N	2026-03-27 01:53:05.052116	2026-03-27 01:53:05.052116	1	702	\N
14	DJI_20260301114859_0083_D_r1_c1.jpg	storage/uploads/images/20260327015438_img63_r1c1_6700a3c0066dca05.jpg	0	50.00	1	\N	\N	2026-03-27 01:54:38.988322	2026-03-27 01:54:38.988322	1	698	\N
15	DJI_20260301112326_0066_D_r1_c1.jpg	storage/uploads/images/20260327015738_img59_r1c1_eb1b698a25940b8d.jpg	0	75.00	1	\N	\N	2026-03-27 01:57:39.026174	2026-03-27 01:57:39.026174	1	1064	\N
16	DJI_20260301110351_0050_D_r1_c1.jpg	storage/uploads/images/20260327015937_img55_r1c1_d5415798c976e18f.jpg	0	60.00	1	\N	\N	2026-03-27 01:59:37.786234	2026-03-27 01:59:37.786234	1	861	\N
17	DJI_20260301110317_0046_D_r1_c1.jpg	storage/uploads/images/20260327020258_img54_r1c1_d709ad5be5fc956d.jpg	0	30.00	1	\N	\N	2026-03-27 02:02:59.242968	2026-03-27 02:02:59.242968	1	426	\N
18	DJI_20260301110317_0046_D_r1_c2.jpg	storage/uploads/images/20260327020258_img54_r1c2_f32d05e762f157e3.jpg	0	40.00	1	\N	\N	2026-03-27 02:03:14.465546	2026-03-27 02:03:14.465546	1	580	\N
19	DJI_20260301110317_0046_D_r1_c3.jpg	storage/uploads/images/20260327020258_img54_r1c3_693df05201ab636d.jpg	0	10.00	1	\N	\N	2026-03-27 02:03:28.098299	2026-03-27 02:03:28.098299	1	153	\N
22	DJI_20260301110317_0046_D_r2_c3.jpg	storage/uploads/images/20260327020258_img54_r2c3_e459659e2b107c4f.jpg	0	35.00	1	\N	\N	2026-03-27 02:04:10.071149	2026-03-27 02:04:10.071149	1	495	\N
23	DJI_20260301110317_0046_D_r3_c1.jpg	storage/uploads/images/20260327020258_img54_r3c1_6118978cb7ceb2fa.jpg	0	5.00	1	\N	\N	2026-03-27 02:04:24.456225	2026-03-27 02:04:24.456225	1	65	\N
24	DJI_20260301110317_0046_D_r3_c2.jpg	storage/uploads/images/20260327020258_img54_r3c2_118b1be873b38d9a.jpg	0	15.00	1	\N	\N	2026-03-27 02:04:37.404319	2026-03-27 02:04:37.404319	1	189	\N
25	DJI_20260301110317_0046_D_r3_c3.jpg	storage/uploads/images/20260327020258_img54_r3c3_147e4f043bf9da16.jpg	0	15.00	1	\N	\N	2026-03-27 02:04:51.055825	2026-03-27 02:04:51.055825	1	199	\N
26	DJI_20260301103427_0037_D_r1_c1.jpg	storage/uploads/images/20260327190534_img52_r1c1_3a289c189e50b1d1.jpg	0	70.00	1	\N	\N	2026-03-27 19:05:35.355977	2026-03-27 19:05:35.355977	1	1012	\N
7	DJI_20260301123303_0112_D_r2_c1.jpg	storage/uploads/images/20260327014645_img68_r2c1_6d36bc564b7d8ec3.jpg	4	20.00	1	7	2026-03-27 02:05:53.585361	2026-03-27 01:47:27.934655	2026-03-27 19:14:54.001323	1	311	2026-03-29 02:15:57.122064
10	DJI_20260301120354_0095_D_r1_c1.jpg	storage/uploads/images/20260327015154_img65_r1c1_297abd894baed8eb.jpg	7	45.00	1	\N	\N	2026-03-27 01:51:54.272367	2026-03-27 19:18:52.674649	1	616	\N
5	DJI_20260301123303_0112_D_r1_c1.jpg	storage/uploads/images/20260327014645_img68_r1c1_71d7bc18e45595b6.jpg	1	35.00	1	7	2026-03-27 19:19:07.042849	2026-03-27 01:46:46.01739	2026-03-27 19:19:21.710364	1	496	2026-03-29 19:19:21.706088
\.


--
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.reviews (id, annotation_id, reviewer_id, status, comment, reviewed_at, created_at, updated_at) FROM stdin;
1	1	8	0	\N	\N	2026-03-27 19:14:53.985876	2026-03-27 19:14:53.985876
2	2	8	1	\N	\N	2026-03-27 19:15:44.238947	2026-03-27 19:15:44.238947
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.schema_migrations (version) FROM stdin;
20260323150000
20260323133000
20260323123000
20260322223000
20260322191500
20260321230000
20260321224500
20260321213000
20260321201000
20260320153000
20260320143000
20260320030000
20260320020000
20260320010000
20260320000000
20260319223000
20260319193000
20260319190000
20260317154749
20260317154559
20260317140418
20260317004659
20260317001617
20260317001546
20260317001514
20260317001434
20260317001354
\.


--
-- Data for Name: tile_point_sets; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.tile_point_sets (id, tile_id, axis, points, created_at, updated_at, finalized_at) FROM stdin;
1	7	image	[{"x": 706.88, "y": 99.26, "id": 1}, {"x": 701.88, "y": 81.76, "id": 2}, {"x": 721.88, "y": 75.51, "id": 3}, {"x": 770.63, "y": 39.26, "id": 4}, {"x": 786.88, "y": 46.76, "id": 5}, {"x": 674.38, "y": 21.76, "id": 6}, {"x": 670.63, "y": 45.51, "id": 7}, {"x": 675.63, "y": 133.01, "id": 8}, {"x": 793.13, "y": 183.01, "id": 9}, {"x": 699.38, "y": 246.76, "id": 10}, {"x": 1178.13, "y": 19.26, "id": 11}, {"x": 1176.88, "y": 59.26, "id": 12}, {"x": 1171.88, "y": 39.26, "id": 13}, {"x": 1216.88, "y": 45.51, "id": 14}, {"x": 1205.63, "y": 86.76, "id": 15}, {"x": 1199.38, "y": 121.76, "id": 16}, {"x": 1270.63, "y": 48.01, "id": 17}, {"x": 1283.13, "y": 71.76, "id": 18}, {"x": 1259.38, "y": 124.26, "id": 19}, {"x": 1289.38, "y": 181.76, "id": 20}, {"x": 1380.63, "y": 146.76, "id": 21}, {"x": 1355.63, "y": 40.51, "id": 22}, {"x": 1399.38, "y": 28.01, "id": 23}, {"x": 1429.38, "y": 34.26, "id": 24}, {"x": 1439.38, "y": 13.01, "id": 25}, {"x": 1388.13, "y": 81.76, "id": 26}, {"x": 1409.38, "y": 84.26, "id": 27}, {"x": 1413.13, "y": 186.76, "id": 28}, {"x": 1350.63, "y": 228.01, "id": 29}, {"x": 1350.63, "y": 248.01, "id": 30}, {"x": 1273.13, "y": 233.01, "id": 31}, {"x": 1293.13, "y": 340.51, "id": 32}, {"x": 1301.88, "y": 361.76, "id": 33}, {"x": 1315.63, "y": 378.01, "id": 34}, {"x": 1348.13, "y": 348.01, "id": 35}, {"x": 1356.88, "y": 379.26, "id": 36}, {"x": 1343.13, "y": 434.26, "id": 37}, {"x": 1348.13, "y": 459.26, "id": 38}, {"x": 1283.13, "y": 445.51, "id": 39}, {"x": 1260.63, "y": 425.51, "id": 40}, {"x": 1224.38, "y": 505.51, "id": 41}, {"x": 1249.38, "y": 526.76, "id": 42}, {"x": 1273.13, "y": 568.01, "id": 43}, {"x": 876.88, "y": 784.26, "id": 44}, {"x": 889.38, "y": 805.51, "id": 45}, {"x": 924.38, "y": 804.26, "id": 46}, {"x": 928.13, "y": 726.76, "id": 47}, {"x": 911.88, "y": 699.26, "id": 48}, {"x": 989.38, "y": 553.01, "id": 49}, {"x": 996.88, "y": 538.01, "id": 50}, {"x": 1080.63, "y": 515.51, "id": 51}, {"x": 1088.13, "y": 538.01, "id": 52}, {"x": 1110.63, "y": 544.26, "id": 53}, {"x": 1120.63, "y": 518.01, "id": 54}, {"x": 1090.63, "y": 491.76, "id": 55}, {"x": 1119.38, "y": 470.51, "id": 56}, {"x": 1091.88, "y": 449.26, "id": 57}, {"x": 1119.38, "y": 434.26, "id": 58}, {"x": 1043.13, "y": 423.01, "id": 59}, {"x": 1015.63, "y": 436.76, "id": 60}, {"x": 971.88, "y": 508.01, "id": 61}, {"x": 900.63, "y": 433.01, "id": 62}, {"x": 1316.88, "y": 540.51, "id": 63}, {"x": 1364.38, "y": 520.51, "id": 64}, {"x": 1370.63, "y": 498.01, "id": 65}, {"x": 1376.88, "y": 478.01, "id": 66}, {"x": 1410.63, "y": 540.51, "id": 67}, {"x": 1439.38, "y": 551.76, "id": 68}, {"x": 1369.38, "y": 581.76, "id": 69}, {"x": 1363.13, "y": 599.26, "id": 70}, {"x": 1373.13, "y": 618.01, "id": 71}, {"x": 1384.38, "y": 545.51, "id": 72}, {"x": 1380.63, "y": 666.76, "id": 73}, {"x": 1383.13, "y": 686.76, "id": 74}, {"x": 1439.38, "y": 718.01, "id": 75}, {"x": 1463.13, "y": 711.76, "id": 76}, {"x": 1345.63, "y": 740.51, "id": 77}, {"x": 1294.38, "y": 844.26, "id": 78}, {"x": 1310.63, "y": 863.01, "id": 79}, {"x": 1054.38, "y": 751.76, "id": 80}, {"x": 1069.38, "y": 770.51, "id": 81}, {"x": 1120.63, "y": 748.01, "id": 82}, {"x": 1115.63, "y": 776.76, "id": 83}, {"x": 1148.13, "y": 775.51, "id": 84}, {"x": 1154.38, "y": 733.01, "id": 85}, {"x": 1169.38, "y": 751.76, "id": 86}, {"x": 1125.63, "y": 664.26, "id": 87}, {"x": 943.13, "y": 963.01, "id": 88}, {"x": 933.13, "y": 914.26, "id": 89}, {"x": 904.38, "y": 906.76, "id": 90}, {"x": 911.88, "y": 883.01, "id": 91}, {"x": 1315.63, "y": 996.76, "id": 92}, {"x": 1328.13, "y": 1005.51, "id": 93}, {"x": 1350.63, "y": 1094.26, "id": 94}, {"x": 1344.38, "y": 1203.01, "id": 95}, {"x": 1423.13, "y": 1210.51, "id": 96}, {"x": 1378.13, "y": 1240.51, "id": 97}, {"x": 1411.88, "y": 1243.01, "id": 98}, {"x": 1246.88, "y": 1470.51, "id": 99}, {"x": 1480.63, "y": 313.01, "id": 100}, {"x": 1484.38, "y": 34.26, "id": 101}, {"x": 1501.88, "y": 49.26, "id": 102}, {"x": 1555.63, "y": 4.26, "id": 103}, {"x": 1536.88, "y": 78.01, "id": 104}, {"x": 1514.38, "y": 100.51, "id": 105}, {"x": 1596.88, "y": 70.51, "id": 106}, {"x": 1610.63, "y": 90.51, "id": 107}, {"x": 1696.88, "y": 40.51, "id": 108}, {"x": 1728.13, "y": 58.01, "id": 109}, {"x": 1718.13, "y": 78.01, "id": 110}, {"x": 1750.63, "y": 60.51, "id": 111}, {"x": 1765.63, "y": 20.51, "id": 112}, {"x": 1685.63, "y": 149.26, "id": 113}, {"x": 1678.13, "y": 136.76, "id": 114}, {"x": 1671.88, "y": 186.76, "id": 115}, {"x": 1641.88, "y": 216.76, "id": 116}, {"x": 1609.38, "y": 161.76, "id": 117}, {"x": 1608.13, "y": 243.01, "id": 118}, {"x": 1555.63, "y": 306.76, "id": 119}, {"x": 1565.63, "y": 341.76, "id": 120}, {"x": 1560.63, "y": 354.26, "id": 121}, {"x": 1591.88, "y": 350.51, "id": 122}, {"x": 1553.13, "y": 408.01, "id": 123}, {"x": 1579.38, "y": 425.51, "id": 124}, {"x": 1591.88, "y": 433.01, "id": 125}, {"x": 1499.38, "y": 624.26, "id": 126}, {"x": 1510.63, "y": 643.01, "id": 127}, {"x": 1533.13, "y": 659.26, "id": 128}, {"x": 1641.88, "y": 519.26, "id": 129}, {"x": 1679.38, "y": 535.51, "id": 130}, {"x": 1691.88, "y": 546.76, "id": 131}, {"x": 1686.88, "y": 444.26, "id": 132}, {"x": 1664.38, "y": 438.01, "id": 133}, {"x": 1663.13, "y": 411.76, "id": 134}, {"x": 1726.88, "y": 415.51, "id": 135}, {"x": 1489.38, "y": 999.26, "id": 136}, {"x": 1541.88, "y": 990.51, "id": 137}, {"x": 1559.38, "y": 1004.26, "id": 138}, {"x": 1605.63, "y": 1046.76, "id": 139}, {"x": 1608.13, "y": 1070.51, "id": 140}, {"x": 1624.38, "y": 1101.76, "id": 141}, {"x": 1636.88, "y": 1063.01, "id": 142}, {"x": 1631.88, "y": 1164.26, "id": 143}, {"x": 1570.63, "y": 1209.26, "id": 144}, {"x": 1773.13, "y": 1465.51, "id": 145}, {"x": 1808.13, "y": 1446.76, "id": 146}, {"x": 1900.63, "y": 1330.51, "id": 147}, {"x": 1886.88, "y": 1316.76, "id": 148}, {"x": 1951.88, "y": 1354.26, "id": 149}, {"x": 1958.13, "y": 1143.01, "id": 150}, {"x": 1991.88, "y": 1141.76, "id": 151}, {"x": 1940.63, "y": 1138.01, "id": 152}, {"x": 1966.88, "y": 1114.26, "id": 153}, {"x": 1914.38, "y": 1129.26, "id": 154}, {"x": 1778.13, "y": 1143.01, "id": 155}, {"x": 1758.13, "y": 1133.01, "id": 156}, {"x": 1719.38, "y": 1130.51, "id": 157}, {"x": 1814.38, "y": 1071.76, "id": 158}, {"x": 1814.38, "y": 1110.51, "id": 159}, {"x": 1874.38, "y": 1055.51, "id": 160}, {"x": 1844.38, "y": 1066.76, "id": 161}, {"x": 1896.88, "y": 1008.01, "id": 162}, {"x": 1848.13, "y": 960.51, "id": 163}, {"x": 1823.13, "y": 930.51, "id": 164}, {"x": 1800.63, "y": 928.01, "id": 165}, {"x": 1780.63, "y": 908.01, "id": 166}, {"x": 1733.13, "y": 919.26, "id": 167}, {"x": 1718.13, "y": 910.51, "id": 168}, {"x": 1889.38, "y": 974.26, "id": 169}, {"x": 1896.88, "y": 950.51, "id": 170}, {"x": 1891.88, "y": 1409.26, "id": 171}, {"x": 1521.88, "y": 728.01, "id": 172}, {"x": 1534.38, "y": 741.76, "id": 173}, {"x": 1640.63, "y": 724.26, "id": 174}, {"x": 1664.38, "y": 733.01, "id": 175}, {"x": 1709.38, "y": 796.76, "id": 176}, {"x": 1751.88, "y": 810.51, "id": 177}, {"x": 1774.38, "y": 848.01, "id": 178}, {"x": 1780.63, "y": 785.51, "id": 179}, {"x": 1771.88, "y": 753.01, "id": 180}, {"x": 1875.63, "y": 803.01, "id": 181}, {"x": 1884.38, "y": 895.51, "id": 182}, {"x": 1774.38, "y": 720.51, "id": 183}, {"x": 1766.88, "y": 679.26, "id": 184}, {"x": 1743.13, "y": 661.76, "id": 185}, {"x": 1773.13, "y": 609.26, "id": 186}, {"x": 1771.88, "y": 579.26, "id": 187}, {"x": 1738.13, "y": 600.51, "id": 188}, {"x": 1725.63, "y": 580.51, "id": 189}, {"x": 1769.38, "y": 533.01, "id": 190}, {"x": 1741.88, "y": 533.01, "id": 191}, {"x": 1883.13, "y": 595.51, "id": 192}, {"x": 1888.13, "y": 628.01, "id": 193}, {"x": 1888.13, "y": 666.76, "id": 194}, {"x": 1934.38, "y": 695.51, "id": 195}, {"x": 1965.63, "y": 690.51, "id": 196}, {"x": 1965.63, "y": 784.26, "id": 197}, {"x": 1904.38, "y": 766.76, "id": 198}, {"x": 1886.88, "y": 754.26, "id": 199}, {"x": 2020.63, "y": 846.76, "id": 200}, {"x": 1975.63, "y": 518.01, "id": 201}, {"x": 1885.63, "y": 485.51, "id": 202}, {"x": 1875.63, "y": 466.76, "id": 203}, {"x": 1780.63, "y": 496.76, "id": 204}, {"x": 1770.63, "y": 469.26, "id": 205}, {"x": 1766.88, "y": 440.51, "id": 206}, {"x": 1761.88, "y": 413.01, "id": 207}, {"x": 1764.38, "y": 353.01, "id": 208}, {"x": 1768.13, "y": 340.51, "id": 209}, {"x": 1733.13, "y": 339.26, "id": 210}, {"x": 1733.13, "y": 315.51, "id": 211}, {"x": 1700.63, "y": 234.26, "id": 212}, {"x": 1675.63, "y": 296.76, "id": 213}, {"x": 1708.13, "y": 293.01, "id": 214}, {"x": 1703.13, "y": 316.76, "id": 215}, {"x": 1729.38, "y": 255.51, "id": 216}, {"x": 1740.63, "y": 269.26, "id": 217}, {"x": 1763.13, "y": 263.01, "id": 218}, {"x": 1769.38, "y": 283.01, "id": 219}, {"x": 1771.88, "y": 305.51, "id": 220}, {"x": 1758.13, "y": 224.26, "id": 221}, {"x": 1733.13, "y": 188.01, "id": 222}, {"x": 1761.88, "y": 168.01, "id": 223}, {"x": 1765.63, "y": 200.51, "id": 224}, {"x": 1738.13, "y": 160.51, "id": 225}, {"x": 1763.13, "y": 140.51, "id": 226}, {"x": 1768.13, "y": 109.26, "id": 227}, {"x": 1764.38, "y": 90.51, "id": 228}, {"x": 1870.63, "y": 26.76, "id": 229}, {"x": 1874.38, "y": 59.26, "id": 230}, {"x": 1871.88, "y": 83.01, "id": 231}, {"x": 1890.63, "y": 88.01, "id": 232}, {"x": 1884.38, "y": 105.51, "id": 233}, {"x": 1876.88, "y": 120.51, "id": 234}, {"x": 1869.38, "y": 158.01, "id": 235}, {"x": 1874.38, "y": 183.01, "id": 236}, {"x": 1919.38, "y": 29.26, "id": 237}, {"x": 1989.38, "y": 46.76, "id": 238}, {"x": 1976.88, "y": 41.76, "id": 239}, {"x": 2034.38, "y": 30.51, "id": 240}, {"x": 1971.88, "y": 214.26, "id": 241}, {"x": 1938.13, "y": 233.01, "id": 242}, {"x": 1871.88, "y": 284.26, "id": 243}, {"x": 1876.88, "y": 313.01, "id": 244}, {"x": 1880.63, "y": 333.01, "id": 245}, {"x": 1878.13, "y": 373.01, "id": 246}, {"x": 1878.13, "y": 388.01, "id": 247}, {"x": 1879.38, "y": 425.51, "id": 248}, {"x": 1949.38, "y": 400.51, "id": 249}, {"x": 1934.38, "y": 368.01, "id": 250}, {"x": 1956.88, "y": 339.26, "id": 251}, {"x": 1940.63, "y": 325.51, "id": 252}, {"x": 1979.38, "y": 260.51, "id": 253}, {"x": 2019.38, "y": 269.26, "id": 254}, {"x": 2019.38, "y": 300.51, "id": 255}, {"x": 1994.38, "y": 346.76, "id": 256}, {"x": 1996.88, "y": 371.76, "id": 257}, {"x": 1984.38, "y": 435.51, "id": 258}, {"x": 1959.38, "y": 433.01, "id": 259}, {"x": 1923.13, "y": 463.01, "id": 260}, {"x": 1910.63, "y": 496.76, "id": 261}, {"x": 1885.63, "y": 556.76, "id": 262}, {"x": 1870.63, "y": 529.26, "id": 263}, {"x": 1973.13, "y": 465.51, "id": 264}, {"x": 2014.38, "y": 373.01, "id": 265}, {"x": 1886.88, "y": 861.76, "id": 266}, {"x": 1890.63, "y": 841.76, "id": 267}, {"x": 1296.88, "y": 95.51, "id": 268}, {"x": 771.88, "y": 221.76, "id": 269}, {"x": 1314.38, "y": 11.76, "id": 270}, {"x": 1325.63, "y": 33.01, "id": 271}, {"x": 2005.63, "y": 183.01, "id": 272}, {"x": 2045.63, "y": 136.76, "id": 273}, {"x": 2044.38, "y": 90.51, "id": 274}, {"x": 1700.63, "y": 1049.26, "id": 275}, {"x": 1381.88, "y": 1215.51, "id": 276}, {"x": 1878.13, "y": 231.76, "id": 277}]	2026-03-27 02:15:55.800248	2026-03-27 02:15:57.721032	2026-03-27 02:15:57.712409
3	10	image	[{"x": 907.03, "y": 708.45, "id": 1}, {"x": 933.59, "y": 672.51, "id": 2}, {"x": 938.28, "y": 702.2, "id": 3}, {"x": 725.78, "y": 695.95, "id": 4}, {"x": 728.91, "y": 769.38, "id": 5}, {"x": 735.16, "y": 795.95, "id": 6}, {"x": 783.59, "y": 674.07, "id": 7}, {"x": 817.97, "y": 650.63, "id": 8}, {"x": 878.91, "y": 619.38, "id": 9}, {"x": 894.53, "y": 625.63, "id": 10}, {"x": 858.59, "y": 589.7, "id": 11}, {"x": 896.09, "y": 528.76, "id": 12}, {"x": 924.22, "y": 547.51, "id": 13}, {"x": 946.09, "y": 552.2, "id": 14}, {"x": 957.03, "y": 522.51, "id": 15}]	2026-03-27 19:11:05.916941	2026-03-27 19:11:05.916941	\N
2	5	image	[{"x": 298.5, "y": 1294.41, "id": 1}, {"x": 295.5, "y": 1255.41, "id": 2}, {"x": 296.5, "y": 1221.41, "id": 3}, {"x": 394.5, "y": 1263.41, "id": 4}, {"x": 452.5, "y": 1212.41, "id": 5}, {"x": 297.5, "y": 1104.41, "id": 6}, {"x": 297.5, "y": 1089.41, "id": 7}, {"x": 391.5, "y": 1059.41, "id": 8}, {"x": 419.5, "y": 995.41, "id": 9}, {"x": 452.5, "y": 994.41, "id": 10}, {"x": 453.5, "y": 1021.41, "id": 11}, {"x": 273.5, "y": 932.41, "id": 12}, {"x": 293.5, "y": 1004.41, "id": 13}, {"x": 273.5, "y": 887.41, "id": 14}, {"x": 357.5, "y": 877.41, "id": 15}, {"x": 429.5, "y": 810.41, "id": 16}, {"x": 584.5, "y": 868.41, "id": 17}, {"x": 628.5, "y": 849.41, "id": 18}, {"x": 623.5, "y": 779.41, "id": 19}, {"x": 666.5, "y": 801.41, "id": 20}, {"x": 680.5, "y": 747.41, "id": 21}, {"x": 696.5, "y": 726.41, "id": 22}, {"x": 704.5, "y": 864.41, "id": 23}, {"x": 753.5, "y": 852.41, "id": 24}, {"x": 733.5, "y": 959.41, "id": 25}, {"x": 665.5, "y": 919.41, "id": 26}, {"x": 582.5, "y": 1006.41, "id": 27}, {"x": 572.5, "y": 1043.41, "id": 28}, {"x": 596.5, "y": 1199.41, "id": 29}, {"x": 73.5, "y": 1429.41, "id": 30}, {"x": 82.5, "y": 1459.41, "id": 31}, {"x": 381.5, "y": 1442.41, "id": 32}, {"x": 409.5, "y": 1460.41, "id": 33}, {"x": 434.5, "y": 1408.41, "id": 34}, {"x": 409.5, "y": 1385.41, "id": 35}, {"x": 429.5, "y": 1373.41, "id": 36}, {"x": 464.5, "y": 1357.41, "id": 37}, {"x": 492.5, "y": 1346.41, "id": 38}, {"x": 483.5, "y": 1368.41, "id": 39}, {"x": 280.5, "y": 1477.41, "id": 40}, {"x": 693.5, "y": 1328.41, "id": 41}, {"x": 688.5, "y": 1289.41, "id": 42}, {"x": 731.5, "y": 1288.41, "id": 43}, {"x": 722.5, "y": 1269.41, "id": 44}, {"x": 783.5, "y": 1253.41, "id": 45}, {"x": 799.5, "y": 1240.41, "id": 46}, {"x": 801.5, "y": 1280.41, "id": 47}, {"x": 787.5, "y": 1204.41, "id": 48}, {"x": 845.5, "y": 1189.41, "id": 49}, {"x": 882.5, "y": 1190.41, "id": 50}, {"x": 909.5, "y": 1180.41, "id": 51}, {"x": 922.5, "y": 1173.41, "id": 52}, {"x": 915.5, "y": 1149.41, "id": 53}, {"x": 859.5, "y": 1150.41, "id": 54}, {"x": 846.5, "y": 1124.41, "id": 55}, {"x": 811.5, "y": 1094.41, "id": 56}, {"x": 703.5, "y": 1093.41, "id": 57}, {"x": 683.5, "y": 1071.41, "id": 58}, {"x": 653.5, "y": 1038.41, "id": 59}, {"x": 727.5, "y": 983.41, "id": 60}, {"x": 751.5, "y": 980.41, "id": 61}, {"x": 814.5, "y": 980.41, "id": 62}, {"x": 820.5, "y": 950.41, "id": 63}, {"x": 831.5, "y": 931.41, "id": 64}, {"x": 824.5, "y": 915.41, "id": 65}, {"x": 852.5, "y": 929.41, "id": 66}, {"x": 837.5, "y": 886.41, "id": 67}, {"x": 801.5, "y": 831.41, "id": 68}, {"x": 815.5, "y": 807.41, "id": 69}, {"x": 791.5, "y": 765.41, "id": 70}, {"x": 883.5, "y": 723.41, "id": 71}, {"x": 893.5, "y": 713.41, "id": 72}, {"x": 899.5, "y": 773.41, "id": 73}, {"x": 882.5, "y": 798.41, "id": 74}, {"x": 874.5, "y": 838.41, "id": 75}, {"x": 856.5, "y": 863.41, "id": 76}, {"x": 880.5, "y": 868.41, "id": 77}, {"x": 815.5, "y": 868.41, "id": 78}, {"x": 941.5, "y": 832.41, "id": 79}, {"x": 921.5, "y": 826.41, "id": 80}, {"x": 970.5, "y": 799.41, "id": 81}, {"x": 993.5, "y": 748.41, "id": 82}, {"x": 1026.5, "y": 733.41, "id": 83}, {"x": 993.5, "y": 685.41, "id": 84}, {"x": 1019.5, "y": 669.41, "id": 85}, {"x": 972.5, "y": 645.41, "id": 86}, {"x": 891.5, "y": 1094.41, "id": 87}, {"x": 931.5, "y": 1094.41, "id": 88}, {"x": 972.5, "y": 1115.41, "id": 89}, {"x": 979.5, "y": 1136.41, "id": 90}, {"x": 951.5, "y": 1154.41, "id": 91}, {"x": 981.5, "y": 1169.41, "id": 92}, {"x": 996.5, "y": 1097.41, "id": 93}, {"x": 937.5, "y": 1072.41, "id": 94}, {"x": 945.5, "y": 1052.41, "id": 95}, {"x": 913.5, "y": 1025.41, "id": 96}, {"x": 905.5, "y": 1051.41, "id": 97}, {"x": 894.5, "y": 1043.41, "id": 98}, {"x": 876.5, "y": 1021.41, "id": 99}, {"x": 863.5, "y": 994.41, "id": 100}, {"x": 872.5, "y": 945.41, "id": 101}, {"x": 883.5, "y": 956.41, "id": 102}, {"x": 912.5, "y": 930.41, "id": 103}, {"x": 865.5, "y": 908.41, "id": 104}, {"x": 990.5, "y": 920.41, "id": 105}, {"x": 970.5, "y": 893.41, "id": 106}, {"x": 931.5, "y": 875.41, "id": 107}, {"x": 972.5, "y": 874.41, "id": 108}, {"x": 929.5, "y": 892.41, "id": 109}, {"x": 986.5, "y": 858.41, "id": 110}, {"x": 1007.5, "y": 840.41, "id": 111}, {"x": 1011.5, "y": 872.41, "id": 112}, {"x": 1056.5, "y": 839.41, "id": 113}, {"x": 1066.5, "y": 814.41, "id": 114}, {"x": 1105.5, "y": 774.41, "id": 115}, {"x": 1087.5, "y": 725.41, "id": 116}, {"x": 1062.5, "y": 713.41, "id": 117}, {"x": 688.5, "y": 1497.41, "id": 118}, {"x": 727.5, "y": 1494.41, "id": 119}, {"x": 669.5, "y": 1483.41, "id": 120}, {"x": 1070.5, "y": 590.41, "id": 121}, {"x": 1006.5, "y": 606.41, "id": 122}, {"x": 940.5, "y": 656.41, "id": 123}, {"x": 1149.5, "y": 582.41, "id": 124}, {"x": 1078.5, "y": 570.41, "id": 125}, {"x": 1098.5, "y": 569.41, "id": 126}, {"x": 1255.5, "y": 530.41, "id": 127}, {"x": 1237.5, "y": 484.41, "id": 128}, {"x": 1296.5, "y": 490.41, "id": 129}, {"x": 1304.5, "y": 529.41, "id": 130}, {"x": 1336.5, "y": 466.41, "id": 131}, {"x": 1333.5, "y": 491.41, "id": 132}, {"x": 1307.5, "y": 551.41, "id": 133}, {"x": 1333.5, "y": 557.41, "id": 134}, {"x": 1235.5, "y": 609.41, "id": 135}, {"x": 1253.5, "y": 608.41, "id": 136}, {"x": 1224.5, "y": 627.41, "id": 137}, {"x": 1238.5, "y": 650.41, "id": 138}, {"x": 1213.5, "y": 654.41, "id": 139}, {"x": 1280.5, "y": 623.41, "id": 140}, {"x": 1314.5, "y": 611.41, "id": 141}, {"x": 1328.5, "y": 620.41, "id": 142}, {"x": 1357.5, "y": 606.41, "id": 143}, {"x": 1378.5, "y": 600.41, "id": 144}, {"x": 1393.5, "y": 591.41, "id": 145}, {"x": 1421.5, "y": 576.41, "id": 146}, {"x": 1442.5, "y": 557.41, "id": 147}, {"x": 1459.5, "y": 546.41, "id": 148}, {"x": 1429.5, "y": 523.41, "id": 149}, {"x": 1413.5, "y": 534.41, "id": 150}, {"x": 1116.5, "y": 609.41, "id": 151}, {"x": 1137.5, "y": 624.41, "id": 152}, {"x": 1113.5, "y": 841.41, "id": 153}, {"x": 1102.5, "y": 889.41, "id": 154}, {"x": 1055.68, "y": 974.98, "id": 155}, {"x": 1017.28, "y": 973.7, "id": 156}, {"x": 1058.24, "y": 1072.26, "id": 157}, {"x": 1060.16, "y": 1097.22, "id": 158}, {"x": 1081.92, "y": 1106.18, "id": 159}, {"x": 1141.44, "y": 1095.3, "id": 160}, {"x": 1030.08, "y": 1151.62, "id": 161}, {"x": 1073.6, "y": 1221.38, "id": 162}, {"x": 1067.2, "y": 1236.1, "id": 163}, {"x": 1195.84, "y": 1188.1, "id": 164}, {"x": 1184.32, "y": 1266.82, "id": 165}, {"x": 1193.92, "y": 1289.22, "id": 166}, {"x": 1250.24, "y": 1220.74, "id": 167}, {"x": 1258.56, "y": 1243.14, "id": 168}, {"x": 1246.4, "y": 1311.62, "id": 169}, {"x": 1250.24, "y": 1336.58, "id": 170}, {"x": 1266.24, "y": 1357.06, "id": 171}, {"x": 1247.68, "y": 1383.94, "id": 172}, {"x": 1195.84, "y": 1399.94, "id": 173}, {"x": 1197.12, "y": 1416.58, "id": 174}, {"x": 1218.24, "y": 1443.46, "id": 175}, {"x": 1218.88, "y": 1454.98, "id": 176}, {"x": 1240.0, "y": 1518.98, "id": 177}, {"x": 1256.64, "y": 1463.3, "id": 178}, {"x": 1271.36, "y": 1483.78, "id": 179}, {"x": 1300.8, "y": 1494.02, "id": 180}, {"x": 1328.32, "y": 1490.18, "id": 181}, {"x": 1353.92, "y": 1496.58, "id": 182}, {"x": 1378.24, "y": 1417.86, "id": 183}, {"x": 1326.4, "y": 1429.38, "id": 184}, {"x": 1336.0, "y": 1454.34, "id": 185}, {"x": 1391.04, "y": 1424.26, "id": 186}, {"x": 1433.28, "y": 1410.82, "id": 187}, {"x": 1397.44, "y": 1498.5, "id": 188}, {"x": 1474.88, "y": 1497.86, "id": 189}, {"x": 1517.12, "y": 1441.54, "id": 190}, {"x": 1433.5, "y": 402.41, "id": 191}, {"x": 1390.5, "y": 362.41, "id": 192}, {"x": 1381.5, "y": 340.41, "id": 193}, {"x": 1392.5, "y": 309.41, "id": 194}, {"x": 1426.5, "y": 297.41, "id": 195}]	2026-03-27 13:19:59.870698	2026-03-27 19:19:21.69465	\N
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: zencrowd_admin
--

COPY public.users (id, email, name, role, created_at, updated_at, password_digest, blocked, requested_payment_reais, requested_payment_at) FROM stdin;
1	admin@admin.br	Admin	0	2026-03-26 13:40:52.260719	2026-03-26 13:40:52.260719	$2a$12$EBC4KFvj.5CLQIHdioqdFeqng97TWgR6twZpRKHsBw1yzYs6PVKR.	f	0.00	\N
2	bhcorreia11@gmail.com	Bruno Correia	0	2026-03-26 14:16:40.625198	2026-03-26 14:16:40.625198	$2a$12$gss.KNnERYgjHi0bE2AtsONGe.UCIxuFaF7zm.Grn6z7FRVl9XNe.	f	0.00	\N
3	guilhermesecundo@usp.br	Guilherme Secundo	1	2026-03-26 14:39:54.522055	2026-03-26 14:39:54.522055	$2a$12$UcZFs8cDOJ9ZcVlwyzGZwu5aqOscdvLTXFx8SmCd2bKHb8wGBHIIS	f	0.00	\N
4	biaoliveirabea@outlook.com	Beatriz Correia	1	2026-03-26 14:48:50.908122	2026-03-26 14:48:50.908122	$2a$12$/pPItQx6joPq1mL8Gos9s.ydt6v6J4Ivsk1YNObmP9NW24d4bTArO	f	0.00	\N
5	bhcorreia11@usp.br	Bruno	3	2026-03-26 21:15:59.045577	2026-03-26 21:16:16.985965	$2a$12$faMRp4tO6eGS6K818viIu.aUBN/HHphUONj.3ugl5D46S8JEWlaR6	f	0.00	\N
6	uploader@example.com	Uploader	3	2026-03-26 22:16:40.840039	2026-03-26 22:17:06.744993	$2a$12$ep0qeoY6Y3mmP32jc0egkOyWrFO9PkswObVVi/Rg4.A6Lx8NHBtlq	f	0.00	\N
7	anotador@example.com	Anotador	1	2026-03-27 02:05:40.790745	2026-03-27 02:05:40.790745	$2a$12$hEORx3cAABXlIMSPPEtNNeIgmB6R6IwapVqUmE1AvxYsBtCljPsmu	f	0.00	\N
8	revisor@example.com	Revisor	2	2026-03-27 19:12:58.918113	2026-03-27 19:13:09.288666	$2a$12$MEB4dSkr5URVAna3OUwCg.VOorOzLAiq9KJYf0kma5NYKm7yuTYTK	f	0.00	\N
9	hacker@example.com	<script>alert('Fui hackeado!')</script>	1	2026-03-27 22:25:10.494664	2026-03-27 22:25:10.494664	$2a$12$BzK7vb9uRFUZEbKIk0whG.hoJGU7oIoDyMVGjsqX4gnc2QfwRtgEu	f	0.00	\N
\.


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.active_storage_attachments_id_seq', 84, true);


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.active_storage_blobs_id_seq', 84, true);


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.active_storage_variant_records_id_seq', 1, false);


--
-- Name: annotation_points_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.annotation_points_id_seq', 467, true);


--
-- Name: annotations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.annotations_id_seq', 2, true);


--
-- Name: app_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.app_settings_id_seq', 5, true);


--
-- Name: assignments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.assignments_id_seq', 1, false);


--
-- Name: datasets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.datasets_id_seq', 1, false);


--
-- Name: drones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.drones_id_seq', 1, true);


--
-- Name: evento_mosaic_piece_head_counts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.evento_mosaic_piece_head_counts_id_seq', 18, true);


--
-- Name: evento_pasta_head_estimates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.evento_pasta_head_estimates_id_seq', 1, true);


--
-- Name: eventos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.eventos_id_seq', 7, true);


--
-- Name: imagem_tiles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.imagem_tiles_id_seq', 26, true);


--
-- Name: imagens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.imagens_id_seq', 84, true);


--
-- Name: images_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.images_id_seq', 26, true);


--
-- Name: reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.reviews_id_seq', 2, true);


--
-- Name: tile_point_sets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.tile_point_sets_id_seq', 3, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: zencrowd_admin
--

SELECT pg_catalog.setval('public.users_id_seq', 9, true);


--
-- Name: active_storage_attachments active_storage_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT active_storage_attachments_pkey PRIMARY KEY (id);


--
-- Name: active_storage_blobs active_storage_blobs_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.active_storage_blobs
    ADD CONSTRAINT active_storage_blobs_pkey PRIMARY KEY (id);


--
-- Name: active_storage_variant_records active_storage_variant_records_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT active_storage_variant_records_pkey PRIMARY KEY (id);


--
-- Name: annotation_points annotation_points_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.annotation_points
    ADD CONSTRAINT annotation_points_pkey PRIMARY KEY (id);


--
-- Name: annotations annotations_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.annotations
    ADD CONSTRAINT annotations_pkey PRIMARY KEY (id);


--
-- Name: app_settings app_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.app_settings
    ADD CONSTRAINT app_settings_pkey PRIMARY KEY (id);


--
-- Name: ar_internal_metadata ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.ar_internal_metadata
    ADD CONSTRAINT ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: assignments assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT assignments_pkey PRIMARY KEY (id);


--
-- Name: datasets datasets_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.datasets
    ADD CONSTRAINT datasets_pkey PRIMARY KEY (id);


--
-- Name: drones drones_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.drones
    ADD CONSTRAINT drones_pkey PRIMARY KEY (id);


--
-- Name: evento_mosaic_piece_head_counts evento_mosaic_piece_head_counts_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.evento_mosaic_piece_head_counts
    ADD CONSTRAINT evento_mosaic_piece_head_counts_pkey PRIMARY KEY (id);


--
-- Name: evento_pasta_head_estimates evento_pasta_head_estimates_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.evento_pasta_head_estimates
    ADD CONSTRAINT evento_pasta_head_estimates_pkey PRIMARY KEY (id);


--
-- Name: eventos eventos_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.eventos
    ADD CONSTRAINT eventos_pkey PRIMARY KEY (id);


--
-- Name: imagem_tiles imagem_tiles_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.imagem_tiles
    ADD CONSTRAINT imagem_tiles_pkey PRIMARY KEY (id);


--
-- Name: imagens imagens_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.imagens
    ADD CONSTRAINT imagens_pkey PRIMARY KEY (id);


--
-- Name: images images_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.images
    ADD CONSTRAINT images_pkey PRIMARY KEY (id);


--
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: tile_point_sets tile_point_sets_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.tile_point_sets
    ADD CONSTRAINT tile_point_sets_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: idx_evento_mosaic_piece_head_counts_unique; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE UNIQUE INDEX idx_evento_mosaic_piece_head_counts_unique ON public.evento_mosaic_piece_head_counts USING btree (evento_id, pasta_nome, row_index, col_index);


--
-- Name: idx_evento_pasta_head_estimates_unique; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE UNIQUE INDEX idx_evento_pasta_head_estimates_unique ON public.evento_pasta_head_estimates USING btree (evento_id, pasta_nome);


--
-- Name: index_active_storage_attachments_on_blob_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_active_storage_attachments_on_blob_id ON public.active_storage_attachments USING btree (blob_id);


--
-- Name: index_active_storage_attachments_uniqueness; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE UNIQUE INDEX index_active_storage_attachments_uniqueness ON public.active_storage_attachments USING btree (record_type, record_id, name, blob_id);


--
-- Name: index_active_storage_blobs_on_key; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE UNIQUE INDEX index_active_storage_blobs_on_key ON public.active_storage_blobs USING btree (key);


--
-- Name: index_active_storage_variant_records_uniqueness; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE UNIQUE INDEX index_active_storage_variant_records_uniqueness ON public.active_storage_variant_records USING btree (blob_id, variation_digest);


--
-- Name: index_annotation_points_on_annotation_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_annotation_points_on_annotation_id ON public.annotation_points USING btree (annotation_id);


--
-- Name: index_annotations_on_image_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_annotations_on_image_id ON public.annotations USING btree (image_id);


--
-- Name: index_annotations_on_image_id_and_user_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_annotations_on_image_id_and_user_id ON public.annotations USING btree (image_id, user_id);


--
-- Name: index_annotations_on_user_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_annotations_on_user_id ON public.annotations USING btree (user_id);


--
-- Name: index_app_settings_on_key; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE UNIQUE INDEX index_app_settings_on_key ON public.app_settings USING btree (key);


--
-- Name: index_assignments_on_image_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_assignments_on_image_id ON public.assignments USING btree (image_id);


--
-- Name: index_assignments_on_user_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_assignments_on_user_id ON public.assignments USING btree (user_id);


--
-- Name: index_datasets_on_created_at; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_datasets_on_created_at ON public.datasets USING btree (created_at);


--
-- Name: index_datasets_on_created_by_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_datasets_on_created_by_id ON public.datasets USING btree (created_by_id);


--
-- Name: index_drones_on_modelo_and_lente; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE UNIQUE INDEX index_drones_on_modelo_and_lente ON public.drones USING btree (modelo, lente);


--
-- Name: index_evento_mosaic_piece_head_counts_on_evento_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_evento_mosaic_piece_head_counts_on_evento_id ON public.evento_mosaic_piece_head_counts USING btree (evento_id);


--
-- Name: index_evento_pasta_head_estimates_on_evento_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_evento_pasta_head_estimates_on_evento_id ON public.evento_pasta_head_estimates USING btree (evento_id);


--
-- Name: index_eventos_on_drone_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_eventos_on_drone_id ON public.eventos USING btree (drone_id);


--
-- Name: index_imagem_tiles_on_imagem_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_imagem_tiles_on_imagem_id ON public.imagem_tiles USING btree (imagem_id);


--
-- Name: index_imagem_tiles_on_imagem_id_and_tile_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE UNIQUE INDEX index_imagem_tiles_on_imagem_id_and_tile_id ON public.imagem_tiles USING btree (imagem_id, tile_id);


--
-- Name: index_imagens_on_data_hora; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_imagens_on_data_hora ON public.imagens USING btree (data_hora);


--
-- Name: index_imagens_on_evento_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_imagens_on_evento_id ON public.imagens USING btree (evento_id);


--
-- Name: index_images_on_reservation_expires_at; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_images_on_reservation_expires_at ON public.images USING btree (reservation_expires_at);


--
-- Name: index_images_on_reserver_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_images_on_reserver_id ON public.images USING btree (reserver_id);


--
-- Name: index_images_on_reserver_id_and_status; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_images_on_reserver_id_and_status ON public.images USING btree (reserver_id, status);


--
-- Name: index_images_on_status; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_images_on_status ON public.images USING btree (status);


--
-- Name: index_images_on_uploader_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_images_on_uploader_id ON public.images USING btree (uploader_id);


--
-- Name: index_reviews_on_annotation_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_reviews_on_annotation_id ON public.reviews USING btree (annotation_id);


--
-- Name: index_reviews_on_annotation_id_and_reviewer_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_reviews_on_annotation_id_and_reviewer_id ON public.reviews USING btree (annotation_id, reviewer_id);


--
-- Name: index_reviews_on_reviewer_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_reviews_on_reviewer_id ON public.reviews USING btree (reviewer_id);


--
-- Name: index_tile_point_sets_on_finalized_at; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_tile_point_sets_on_finalized_at ON public.tile_point_sets USING btree (finalized_at);


--
-- Name: index_tile_point_sets_on_tile_id; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE UNIQUE INDEX index_tile_point_sets_on_tile_id ON public.tile_point_sets USING btree (tile_id);


--
-- Name: index_users_on_blocked; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE INDEX index_users_on_blocked ON public.users USING btree (blocked);


--
-- Name: index_users_on_email; Type: INDEX; Schema: public; Owner: zencrowd_admin
--

CREATE UNIQUE INDEX index_users_on_email ON public.users USING btree (email);


--
-- Name: reviews fk_rails_007031d9cb; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT fk_rails_007031d9cb FOREIGN KEY (reviewer_id) REFERENCES public.users(id);


--
-- Name: reviews fk_rails_172cdce9b8; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT fk_rails_172cdce9b8 FOREIGN KEY (annotation_id) REFERENCES public.annotations(id);


--
-- Name: evento_mosaic_piece_head_counts fk_rails_1dcae1f28f; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.evento_mosaic_piece_head_counts
    ADD CONSTRAINT fk_rails_1dcae1f28f FOREIGN KEY (evento_id) REFERENCES public.eventos(id);


--
-- Name: annotations fk_rails_26ccf98a01; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.annotations
    ADD CONSTRAINT fk_rails_26ccf98a01 FOREIGN KEY (image_id) REFERENCES public.images(id);


--
-- Name: imagem_tiles fk_rails_286c057a95; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.imagem_tiles
    ADD CONSTRAINT fk_rails_286c057a95 FOREIGN KEY (tile_id) REFERENCES public.images(id);


--
-- Name: imagens fk_rails_2c9fef7806; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.imagens
    ADD CONSTRAINT fk_rails_2c9fef7806 FOREIGN KEY (evento_id) REFERENCES public.eventos(id);


--
-- Name: images fk_rails_3a28f847f0; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.images
    ADD CONSTRAINT fk_rails_3a28f847f0 FOREIGN KEY (uploader_id) REFERENCES public.users(id);


--
-- Name: annotations fk_rails_4043df79bf; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.annotations
    ADD CONSTRAINT fk_rails_4043df79bf FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: eventos fk_rails_7074ab5f16; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.eventos
    ADD CONSTRAINT fk_rails_7074ab5f16 FOREIGN KEY (drone_id) REFERENCES public.drones(id);


--
-- Name: annotation_points fk_rails_7664249c04; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.annotation_points
    ADD CONSTRAINT fk_rails_7664249c04 FOREIGN KEY (annotation_id) REFERENCES public.annotations(id);


--
-- Name: assignments fk_rails_79515876ef; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT fk_rails_79515876ef FOREIGN KEY (image_id) REFERENCES public.images(id);


--
-- Name: evento_pasta_head_estimates fk_rails_7c0ac9759f; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.evento_pasta_head_estimates
    ADD CONSTRAINT fk_rails_7c0ac9759f FOREIGN KEY (evento_id) REFERENCES public.eventos(id);


--
-- Name: active_storage_variant_records fk_rails_993965df05; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT fk_rails_993965df05 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: assignments fk_rails_aa6b76dac2; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT fk_rails_aa6b76dac2 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: datasets fk_rails_b067b48e40; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.datasets
    ADD CONSTRAINT fk_rails_b067b48e40 FOREIGN KEY (created_by_id) REFERENCES public.users(id);


--
-- Name: active_storage_attachments fk_rails_c3b3935057; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT fk_rails_c3b3935057 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: tile_point_sets fk_rails_d2d419f8da; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.tile_point_sets
    ADD CONSTRAINT fk_rails_d2d419f8da FOREIGN KEY (tile_id) REFERENCES public.images(id);


--
-- Name: images fk_rails_dd4bf6b472; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.images
    ADD CONSTRAINT fk_rails_dd4bf6b472 FOREIGN KEY (reserver_id) REFERENCES public.users(id);


--
-- Name: imagem_tiles fk_rails_f3848b4bf8; Type: FK CONSTRAINT; Schema: public; Owner: zencrowd_admin
--

ALTER TABLE ONLY public.imagem_tiles
    ADD CONSTRAINT fk_rails_f3848b4bf8 FOREIGN KEY (imagem_id) REFERENCES public.imagens(id);


--
-- PostgreSQL database dump complete
--

\unrestrict GeTmAbJRoBO9Ev8qr1hPdPDG0MAfbD80bFv07fIc4CsKQdihTgD0egBrKd2KKyP

