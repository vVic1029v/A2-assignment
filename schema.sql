--
-- PostgreSQL database dump
--

\restrict jCsp0r7JY3MVGN5kFZZC1a5lNA38NLU6kPS1AYAS39cX0HSP4NMM55hNJliBCaI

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: USER; Type: TABLE; Schema: public;
--

CREATE TABLE public."USER" (
    username character varying(255) NOT NULL,
    email character varying(255),
    pass_hash text,
    pass_salt text,
    img_url text,
    newsletter boolean
);


--
-- Name: comment; Type: TABLE; Schema: public;
--

CREATE TABLE public.comment (
    username character varying(255) NOT NULL,
    id integer NOT NULL,
    text text,
    list_username character varying(255),
    list_name character varying(255),
    parent_username character varying(255),
    parent_id integer
);


--
-- Name: follows; Type: TABLE; Schema: public;
--

CREATE TABLE public.follows (
    username character varying(255) NOT NULL,
    list_username character varying(255) NOT NULL,
    list_name character varying(255) NOT NULL
);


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
-- Name: is_friend; Type: TABLE; Schema: public;
--

CREATE TABLE public.is_friend (
    user1 character varying(255) NOT NULL,
    user2 character varying(255) NOT NULL
);


--
-- Name: is_part_of; Type: TABLE; Schema: public;
--

CREATE TABLE public.is_part_of (
    list_username character varying(255) NOT NULL,
    list_name character varying(255) NOT NULL,
    "position" integer NOT NULL,
    movie_id integer
);


--
-- Name: movie; Type: TABLE; Schema: public;
--

CREATE TABLE public.movie (
    id integer NOT NULL,
    name character varying(255),
    year integer,
    budget numeric(18,2)
);


--
-- Name: movie_list; Type: TABLE; Schema: public;
--

CREATE TABLE public.movie_list (
    username character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    created_at timestamp without time zone
);


--
-- Name: part_of; Type: TABLE; Schema: public;
--

CREATE TABLE public.part_of (
    movie_id integer NOT NULL,
    staff_id integer NOT NULL,
    role character varying(255)
);


--
-- Name: payment_info; Type: TABLE; Schema: public;
--

CREATE TABLE public.payment_info (
    username character varying(255) NOT NULL,
    payment_info text NOT NULL
);


--
-- Name: premium_user; Type: TABLE; Schema: public;
--

CREATE TABLE public.premium_user (
    username character varying(255) NOT NULL
);


--
-- Name: react; Type: TABLE; Schema: public;
--

CREATE TABLE public.react (
    username character varying(255) NOT NULL,
    list_username character varying(255) NOT NULL,
    list_name character varying(255) NOT NULL,
    is_positive boolean
);


--
-- Name: staff; Type: TABLE; Schema: public;
--

CREATE TABLE public.staff (
    id integer NOT NULL,
    name character varying(255),
    birthdate date,
    prizes text
);


--
-- Name: hello_world id; Type: DEFAULT; Schema: public;
--

ALTER TABLE ONLY public.hello_world ALTER COLUMN id SET DEFAULT nextval('public.hello_world_id_seq'::regclass);


--
-- Name: USER USER_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public."USER"
    ADD CONSTRAINT "USER_pkey" PRIMARY KEY (username);


--
-- Name: comment comment_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.comment
    ADD CONSTRAINT comment_pkey PRIMARY KEY (username, id);


--
-- Name: follows follows_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.follows
    ADD CONSTRAINT follows_pkey PRIMARY KEY (username, list_username, list_name);


--
-- Name: hello_world hello_world_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.hello_world
    ADD CONSTRAINT hello_world_pkey PRIMARY KEY (id);


--
-- Name: is_friend is_friend_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.is_friend
    ADD CONSTRAINT is_friend_pkey PRIMARY KEY (user1, user2);


--
-- Name: is_part_of is_part_of_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.is_part_of
    ADD CONSTRAINT is_part_of_pkey PRIMARY KEY (list_username, list_name, "position");


--
-- Name: movie_list movie_list_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.movie_list
    ADD CONSTRAINT movie_list_pkey PRIMARY KEY (username, name);


--
-- Name: movie movie_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.movie
    ADD CONSTRAINT movie_pkey PRIMARY KEY (id);


