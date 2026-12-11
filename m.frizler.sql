--
-- PostgreSQL database dump
--

\restrict U3ii0BXRMyWV2af8rETu7QJ2GVE9b1lde4wMahHNznJqYFHB61PoM5RjWVGi4Bg

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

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

DROP DATABASE IF EXISTS "m.frizler";
--
-- Name: m.frizler; Type: DATABASE; Schema: -; Owner: -
--

CREATE DATABASE "m.frizler" WITH TEMPLATE = template0 ENCODING = 'UTF8';


\unrestrict U3ii0BXRMyWV2af8rETu7QJ2GVE9b1lde4wMahHNznJqYFHB61PoM5RjWVGi4Bg
\connect "m.frizler"
\restrict U3ii0BXRMyWV2af8rETu7QJ2GVE9b1lde4wMahHNznJqYFHB61PoM5RjWVGi4Bg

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
-- Name: btree_gist; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA public;


--
-- Name: EXTENSION btree_gist; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION btree_gist IS 'support for indexing common datatypes in GiST';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: course; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.course (
    course_id bigint NOT NULL,
    code text NOT NULL,
    title text NOT NULL,
    credits integer NOT NULL,
    CONSTRAINT ck_course_credits CHECK (((credits >= 1) AND (credits <= 30)))
);


--
-- Name: course_course_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.course ALTER COLUMN course_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.course_course_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: department; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.department (
    department_id bigint NOT NULL,
    short_name text NOT NULL,
    full_name text NOT NULL,
    phone text,
    CONSTRAINT ck_department_short_name CHECK ((short_name ~ '^[A-ZÐ-Ð¯]{2,10}$'::text))
);


--
-- Name: department_department_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.department ALTER COLUMN department_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.department_department_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: enrollment; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.enrollment (
    student_id bigint NOT NULL,
    course_id bigint NOT NULL,
    enrolled_at date DEFAULT CURRENT_DATE NOT NULL,
    grade integer,
    CONSTRAINT ck_enrollment_grade CHECK (((grade IS NULL) OR ((grade >= 2) AND (grade <= 5))))
);


--
-- Name: exam; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exam (
    exam_id bigint NOT NULL,
    student_id bigint NOT NULL,
    course_id bigint NOT NULL,
    exam_date date NOT NULL,
    grade integer NOT NULL,
    CONSTRAINT ck_exam_grade CHECK (((grade >= 2) AND (grade <= 5)))
);


--
-- Name: exam_exam_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.exam ALTER COLUMN exam_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.exam_exam_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: student; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.student (
    student_id bigint NOT NULL,
    department_id bigint NOT NULL,
    last_name text NOT NULL,
    first_name text NOT NULL,
    email text NOT NULL,
    birth_date date NOT NULL,
    enrolled_at date DEFAULT CURRENT_DATE NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    CONSTRAINT ck_student_birth CHECK ((birth_date > '1950-01-01'::date)),
    CONSTRAINT ck_student_email CHECK ((email ~ '^[^@]+@[^@]+\.[^@]+$'::text))
);


--
-- Name: student_student_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.student ALTER COLUMN student_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.student_student_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: course; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.course (course_id, code, title, credits) FROM stdin;
1	MATH101	Mathematical Analysis	10
2	PHYS101	General Physics	8
3	CS101	Programming	6
4	CS201	Databases	6
5	CHEM101	General Chemistry	8
6	MATH201	Linear Algebra	6
7	PHYS201	Electrodynamics	7
8	CS301	Operating Systems	6
9	MATH301	Probability Theory	5
\.


--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.department (department_id, short_name, full_name, phone) FROM stdin;
1	IVT	Information and Computing Technology	+7-900-100-01-01
2	PHY	Physics	+7-900-100-01-02
3	MAT	Mathematics	+7-900-100-01-03
4	CHM	Chemistry	\N
\.


--
-- Data for Name: enrollment; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.enrollment (student_id, course_id, enrolled_at, grade) FROM stdin;
1	1	2021-09-05	5
1	2	2021-09-05	4
1	3	2021-09-05	\N
2	1	2022-09-05	4
2	4	2022-09-05	5
3	1	2020-09-05	3
4	2	2021-09-05	4
4	3	2021-09-05	5
5	4	2022-09-05	\N
6	3	2020-09-05	3
7	4	2021-09-05	4
8	5	2022-09-05	5
9	1	2021-09-05	2
10	2	2020-09-05	3
11	3	2022-09-05	4
12	4	2021-09-05	5
13	5	2020-09-05	4
14	1	2022-09-05	5
15	2	2021-09-05	\N
16	3	2020-09-05	3
\.


