--
-- PostgreSQL database dump
--

\restrict 2F0UGM0NA84MmvlRFXBaPxLHotp4wZiIZQUobAabE5bEObGw3eURoGykWNIwgyX

-- Dumped from database version 19.0 (Homebrew)
-- Dumped by pg_dump version 19.0 (Homebrew)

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
-- Data for Name: USER; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: movie_list; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: comment; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: follows; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: hello_world; Type: TABLE DATA; Schema: public;
--

INSERT INTO public.hello_world (id, message) VALUES (1, 'Hello, world!');


--
-- Data for Name: is_friend; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: movie; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: is_part_of; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: staff; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: part_of; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: premium_user; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: payment_info; Type: TABLE DATA; Schema: public;
--



--
-- Data for Name: react; Type: TABLE DATA; Schema: public;
--



--
-- Name: hello_world_id_seq; Type: SEQUENCE SET; Schema: public;
--

SELECT pg_catalog.setval('public.hello_world_id_seq', 1, true);


--
-- PostgreSQL database dump complete
--

\unrestrict 2F0UGM0NA84MmvlRFXBaPxLHotp4wZiIZQUobAabE5bEObGw3eURoGykWNIwgyX

