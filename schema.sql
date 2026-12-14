--
-- PostgreSQL database dump
--

\restrict nNzn2G1CRG96gEB2Se3BsBz3tCuKj38zKizB5H7jIg8cA97KWlmoAQZ6x8Wr3dT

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: hello_world; Type: TABLE; Schema: public;
--

CREATE TABLE public.hello_world (
    id integer NOT NULL,
    message text NOT NULL
);


--
-- Name: hello_world_id_seq; Type: SEQUENCE; Schema: public;
--

CREATE SEQUENCE public.hello_world_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hello_world_id_seq; Type: SEQUENCE OWNED BY; Schema: public;
--

ALTER SEQUENCE public.hello_world_id_seq OWNED BY public.hello_world.id;


--
-- Name: hello_world id; Type: DEFAULT; Schema: public;
--

ALTER TABLE ONLY public.hello_world ALTER COLUMN id SET DEFAULT nextval('public.hello_world_id_seq'::regclass);


--
-- Name: hello_world hello_world_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.hello_world
    ADD CONSTRAINT hello_world_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict nNzn2G1CRG96gEB2Se3BsBz3tCuKj38zKizB5H7jIg8cA97KWlmoAQZ6x8Wr3dT

