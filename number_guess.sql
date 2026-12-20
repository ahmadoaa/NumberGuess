--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    user_id integer NOT NULL,
    game_id integer NOT NULL,
    number_of_guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    user_name character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (6, 1, 12);
INSERT INTO public.games VALUES (6, 2, 9);
INSERT INTO public.games VALUES (13, 3, 365);
INSERT INTO public.games VALUES (13, 4, 779);
INSERT INTO public.games VALUES (14, 5, 235);
INSERT INTO public.games VALUES (14, 6, 120);
INSERT INTO public.games VALUES (13, 7, 387);
INSERT INTO public.games VALUES (13, 8, 1);
INSERT INTO public.games VALUES (13, 9, 715);
INSERT INTO public.games VALUES (15, 10, 37);
INSERT INTO public.games VALUES (15, 11, 113);
INSERT INTO public.games VALUES (16, 12, 910);
INSERT INTO public.games VALUES (16, 13, 718);
INSERT INTO public.games VALUES (15, 14, 78);
INSERT INTO public.games VALUES (15, 15, 1);
INSERT INTO public.games VALUES (15, 16, 680);
INSERT INTO public.games VALUES (17, 17, 10);
INSERT INTO public.games VALUES (18, 18, 651);
INSERT INTO public.games VALUES (18, 19, 370);
INSERT INTO public.games VALUES (19, 20, 79);
INSERT INTO public.games VALUES (19, 21, 960);
INSERT INTO public.games VALUES (18, 22, 950);
INSERT INTO public.games VALUES (18, 23, 1);
INSERT INTO public.games VALUES (18, 24, 150);
INSERT INTO public.games VALUES (20, 25, 655);
INSERT INTO public.games VALUES (20, 26, 793);
INSERT INTO public.games VALUES (21, 27, 835);
INSERT INTO public.games VALUES (21, 28, 33);
INSERT INTO public.games VALUES (20, 29, 248);
INSERT INTO public.games VALUES (20, 30, 1);
INSERT INTO public.games VALUES (20, 31, 273);
INSERT INTO public.games VALUES (22, 32, 755);
INSERT INTO public.games VALUES (22, 33, 795);
INSERT INTO public.games VALUES (23, 34, 402);
INSERT INTO public.games VALUES (23, 35, 42);
INSERT INTO public.games VALUES (22, 36, 122);
INSERT INTO public.games VALUES (22, 37, 1);
INSERT INTO public.games VALUES (22, 38, 311);
INSERT INTO public.games VALUES (24, 39, 841);
INSERT INTO public.games VALUES (24, 40, 881);
INSERT INTO public.games VALUES (25, 41, 662);
INSERT INTO public.games VALUES (25, 42, 154);
INSERT INTO public.games VALUES (24, 43, 590);
INSERT INTO public.games VALUES (24, 44, 1);
INSERT INTO public.games VALUES (24, 45, 109);
INSERT INTO public.games VALUES (26, 46, 619);
INSERT INTO public.games VALUES (26, 47, 365);
INSERT INTO public.games VALUES (27, 48, 636);
INSERT INTO public.games VALUES (27, 49, 31);
INSERT INTO public.games VALUES (26, 50, 890);
INSERT INTO public.games VALUES (26, 51, 1);
INSERT INTO public.games VALUES (26, 52, 415);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (6, 'Ahmad');
INSERT INTO public.users VALUES (7, 'user_1797742400463');
INSERT INTO public.users VALUES (8, 'user_1797742400462');
INSERT INTO public.users VALUES (9, 'user_1797742656526');
INSERT INTO public.users VALUES (10, 'user_1797742656525');
INSERT INTO public.users VALUES (11, 'user_1797742753302');
INSERT INTO public.users VALUES (12, 'user_1797742753301');
INSERT INTO public.users VALUES (13, 'user_1797743146855');
INSERT INTO public.users VALUES (14, 'user_1797743146854');
INSERT INTO public.users VALUES (15, 'user_1797743202357');
INSERT INTO public.users VALUES (16, 'user_1797743202356');
INSERT INTO public.users VALUES (17, 'Omar');
INSERT INTO public.users VALUES (18, 'user_1797743327348');
INSERT INTO public.users VALUES (19, 'user_1797743327347');
INSERT INTO public.users VALUES (20, 'user_1797743383977');
INSERT INTO public.users VALUES (21, 'user_1797743383976');
INSERT INTO public.users VALUES (22, 'user_1797743506587');
INSERT INTO public.users VALUES (23, 'user_1797743506586');
INSERT INTO public.users VALUES (24, 'user_1797743545128');
INSERT INTO public.users VALUES (25, 'user_1797743545127');
INSERT INTO public.users VALUES (26, 'user_1797743572379');
INSERT INTO public.users VALUES (27, 'user_1797743572378');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 52, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 27, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_user_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_user_name_key UNIQUE (user_name);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

