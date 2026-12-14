--
-- PostgreSQL database dump
--

\restrict 4CuTy05aID0nW9KTz8CXytXvRY1a7BNLVekINxeus6fFs8ftKcAxk6GqCJCToR9

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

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
-- Data for Name: hello_world; Type: TABLE DATA; Schema: public; Owner: donkw
--

INSERT INTO public.hello_world (id, message) VALUES (1, 'Hello, world!');


--
-- Name: hello_world_id_seq; Type: SEQUENCE SET; Schema: public; Owner: donkw
--

SELECT pg_catalog.setval('public.hello_world_id_seq', 1, true);


--
-- PostgreSQL database dump complete
--

\unrestrict 4CuTy05aID0nW9KTz8CXytXvRY1a7BNLVekINxeus6fFs8ftKcAxk6GqCJCToR9