--
-- Data for Name: exam; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.exam (exam_id, student_id, course_id, exam_date, grade) FROM stdin;
1	1	1	2025-06-10	5
2	1	2	2025-06-15	4
3	2	1	2025-06-11	4
4	3	1	2025-06-12	3
5	4	2	2025-06-13	4
6	5	4	2025-06-14	5
7	6	3	2025-06-10	3
8	7	4	2025-06-15	4
9	8	5	2025-06-16	5
10	9	1	2025-06-17	2
11	10	2	2025-06-18	3
12	11	3	2025-06-19	4
13	12	4	2025-06-20	5
14	13	5	2025-06-21	4
15	14	1	2025-06-22	5
16	15	2	2025-06-23	4
17	16	3	2025-07-01	3
18	1	3	2025-07-02	5
19	2	4	2025-07-03	4
20	4	3	2025-07-04	5
\.


--
-- Data for Name: student; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.student (student_id, department_id, last_name, first_name, email, birth_date, enrolled_at, is_active) FROM stdin;
1	1	Ivanov	Petr	petr@mail.ru	2003-05-12	2021-09-01	t
2	1	Petrova	Anna	anna@mail.ru	2004-02-20	2022-09-01	t
3	1	Sidorov	Oleg	oleg@mail.ru	2002-11-30	2020-09-01	f
4	2	Smirnov	Ilya	ilya@mail.ru	2003-07-07	2021-09-01	t
5	2	Kuznetsova	Maria	maria@mail.ru	2004-03-15	2022-09-01	t
6	3	Popov	Denis	denis@mail.ru	2002-09-09	2020-09-01	t
7	3	Volkova	Elena	elena@mail.ru	2003-12-12	2021-09-01	t
8	4	Morozov	Nikita	nikita@mail.ru	2004-01-01	2022-09-01	t
9	4	Novikova	Olga	olga@mail.ru	2003-06-06	2021-09-01	f
10	1	Fedorov	Maxim	maxim@mail.ru	2002-08-08	2020-09-01	t
11	2	Belova	Daria	daria@mail.ru	2004-04-04	2022-09-01	t
12	3	Orlov	Vlad	vlad@mail.ru	2003-10-10	2021-09-01	t
13	4	Zaitseva	Sofia	sofia@mail.ru	2002-02-02	2020-09-01	t
14	1	Kozlov	Artem	artem@mail.ru	2004-05-05	2022-09-01	t
15	2	Lebedeva	Vera	vera@mail.ru	2003-03-03	2021-09-01	t
16	3	Sokolov	Egor	egor@mail.ru	2002-07-07	2020-09-01	t
17	1	Smirnova	Alina	alina@mail.ru	2005-08-15	2023-09-01	t
\.


--
-- Name: course_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.course_course_id_seq', 9, true);


--
-- Name: department_department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.department_department_id_seq', 4, true);


--
-- Name: exam_exam_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.exam_exam_id_seq', 20, true);


--
-- Name: student_student_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.student_student_id_seq', 17, true);


--
-- Name: course course_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_pkey PRIMARY KEY (course_id);


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (department_id);


--
-- Name: enrollment enrollment_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT enrollment_pkey PRIMARY KEY (student_id, course_id);


--
-- Name: exam ex_exam_one_per_day; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exam
    ADD CONSTRAINT ex_exam_one_per_day EXCLUDE USING gist (student_id WITH =, exam_date WITH =);


--
-- Name: exam exam_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exam
    ADD CONSTRAINT exam_pkey PRIMARY KEY (exam_id);


--
-- Name: student student_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student
    ADD CONSTRAINT student_pkey PRIMARY KEY (student_id);


--
-- Name: course uq_course_code; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT uq_course_code UNIQUE (code);


--
-- Name: department uq_department_short_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT uq_department_short_name UNIQUE (short_name);


--
-- Name: exam uq_exam_student_course_date; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exam
    ADD CONSTRAINT uq_exam_student_course_date UNIQUE (student_id, course_id, exam_date);


--
-- Name: student uq_student_email; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student
    ADD CONSTRAINT uq_student_email UNIQUE (email);


--
-- Name: ix_enrollment_course_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_enrollment_course_id ON public.enrollment USING btree (course_id);


--
-- Name: ix_exam_course_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_exam_course_id ON public.exam USING btree (course_id);


--
-- Name: ix_exam_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_exam_date ON public.exam USING btree (exam_date);


--
-- Name: ix_exam_student_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_exam_student_id ON public.exam USING btree (student_id);


--
-- Name: ix_student_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_student_active ON public.student USING btree (student_id) WHERE is_active;


--
-- Name: ix_student_department_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_student_department_id ON public.student USING btree (department_id);


--
-- Name: enrollment fk_enrollment_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id) REFERENCES public.course(course_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: enrollment fk_enrollment_student; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id) REFERENCES public.student(student_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: exam fk_exam_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exam
    ADD CONSTRAINT fk_exam_course FOREIGN KEY (course_id) REFERENCES public.course(course_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: exam fk_exam_student; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exam
    ADD CONSTRAINT fk_exam_student FOREIGN KEY (student_id) REFERENCES public.student(student_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: student fk_student_department; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student
    ADD CONSTRAINT fk_student_department FOREIGN KEY (department_id) REFERENCES public.department(department_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict U3ii0BXRMyWV2af8rETu7QJ2GVE9b1lde4wMahHNznJqYFHB61PoM5RjWVGi4Bg