--
-- Name: part_of part_of_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.part_of
    ADD CONSTRAINT part_of_pkey PRIMARY KEY (movie_id, staff_id);


--
-- Name: payment_info payment_info_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.payment_info
    ADD CONSTRAINT payment_info_pkey PRIMARY KEY (username, payment_info);


--
-- Name: premium_user premium_user_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.premium_user
    ADD CONSTRAINT premium_user_pkey PRIMARY KEY (username);


--
-- Name: react react_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.react
    ADD CONSTRAINT react_pkey PRIMARY KEY (username, list_username, list_name);


--
-- Name: staff staff_pkey; Type: CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT staff_pkey PRIMARY KEY (id);


--
-- Name: comment comment_list_username_list_name_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.comment
    ADD CONSTRAINT comment_list_username_list_name_fkey FOREIGN KEY (list_username, list_name) REFERENCES public.movie_list(username, name);


--
-- Name: comment comment_parent_username_parent_id_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.comment
    ADD CONSTRAINT comment_parent_username_parent_id_fkey FOREIGN KEY (parent_username, parent_id) REFERENCES public.comment(username, id);


--
-- Name: comment comment_username_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.comment
    ADD CONSTRAINT comment_username_fkey FOREIGN KEY (username) REFERENCES public."USER"(username);


--
-- Name: follows follows_list_username_list_name_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.follows
    ADD CONSTRAINT follows_list_username_list_name_fkey FOREIGN KEY (list_username, list_name) REFERENCES public.movie_list(username, name);


--
-- Name: follows follows_username_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.follows
    ADD CONSTRAINT follows_username_fkey FOREIGN KEY (username) REFERENCES public."USER"(username);


--
-- Name: is_friend is_friend_user1_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.is_friend
    ADD CONSTRAINT is_friend_user1_fkey FOREIGN KEY (user1) REFERENCES public."USER"(username);


--
-- Name: is_friend is_friend_user2_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.is_friend
    ADD CONSTRAINT is_friend_user2_fkey FOREIGN KEY (user2) REFERENCES public."USER"(username);


--
-- Name: is_part_of is_part_of_list_username_list_name_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.is_part_of
    ADD CONSTRAINT is_part_of_list_username_list_name_fkey FOREIGN KEY (list_username, list_name) REFERENCES public.movie_list(username, name);


--
-- Name: is_part_of is_part_of_movie_id_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.is_part_of
    ADD CONSTRAINT is_part_of_movie_id_fkey FOREIGN KEY (movie_id) REFERENCES public.movie(id);


--
-- Name: movie_list movie_list_username_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.movie_list
    ADD CONSTRAINT movie_list_username_fkey FOREIGN KEY (username) REFERENCES public."USER"(username);


--
-- Name: part_of part_of_movie_id_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.part_of
    ADD CONSTRAINT part_of_movie_id_fkey FOREIGN KEY (movie_id) REFERENCES public.movie(id);


--
-- Name: part_of part_of_staff_id_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.part_of
    ADD CONSTRAINT part_of_staff_id_fkey FOREIGN KEY (staff_id) REFERENCES public.staff(id);


--
-- Name: payment_info payment_info_username_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.payment_info
    ADD CONSTRAINT payment_info_username_fkey FOREIGN KEY (username) REFERENCES public.premium_user(username);


--
-- Name: premium_user premium_user_username_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.premium_user
    ADD CONSTRAINT premium_user_username_fkey FOREIGN KEY (username) REFERENCES public."USER"(username);


--
-- Name: react react_list_username_list_name_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.react
    ADD CONSTRAINT react_list_username_list_name_fkey FOREIGN KEY (list_username, list_name) REFERENCES public.movie_list(username, name);


--
-- Name: react react_username_fkey; Type: FK CONSTRAINT; Schema: public;
--

ALTER TABLE ONLY public.react
    ADD CONSTRAINT react_username_fkey FOREIGN KEY (username) REFERENCES public."USER"(username);


--
-- PostgreSQL database dump complete
--

\unrestrict jCsp0r7JY3MVGN5kFZZC1a5lNA38NLU6kPS1AYAS39cX0HSP4NMM55hNJliBCaI

