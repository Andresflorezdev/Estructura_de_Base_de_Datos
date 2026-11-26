--
-- PostgreSQL database dump
--

\restrict uyD5XUsHkcTyHcPnXoSf4ESo3fm9tIxWppa7if3huCMFF3WSQHp9oOpuSzZmFX4

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-11-26 12:35:52

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 861 (class 1247 OID 17568)
-- Name: categoria_libro; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.categoria_libro AS ENUM (
    'literatura_colombiana',
    'poesía_colombiana',
    'Historia_y_Crónicas_de_Colombia',
    'Literatura_infantil_y_Juvenil colombiana',
    'Literatura_contemporánea',
    'Realismo_mágico'
);


ALTER TYPE public.categoria_libro OWNER TO postgres;

--
-- TOC entry 867 (class 1247 OID 17596)
-- Name: estado_pedido; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.estado_pedido AS ENUM (
    'pendiente',
    'confirmado',
    'cancelado'
);


ALTER TYPE public.estado_pedido OWNER TO postgres;

--
-- TOC entry 864 (class 1247 OID 17582)
-- Name: region_libro; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.region_libro AS ENUM (
    'Caribe',
    'Andina',
    'Pacífica',
    'Orinoquía',
    'Amazónica',
    'Insular'
);


ALTER TYPE public.region_libro OWNER TO postgres;

--
-- TOC entry 858 (class 1247 OID 17563)
-- Name: rol_usuario; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.rol_usuario AS ENUM (
    'admin',
    'user'
);


ALTER TYPE public.rol_usuario OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 225 (class 1259 OID 17656)
-- Name: detalle_pedido; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.detalle_pedido (
    id_detalle integer NOT NULL,
    id_pedido bigint NOT NULL,
    id_libro character varying(10) NOT NULL,
    cantidad integer NOT NULL,
    precio_unitario numeric(10,2) NOT NULL
);


ALTER TABLE public.detalle_pedido OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 17655)
-- Name: detalle_pedido_id_detalle_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.detalle_pedido ALTER COLUMN id_detalle ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.detalle_pedido_id_detalle_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 221 (class 1259 OID 17622)
-- Name: libro; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.libro (
    id_libro character varying(10) NOT NULL,
    titulo character varying(200) NOT NULL,
    autor character varying(150) NOT NULL,
    descripcion text,
    editorial character varying(150),
    fecha_publicacion date,
    categoria public.categoria_libro NOT NULL,
    region public.region_libro NOT NULL,
    precio numeric(10,2) NOT NULL,
    stock integer NOT NULL,
    imagen_url text,
    activo boolean DEFAULT true
);


ALTER TABLE public.libro OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17638)
-- Name: pedidos_usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pedidos_usuario (
    id_pedido bigint NOT NULL,
    id_direccion integer,
    fecha_pedido timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    estado public.estado_pedido DEFAULT 'pendiente'::public.estado_pedido NOT NULL,
    subtotal numeric(10,2) NOT NULL,
    costo_envio numeric(10,2),
    total numeric(10,2) NOT NULL,
    id_usuario bigint NOT NULL
);


ALTER TABLE public.pedidos_usuario OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 17637)
-- Name: pedidos_usuario_id_pedido_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.pedidos_usuario ALTER COLUMN id_pedido ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pedidos_usuario_id_pedido_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 220 (class 1259 OID 17604)
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    id_usuario bigint NOT NULL,
    rol public.rol_usuario DEFAULT 'user'::public.rol_usuario NOT NULL,
    nombres character varying(100) NOT NULL,
    apellidos character varying(100) NOT NULL,
    correo character varying(100) NOT NULL,
    telefono character varying(10),
    password character varying(255) NOT NULL,
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    activo boolean DEFAULT true
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17603)
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.usuarios ALTER COLUMN id_usuario ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.usuarios_id_usuario_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 5055 (class 0 OID 17656)
-- Dependencies: 225
-- Data for Name: detalle_pedido; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.detalle_pedido (id_detalle, id_pedido, id_libro, cantidad, precio_unitario) FROM stdin;
4	3	LIB003	1	48000.00
6	4	LIB006	1	52000.00
8	5	LIB004	1	42000.00
1	1	LIB001	3	65000.00
3	2	LIB005	2	38000.00
5	4	LIB001	6	65000.00
2	2	LIB002	5	55000.00
7	5	LIB002	4	55000.00
\.


