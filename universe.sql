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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(40) NOT NULL,
    size_in_lightyears integer,
    year_identified integer,
    can_be_seen_by_named_eye boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(40) NOT NULL,
    moon_id integer NOT NULL,
    diameter_in_km integer,
    visible_by_naked_eye boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: other_objects; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.other_objects (
    name character varying(40) NOT NULL,
    type_of_object character varying(40),
    year_identified integer,
    description_of_object text,
    other_objects_id integer NOT NULL,
    visible_by_naked_eye boolean
);


ALTER TABLE public.other_objects OWNER TO freecodecamp;

--
-- Name: other_objects_other_objects_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.other_objects_other_objects_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.other_objects_other_objects_id_seq OWNER TO freecodecamp;

--
-- Name: other_objects_other_objects_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.other_objects_other_objects_id_seq OWNED BY public.other_objects.other_objects_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(40) NOT NULL,
    planet_id integer NOT NULL,
    diameter_in_km integer,
    number_of_moons integer,
    visible_by_naked_eye boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(40),
    size_in_solar_masses numeric NOT NULL,
    planets_in_system integer,
    absolute_magnitude integer,
    spectral_type character varying(1),
    can_be_seen_by_named_eye boolean,
    star_id integer NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: other_objects other_objects_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other_objects ALTER COLUMN other_objects_id SET DEFAULT nextval('public.other_objects_other_objects_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Milkyway', 120000, 1610, true, 1);
INSERT INTO public.galaxy VALUES ('Galaxy far, far away', 120000, 1978, true, 2);
INSERT INTO public.galaxy VALUES ('Andromeda', 260000, 964, true, 3);
INSERT INTO public.galaxy VALUES ('Black Eye Galaxy', 70000, 1779, false, 4);
INSERT INTO public.galaxy VALUES ('Ford Galaxie 500', 0, 1962, true, 5);
INSERT INTO public.galaxy VALUES ('Super Mario Galaxy', 35, 2007, true, 6);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Ganymede', 1, 5268, true, 5);
INSERT INTO public.moon VALUES ('Titan', 2, 5150, false, 6);
INSERT INTO public.moon VALUES ('Callisto', 3, 4821, true, 5);
INSERT INTO public.moon VALUES ('Io', 4, 3643, true, 5);
INSERT INTO public.moon VALUES ('Luna', 5, 3474, true, 1);
INSERT INTO public.moon VALUES ('Europa', 6, 3122, true, 5);
INSERT INTO public.moon VALUES ('Triton', 7, 2707, false, 8);
INSERT INTO public.moon VALUES ('Rhea', 8, 1529, false, 6);
INSERT INTO public.moon VALUES ('Oberon', 9, 1523, false, 7);
INSERT INTO public.moon VALUES ('Iapetus', 10, 1469, false, 6);
INSERT INTO public.moon VALUES ('Charon', 11, 1212, false, 9);
INSERT INTO public.moon VALUES ('Umbriel', 12, 1169, false, 7);
INSERT INTO public.moon VALUES ('Ariel', 13, 1158, false, 7);
INSERT INTO public.moon VALUES ('Dione', 14, 1123, false, 6);
INSERT INTO public.moon VALUES ('Tethys', 15, 1062, false, 6);
INSERT INTO public.moon VALUES ('Enceladus', 16, 504, false, 6);
INSERT INTO public.moon VALUES ('Miranda', 17, 471, false, 7);
INSERT INTO public.moon VALUES ('Yavin 4', 18, 10200, true, 10);
INSERT INTO public.moon VALUES ('Yavin 8', 19, 8785, true, 10);
INSERT INTO public.moon VALUES ('Yavin 13', 20, 6540, false, 10);


--
-- Data for Name: other_objects; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.other_objects VALUES ('Restaurant at the End of the Universe', 'Fine Dining Establishment', 1980, 'A time travelling restaurant that allows diners to watch the end of the universe while trying to score with their date.', 1, true);
INSERT INTO public.other_objects VALUES ('Naruto Smith', 'Gigantic Biological Offspring', 2021, 'Giant Incest Monster', 2, true);
INSERT INTO public.other_objects VALUES ('T.A.R.D.I.S.', 'Time and Relative Dimension in Space', 1963, 'Sentient, Timey-wimey knick-knack that
 is larger on the inside', 3, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', 1, 4800, 0, true, 1);
INSERT INTO public.planet VALUES ('Venus', 2, 12104, 0, true, 1);
INSERT INTO public.planet VALUES ('Earth', 3, 12742, 1, true, 1);
INSERT INTO public.planet VALUES ('Mars', 4, 6780, 2, true, 1);
INSERT INTO public.planet VALUES ('Jupiter', 5, 139822, 85, true, 1);
INSERT INTO public.planet VALUES ('Saturn', 6, 116464, 145, true, 1);
INSERT INTO public.planet VALUES ('Uranus', 7, 50724, 28, true, 1);
INSERT INTO public.planet VALUES ('Neptune', 8, 49224, 16, false, 1);
INSERT INTO public.planet VALUES ('Pluto', 9, 2376, 5, false, 1);
INSERT INTO public.planet VALUES ('Yavin Prime', 10, 198500, 26, true, 2);
INSERT INTO public.planet VALUES ('Planet Fitness', 11, 1, 100000, true, 1);
INSERT INTO public.planet VALUES ('Ygam', 12, 1300000, 2, true, 2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Sol', 1, 9, 5, 'G', true, 1, 1);
INSERT INTO public.star VALUES ('Betelgeuse', 1400, 0, -6, 'M', true, 2, 1);
INSERT INTO public.star VALUES ('Rigel', 70, 14, -6, 'B', true, 3, 1);
INSERT INTO public.star VALUES ('Vega', 3, 4, 1, 'A', true, 4, 1);
INSERT INTO public.star VALUES ('Yavin', 420, 1, -6, 'K', false, 5, 2);
INSERT INTO public.star VALUES ('Mirach', 120, 0, -4, 'M', false, 6, 3);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: other_objects_other_objects_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.other_objects_other_objects_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: other_objects other_objects_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other_objects
    ADD CONSTRAINT other_objects_name_key UNIQUE (name);


--
-- Name: other_objects other_objects_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other_objects
    ADD CONSTRAINT other_objects_pkey PRIMARY KEY (other_objects_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

