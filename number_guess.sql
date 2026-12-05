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
    game_id integer NOT NULL,
    user_id integer,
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
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0 NOT NULL,
    best_game integer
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

INSERT INTO public.games VALUES (1, 1, 18);
INSERT INTO public.games VALUES (2, 1, 23);
INSERT INTO public.games VALUES (3, 1, 9);
INSERT INTO public.games VALUES (4, 1, 11);
INSERT INTO public.games VALUES (5, 1, 10);
INSERT INTO public.games VALUES (6, 2, 740);
INSERT INTO public.games VALUES (7, 3, 377);
INSERT INTO public.games VALUES (8, 2, 877);
INSERT INTO public.games VALUES (9, 2, 338);
INSERT INTO public.games VALUES (10, 2, 198);
INSERT INTO public.games VALUES (11, 4, 315);
INSERT INTO public.games VALUES (12, 5, 388);
INSERT INTO public.games VALUES (13, 4, 671);
INSERT INTO public.games VALUES (14, 4, 112);
INSERT INTO public.games VALUES (15, 4, 985);
INSERT INTO public.games VALUES (16, 6, 412);
INSERT INTO public.games VALUES (17, 7, 210);
INSERT INTO public.games VALUES (18, 6, 186);
INSERT INTO public.games VALUES (19, 6, 6);
INSERT INTO public.games VALUES (20, 6, 16);
INSERT INTO public.games VALUES (21, 8, 667);
INSERT INTO public.games VALUES (22, 9, 301);
INSERT INTO public.games VALUES (23, 8, 675);
INSERT INTO public.games VALUES (24, 8, 535);
INSERT INTO public.games VALUES (25, 8, 480);
INSERT INTO public.games VALUES (26, 1, 15);
INSERT INTO public.games VALUES (27, 10, 647);
INSERT INTO public.games VALUES (28, 11, 318);
INSERT INTO public.games VALUES (29, 10, 901);
INSERT INTO public.games VALUES (30, 10, 198);
INSERT INTO public.games VALUES (31, 10, 517);
INSERT INTO public.games VALUES (32, 12, 554);
INSERT INTO public.games VALUES (33, 13, 230);
INSERT INTO public.games VALUES (34, 12, 812);
INSERT INTO public.games VALUES (35, 12, 26);
INSERT INTO public.games VALUES (36, 12, 886);
INSERT INTO public.games VALUES (37, 1, 25);
INSERT INTO public.games VALUES (38, 15, 899);
INSERT INTO public.games VALUES (39, 16, 418);
INSERT INTO public.games VALUES (40, 15, 159);
INSERT INTO public.games VALUES (41, 15, 388);
INSERT INTO public.games VALUES (42, 15, 366);
INSERT INTO public.games VALUES (43, 18, 242);
INSERT INTO public.games VALUES (44, 19, 851);
INSERT INTO public.games VALUES (45, 18, 538);
INSERT INTO public.games VALUES (46, 18, 539);
INSERT INTO public.games VALUES (47, 18, 124);
INSERT INTO public.games VALUES (48, 20, 15);
INSERT INTO public.games VALUES (49, 21, 33);
INSERT INTO public.games VALUES (50, 21, 977);
INSERT INTO public.games VALUES (51, 22, 642);
INSERT INTO public.games VALUES (52, 22, 123);
INSERT INTO public.games VALUES (53, 21, 705);
INSERT INTO public.games VALUES (54, 21, 968);
INSERT INTO public.games VALUES (55, 21, 995);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'user_1796476788375', 0, NULL);
INSERT INTO public.users VALUES (3, 'user_1796476788374', 0, NULL);
INSERT INTO public.users VALUES (4, 'user_1796476884877', 0, NULL);
INSERT INTO public.users VALUES (5, 'user_1796476884876', 0, NULL);
INSERT INTO public.users VALUES (6, 'user_1796477037185', 0, NULL);
INSERT INTO public.users VALUES (7, 'user_1796477037184', 0, NULL);
INSERT INTO public.users VALUES (8, 'user_1796477275737', 0, NULL);
INSERT INTO public.users VALUES (9, 'user_1796477275736', 0, NULL);
INSERT INTO public.users VALUES (11, 'user_1796477573374', 1, 318);
INSERT INTO public.users VALUES (10, 'user_1796477573375', 4, 198);
INSERT INTO public.users VALUES (13, 'user_1796477719934', 1, 230);
INSERT INTO public.users VALUES (12, 'user_1796477719935', 4, 26);
INSERT INTO public.users VALUES (14, 'PruebaAlejandro', 0, NULL);
INSERT INTO public.users VALUES (1, 'Alejandro', 6, 9);
INSERT INTO public.users VALUES (16, 'user_1796479867936', 1, 418);
INSERT INTO public.users VALUES (15, 'user_1796479867937', 4, 159);
INSERT INTO public.users VALUES (17, 'NuevoAlejandro', 0, NULL);
INSERT INTO public.users VALUES (19, 'user_1796488963348', 1, 851);
INSERT INTO public.users VALUES (18, 'user_1796488963349', 4, 124);
INSERT INTO public.users VALUES (20, 'AlejandroNuevo22', 1, 15);
INSERT INTO public.users VALUES (22, 'user_1796489553902', 2, 123);
INSERT INTO public.users VALUES (21, 'user_1796489553903', 5, 33);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 55, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 22, true);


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
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