--
-- TOC entry 5051 (class 0 OID 17622)
-- Dependencies: 221
-- Data for Name: libro; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.libro (id_libro, titulo, autor, descripcion, editorial, fecha_publicacion, categoria, region, precio, stock, imagen_url, activo) FROM stdin;
LIB001	Cien años de soledad	Gabriel García Márquez	Novela representativa del realismo mágico colombiano.	Editorial Sudamericana	1967-05-30	Realismo_mágico	Caribe	65000.00	20	https://ejemplo.com/lib001.jpg	t
LIB002	El olvido que seremos	Héctor Abad Faciolince	Obra autobiográfica sobre la memoria y la familia.	Planeta	2006-01-01	literatura_colombiana	Andina	55000.00	15	https://ejemplo.com/lib002.jpg	t
LIB003	La vorágine	José Eustasio Rivera	Novela sobre la selva amazónica y la explotación del caucho.	Editorial Cromos	1924-01-01	literatura_colombiana	Amazónica	48000.00	12	https://ejemplo.com/lib003.jpg	t
LIB004	Poesía completa	José Asunción Silva	Recopilación de poemas del escritor colombiano.	Panamericana	1896-01-01	poesía_colombiana	Andina	42000.00	10	https://ejemplo.com/lib004.jpg	t
LIB005	El terror de sexto B	Yolanda Reyes	Obra de literatura infantil y juvenil.	Alfaguara	1995-01-01	Literatura_infantil_y_Juvenil colombiana	Andina	38000.00	18	https://ejemplo.com/lib005.jpg	t
LIB006	Delirio	Laura Restrepo	Novela colombiana contemporánea.	Alfaguara	2004-01-01	Literatura_contemporánea	Andina	52000.00	14	https://ejemplo.com/lib006.jpg	t
LIB007	María	Jorge Isaacs	Novela romántica representativa de la literatura colombiana.	Bedout	1867-01-01	literatura_colombiana	Pacífica	45000.00	16	https://ejemplo.com/lib007.jpg	t
LIB008	El coronel no tiene quien le escriba	Gabriel García Márquez	Novela sobre la espera y la esperanza de un coronel retirado.	Aguirre Editor	1961-01-01	Realismo_mágico	Caribe	40000.00	22	https://ejemplo.com/lib008.jpg	t
LIB009	La casa de la belleza	Melba Escobar	Novela colombiana contemporánea.	Emecé	2015-01-01	Literatura_contemporánea	Andina	50000.00	11	https://ejemplo.com/lib009.jpg	t
LIB010	El libro de los abrazos	Eduardo Galeano	Colección de relatos breves y reflexiones.	Siglo XXI	1989-01-01	literatura_colombiana	Insular	43000.00	9	https://ejemplo.com/lib010.jpg	t
\.


--
-- TOC entry 5053 (class 0 OID 17638)
-- Dependencies: 223
-- Data for Name: pedidos_usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pedidos_usuario (id_pedido, id_direccion, fecha_pedido, estado, subtotal, costo_envio, total, id_usuario) FROM stdin;
1	1	2026-11-26 12:12:15.687914	pendiente	65000.00	8000.00	73000.00	3
2	2	2026-11-26 12:12:15.687914	confirmado	93000.00	8000.00	101000.00	4
3	3	2026-11-26 12:12:15.687914	cancelado	48000.00	8000.00	56000.00	5
4	4	2026-11-26 12:12:15.687914	pendiente	117000.00	0.00	117000.00	6
5	5	2026-11-26 12:12:15.687914	confirmado	97000.00	8000.00	105000.00	3
\.


