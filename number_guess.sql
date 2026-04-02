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
    user_id integer NOT NULL,
    number_of_guesses integer NOT NULL,
    secret_number integer NOT NULL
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
    username character varying(22) NOT NULL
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

INSERT INTO public.games VALUES (160, 94, 892, 891);
INSERT INTO public.games VALUES (161, 95, 363, 362);
INSERT INTO public.games VALUES (162, 94, 345, 342);
INSERT INTO public.games VALUES (163, 94, 577, 576);
INSERT INTO public.games VALUES (164, 94, 82, 81);
INSERT INTO public.games VALUES (165, 96, 18, 17);
INSERT INTO public.games VALUES (166, 97, 100, 99);
INSERT INTO public.games VALUES (167, 96, 210, 207);
INSERT INTO public.games VALUES (168, 96, 333, 332);
INSERT INTO public.games VALUES (169, 96, 878, 877);
INSERT INTO public.games VALUES (170, 98, 103, 102);
INSERT INTO public.games VALUES (171, 99, 590, 589);
INSERT INTO public.games VALUES (172, 98, 456, 453);
INSERT INTO public.games VALUES (173, 98, 243, 242);
INSERT INTO public.games VALUES (174, 98, 965, 964);
INSERT INTO public.games VALUES (175, 100, 827, 826);
INSERT INTO public.games VALUES (176, 101, 844, 843);
INSERT INTO public.games VALUES (177, 100, 497, 494);
INSERT INTO public.games VALUES (178, 100, 407, 406);
INSERT INTO public.games VALUES (179, 100, 563, 562);
INSERT INTO public.games VALUES (180, 102, 736, 735);
INSERT INTO public.games VALUES (181, 103, 905, 904);
INSERT INTO public.games VALUES (182, 102, 39, 36);
INSERT INTO public.games VALUES (183, 102, 982, 981);
INSERT INTO public.games VALUES (184, 102, 418, 417);
INSERT INTO public.games VALUES (185, 104, 856, 855);
INSERT INTO public.games VALUES (186, 105, 21, 20);
INSERT INTO public.games VALUES (187, 104, 166, 163);
INSERT INTO public.games VALUES (188, 104, 904, 903);
INSERT INTO public.games VALUES (189, 104, 194, 193);
INSERT INTO public.games VALUES (190, 106, 685, 684);
INSERT INTO public.games VALUES (191, 107, 264, 263);
INSERT INTO public.games VALUES (192, 106, 127, 124);
INSERT INTO public.games VALUES (193, 106, 79, 78);
INSERT INTO public.games VALUES (194, 106, 951, 950);
INSERT INTO public.games VALUES (195, 108, 90, 89);
INSERT INTO public.games VALUES (196, 109, 114, 113);
INSERT INTO public.games VALUES (197, 108, 376, 373);
INSERT INTO public.games VALUES (198, 108, 680, 679);
INSERT INTO public.games VALUES (199, 108, 506, 505);
INSERT INTO public.games VALUES (200, 110, 273, 272);
INSERT INTO public.games VALUES (201, 111, 356, 355);
INSERT INTO public.games VALUES (202, 110, 927, 924);
INSERT INTO public.games VALUES (203, 110, 629, 628);
INSERT INTO public.games VALUES (204, 110, 946, 945);
INSERT INTO public.games VALUES (205, 114, 42, 41);
INSERT INTO public.games VALUES (206, 114, 528, 527);
INSERT INTO public.games VALUES (207, 115, 763, 762);
INSERT INTO public.games VALUES (208, 115, 654, 653);
INSERT INTO public.games VALUES (209, 114, 550, 547);
INSERT INTO public.games VALUES (210, 114, 621, 620);
INSERT INTO public.games VALUES (211, 114, 360, 359);
INSERT INTO public.games VALUES (212, 112, 11, 386);
INSERT INTO public.games VALUES (213, 112, 13, 922);
INSERT INTO public.games VALUES (214, 112, 11, 771);
INSERT INTO public.games VALUES (215, 116, 325, 324);
INSERT INTO public.games VALUES (216, 116, 818, 817);
INSERT INTO public.games VALUES (217, 117, 832, 831);
INSERT INTO public.games VALUES (218, 117, 958, 957);
INSERT INTO public.games VALUES (219, 116, 143, 140);
INSERT INTO public.games VALUES (220, 116, 81, 80);
INSERT INTO public.games VALUES (221, 116, 29, 28);
INSERT INTO public.games VALUES (222, 118, 26, 25);
INSERT INTO public.games VALUES (223, 118, 317, 316);
INSERT INTO public.games VALUES (224, 119, 204, 203);
INSERT INTO public.games VALUES (225, 119, 783, 782);
INSERT INTO public.games VALUES (226, 118, 401, 398);
INSERT INTO public.games VALUES (227, 118, 436, 435);
INSERT INTO public.games VALUES (228, 118, 44, 43);
INSERT INTO public.games VALUES (229, 120, 358, 357);
INSERT INTO public.games VALUES (230, 120, 52, 51);
INSERT INTO public.games VALUES (231, 121, 893, 892);
INSERT INTO public.games VALUES (232, 121, 248, 247);
INSERT INTO public.games VALUES (233, 120, 745, 742);
INSERT INTO public.games VALUES (234, 120, 18, 17);
INSERT INTO public.games VALUES (235, 120, 743, 742);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (94, 'user_1775167218854');
INSERT INTO public.users VALUES (95, 'user_1775167218853');
INSERT INTO public.users VALUES (96, 'user_1775167262273');
INSERT INTO public.users VALUES (97, 'user_1775167262272');
INSERT INTO public.users VALUES (98, 'user_1775167279518');
INSERT INTO public.users VALUES (99, 'user_1775167279517');
INSERT INTO public.users VALUES (100, 'user_1775167295896');
INSERT INTO public.users VALUES (101, 'user_1775167295895');
INSERT INTO public.users VALUES (102, 'user_1775167601463');
INSERT INTO public.users VALUES (103, 'user_1775167601462');
INSERT INTO public.users VALUES (104, 'user_1775167616535');
INSERT INTO public.users VALUES (105, 'user_1775167616534');
INSERT INTO public.users VALUES (106, 'user_1775167873854');
INSERT INTO public.users VALUES (107, 'user_1775167873853');
INSERT INTO public.users VALUES (108, 'user_1775167881519');
INSERT INTO public.users VALUES (109, 'user_1775167881518');
INSERT INTO public.users VALUES (110, 'user_1775168193074');
INSERT INTO public.users VALUES (111, 'user_1775168193073');
INSERT INTO public.users VALUES (112, 'abc');
INSERT INTO public.users VALUES (113, 'def');
INSERT INTO public.users VALUES (114, 'user_1775168717350');
INSERT INTO public.users VALUES (115, 'user_1775168717349');
INSERT INTO public.users VALUES (116, 'user_1775169071164');
INSERT INTO public.users VALUES (117, 'user_1775169071163');
INSERT INTO public.users VALUES (118, 'user_1775169193536');
INSERT INTO public.users VALUES (119, 'user_1775169193535');
INSERT INTO public.users VALUES (120, 'user_1775169201267');
INSERT INTO public.users VALUES (121, 'user_1775169201266');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 235, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 121, true);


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

