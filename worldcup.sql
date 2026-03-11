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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
-- Name: game_dump; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.game_dump (
    id integer NOT NULL,
    year integer NOT NULL,
    round character varying NOT NULL,
    winner character varying NOT NULL,
    opponent character varying NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
);


ALTER TABLE public.game_dump OWNER TO freecodecamp;

--
-- Name: game_dump_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.game_dump_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.game_dump_id_seq OWNER TO freecodecamp;

--
-- Name: game_dump_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.game_dump_id_seq OWNED BY public.game_dump.id;


--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    year integer NOT NULL,
    round character varying NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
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
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: game_dump id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game_dump ALTER COLUMN id SET DEFAULT nextval('public.game_dump_id_seq'::regclass);


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: game_dump; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.game_dump VALUES (1, 2018, 'Final', '292', '301', 4, 2);
INSERT INTO public.game_dump VALUES (2, 2018, 'Third Place', '294', '298', 2, 0);
INSERT INTO public.game_dump VALUES (3, 2018, 'Semi-Final', '301', '298', 2, 1);
INSERT INTO public.game_dump VALUES (4, 2018, 'Semi-Final', '292', '294', 1, 0);
INSERT INTO public.game_dump VALUES (5, 2018, 'Quarter-Final', '301', '299', 3, 2);
INSERT INTO public.game_dump VALUES (6, 2018, 'Quarter-Final', '298', '290', 2, 0);
INSERT INTO public.game_dump VALUES (7, 2018, 'Quarter-Final', '294', '300', 2, 1);
INSERT INTO public.game_dump VALUES (8, 2018, 'Quarter-Final', '292', '295', 2, 0);
INSERT INTO public.game_dump VALUES (9, 2018, 'Eighth-Final', '298', '291', 2, 1);
INSERT INTO public.game_dump VALUES (10, 2018, 'Eighth-Final', '290', '320', 1, 0);
INSERT INTO public.game_dump VALUES (11, 2018, 'Eighth-Final', '294', '318', 3, 2);
INSERT INTO public.game_dump VALUES (12, 2018, 'Eighth-Final', '300', '324', 2, 0);
INSERT INTO public.game_dump VALUES (13, 2018, 'Eighth-Final', '301', '319', 2, 1);
INSERT INTO public.game_dump VALUES (14, 2018, 'Eighth-Final', '299', '311', 2, 1);
INSERT INTO public.game_dump VALUES (15, 2018, 'Eighth-Final', '295', '304', 2, 1);
INSERT INTO public.game_dump VALUES (16, 2018, 'Eighth-Final', '292', '297', 4, 3);
INSERT INTO public.game_dump VALUES (17, 2014, 'Final', '296', '297', 1, 0);
INSERT INTO public.game_dump VALUES (18, 2014, 'Third Place', '293', '300', 3, 0);
INSERT INTO public.game_dump VALUES (19, 2014, 'Semi-Final', '297', '293', 1, 0);
INSERT INTO public.game_dump VALUES (20, 2014, 'Semi-Final', '296', '300', 7, 1);
INSERT INTO public.game_dump VALUES (21, 2014, 'Quarter-Final', '293', '302', 1, 0);
INSERT INTO public.game_dump VALUES (22, 2014, 'Quarter-Final', '297', '294', 1, 0);
INSERT INTO public.game_dump VALUES (23, 2014, 'Quarter-Final', '300', '291', 2, 1);
INSERT INTO public.game_dump VALUES (24, 2014, 'Quarter-Final', '296', '292', 1, 0);
INSERT INTO public.game_dump VALUES (25, 2014, 'Eighth-Final', '300', '317', 2, 1);
INSERT INTO public.game_dump VALUES (26, 2014, 'Eighth-Final', '291', '295', 2, 0);
INSERT INTO public.game_dump VALUES (27, 2014, 'Eighth-Final', '292', '309', 2, 0);
INSERT INTO public.game_dump VALUES (28, 2014, 'Eighth-Final', '296', '306', 2, 1);
INSERT INTO public.game_dump VALUES (29, 2014, 'Eighth-Final', '293', '324', 2, 1);
INSERT INTO public.game_dump VALUES (30, 2014, 'Eighth-Final', '302', '316', 2, 1);
INSERT INTO public.game_dump VALUES (31, 2014, 'Eighth-Final', '297', '320', 1, 0);
INSERT INTO public.game_dump VALUES (32, 2014, 'Eighth-Final', '294', '308', 2, 1);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (257, 2018, 'Final', 292, 301, 4, 2);
INSERT INTO public.games VALUES (258, 2018, 'Third Place', 294, 298, 2, 0);
INSERT INTO public.games VALUES (259, 2018, 'Semi-Final', 301, 298, 2, 1);
INSERT INTO public.games VALUES (260, 2018, 'Semi-Final', 292, 294, 1, 0);
INSERT INTO public.games VALUES (261, 2018, 'Quarter-Final', 301, 299, 3, 2);
INSERT INTO public.games VALUES (262, 2018, 'Quarter-Final', 298, 290, 2, 0);
INSERT INTO public.games VALUES (263, 2018, 'Quarter-Final', 294, 300, 2, 1);
INSERT INTO public.games VALUES (264, 2018, 'Quarter-Final', 292, 295, 2, 0);
INSERT INTO public.games VALUES (265, 2018, 'Eighth-Final', 298, 291, 2, 1);
INSERT INTO public.games VALUES (266, 2018, 'Eighth-Final', 290, 320, 1, 0);
INSERT INTO public.games VALUES (267, 2018, 'Eighth-Final', 294, 318, 3, 2);
INSERT INTO public.games VALUES (268, 2018, 'Eighth-Final', 300, 324, 2, 0);
INSERT INTO public.games VALUES (269, 2018, 'Eighth-Final', 301, 319, 2, 1);
INSERT INTO public.games VALUES (270, 2018, 'Eighth-Final', 299, 311, 2, 1);
INSERT INTO public.games VALUES (271, 2018, 'Eighth-Final', 295, 304, 2, 1);
INSERT INTO public.games VALUES (272, 2018, 'Eighth-Final', 292, 297, 4, 3);
INSERT INTO public.games VALUES (273, 2014, 'Final', 296, 297, 1, 0);
INSERT INTO public.games VALUES (274, 2014, 'Third Place', 293, 300, 3, 0);
INSERT INTO public.games VALUES (275, 2014, 'Semi-Final', 297, 293, 1, 0);
INSERT INTO public.games VALUES (276, 2014, 'Semi-Final', 296, 300, 7, 1);
INSERT INTO public.games VALUES (277, 2014, 'Quarter-Final', 293, 302, 1, 0);
INSERT INTO public.games VALUES (278, 2014, 'Quarter-Final', 297, 294, 1, 0);
INSERT INTO public.games VALUES (279, 2014, 'Quarter-Final', 300, 291, 2, 1);
INSERT INTO public.games VALUES (280, 2014, 'Quarter-Final', 296, 292, 1, 0);
INSERT INTO public.games VALUES (281, 2014, 'Eighth-Final', 300, 317, 2, 1);
INSERT INTO public.games VALUES (282, 2014, 'Eighth-Final', 291, 295, 2, 0);
INSERT INTO public.games VALUES (283, 2014, 'Eighth-Final', 292, 309, 2, 0);
INSERT INTO public.games VALUES (284, 2014, 'Eighth-Final', 296, 306, 2, 1);
INSERT INTO public.games VALUES (285, 2014, 'Eighth-Final', 293, 324, 2, 1);
INSERT INTO public.games VALUES (286, 2014, 'Eighth-Final', 302, 316, 2, 1);
INSERT INTO public.games VALUES (287, 2014, 'Eighth-Final', 297, 320, 1, 0);
INSERT INTO public.games VALUES (288, 2014, 'Eighth-Final', 294, 308, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (290, 'Sweden');
INSERT INTO public.teams VALUES (291, 'Colombia');
INSERT INTO public.teams VALUES (292, 'France');
INSERT INTO public.teams VALUES (293, 'Netherlands');
INSERT INTO public.teams VALUES (294, 'Belgium');
INSERT INTO public.teams VALUES (295, 'Uruguay');
INSERT INTO public.teams VALUES (296, 'Germany');
INSERT INTO public.teams VALUES (297, 'Argentina');
INSERT INTO public.teams VALUES (298, 'England');
INSERT INTO public.teams VALUES (299, 'Russia');
INSERT INTO public.teams VALUES (300, 'Brazil');
INSERT INTO public.teams VALUES (301, 'Croatia');
INSERT INTO public.teams VALUES (302, 'Costa Rica');
INSERT INTO public.teams VALUES (304, 'Portugal');
INSERT INTO public.teams VALUES (306, 'Algeria');
INSERT INTO public.teams VALUES (308, 'United States');
INSERT INTO public.teams VALUES (309, 'Nigeria');
INSERT INTO public.teams VALUES (311, 'Spain');
INSERT INTO public.teams VALUES (316, 'Greece');
INSERT INTO public.teams VALUES (317, 'Chile');
INSERT INTO public.teams VALUES (318, 'Japan');
INSERT INTO public.teams VALUES (319, 'Denmark');
INSERT INTO public.teams VALUES (320, 'Switzerland');
INSERT INTO public.teams VALUES (324, 'Mexico');


--
-- Name: game_dump_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.game_dump_id_seq', 32, true);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 288, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 325, true);


--
-- Name: game_dump game_dump_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game_dump
    ADD CONSTRAINT game_dump_pkey PRIMARY KEY (id);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