--
-- TOC entry 5050 (class 0 OID 17604)
-- Dependencies: 220
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (id_usuario, rol, nombres, apellidos, correo, telefono, password, fecha_registro, activo) FROM stdin;
1	admin	Andres	Florez	andres@gmail.com	3024107681	demo123	2026-11-26 12:12:08.12471	t
2	admin	Laura	Gomez	laura@gmail.com	3104567890	demo123	2026-11-26 12:12:08.12471	t
3	user	Carlos	Perez	carlos@gmail.com	3001234567	demo123	2026-11-26 12:12:08.12471	t
4	user	Maria	Rodriguez	maria@gmail.com	3119876543	demo123	2026-11-26 12:12:08.12471	t
5	user	Daniel	Martinez	daniel@gmail.com	3156789012	demo123	2026-11-26 12:12:08.12471	t
6	user	Sofia	Ramirez	sofia@gmail.com	3204567891	demo123	2026-11-26 12:12:08.12471	t
\.


--
-- TOC entry 5061 (class 0 OID 0)
-- Dependencies: 224
-- Name: detalle_pedido_id_detalle_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.detalle_pedido_id_detalle_seq', 8, true);


--
-- TOC entry 5062 (class 0 OID 0)
-- Dependencies: 222
-- Name: pedidos_usuario_id_pedido_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pedidos_usuario_id_pedido_seq', 5, true);


--
-- TOC entry 5063 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_id_usuario_seq', 6, true);


--
-- TOC entry 4897 (class 2606 OID 17665)
-- Name: detalle_pedido detalle_pedido_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_pedido
    ADD CONSTRAINT detalle_pedido_pkey PRIMARY KEY (id_detalle);


--
-- TOC entry 4893 (class 2606 OID 17636)
-- Name: libro libro_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.libro
    ADD CONSTRAINT libro_pkey PRIMARY KEY (id_libro);


--
-- TOC entry 4895 (class 2606 OID 17649)
-- Name: pedidos_usuario pedidos_usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedidos_usuario
    ADD CONSTRAINT pedidos_usuario_pkey PRIMARY KEY (id_pedido);


--
-- TOC entry 4889 (class 2606 OID 17621)
-- Name: usuarios usuarios_correo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_correo_key UNIQUE (correo);


--
-- TOC entry 4891 (class 2606 OID 17619)
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id_usuario);


--
-- TOC entry 4898 (class 1259 OID 17676)
-- Name: idx_detalle_pedido_producto; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_detalle_pedido_producto ON public.detalle_pedido USING btree (id_pedido, id_libro);


--
-- TOC entry 4900 (class 2606 OID 17671)
-- Name: detalle_pedido fk_detalle_libro; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_pedido
    ADD CONSTRAINT fk_detalle_libro FOREIGN KEY (id_libro) REFERENCES public.libro(id_libro);


--
-- TOC entry 4901 (class 2606 OID 17666)
-- Name: detalle_pedido fk_detalle_pedido; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_pedido
    ADD CONSTRAINT fk_detalle_pedido FOREIGN KEY (id_pedido) REFERENCES public.pedidos_usuario(id_pedido);


--
-- TOC entry 4899 (class 2606 OID 17650)
-- Name: pedidos_usuario fk_pedido_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedidos_usuario
    ADD CONSTRAINT fk_pedido_usuario FOREIGN KEY (id_usuario) REFERENCES public.usuarios(id_usuario);


-- Completed on 2026-11-26 12:35:53

--
-- PostgreSQL database dump complete
--

\unrestrict uyD5XUsHkcTyHcPnXoSf4ESo3fm9tIxWppa7if3huCMFF3WSQHp9oOpuSzZmFX4

