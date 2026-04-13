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
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years integer,
    description text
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
-- Name: galaxy_relate; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_relate (
    galaxy_relate_id integer NOT NULL,
    galaxy_id integer,
    planet_id integer,
    notes text,
    discovery_date date,
    name character varying(50) NOT NULL,
    description text,
    has_active_research boolean
);


ALTER TABLE public.galaxy_relate OWNER TO freecodecamp;

--
-- Name: galaxy_relate_galaxy_relate_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_relate_galaxy_relate_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_relate_galaxy_relate_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_relate_galaxy_relate_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_relate_galaxy_relate_id_seq OWNED BY public.galaxy_relate.galaxy_relate_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years integer,
    planet_id integer,
    is_spherical boolean,
    surface_temperature integer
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years integer,
    radius_of_planet numeric(10,1),
    has_life boolean,
    is_spherical boolean,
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
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years integer,
    description text,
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
-- Name: galaxy_relate galaxy_relate_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_relate ALTER COLUMN galaxy_relate_id SET DEFAULT nextval('public.galaxy_relate_galaxy_relate_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0, 13600, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2537000, 10000, NULL);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 3000000, 12000, NULL);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 29000000, 13250, NULL);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 23000000, 400, NULL);
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 17000000, 13000, NULL);


--
-- Data for Name: galaxy_relate; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_relate VALUES (1, 1, 1, 'Connection test 1', NULL, 'Link 1', NULL, NULL);
INSERT INTO public.galaxy_relate VALUES (2, 1, 2, 'Connection test 2', NULL, 'Link 2', NULL, NULL);
INSERT INTO public.galaxy_relate VALUES (3, 1, 3, 'Connection test 3', NULL, 'Link 3', NULL, NULL);
INSERT INTO public.galaxy_relate VALUES (4, 1, 1, NULL, NULL, 'Research Alpha', 'Exploring Mercury', true);
INSERT INTO public.galaxy_relate VALUES (5, 1, 2, NULL, NULL, 'Research Beta', 'Studying Venusian atmosphere', false);
INSERT INTO public.galaxy_relate VALUES (6, 1, 3, NULL, NULL, 'Research Gamma', 'Earth monitoring station', true);
INSERT INTO public.galaxy_relate VALUES (7, 1, 1, NULL, NULL, 'R1', NULL, NULL);
INSERT INTO public.galaxy_relate VALUES (8, 1, 2, NULL, NULL, 'R2', NULL, NULL);
INSERT INTO public.galaxy_relate VALUES (9, 1, 3, NULL, NULL, 'R3', NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 0, 4500, 3, NULL, NULL);
INSERT INTO public.moon VALUES (2, 'Phobos', 78, 4500, 4, NULL, NULL);
INSERT INTO public.moon VALUES (3, 'Deimos', 78, 4500, 4, NULL, NULL);
INSERT INTO public.moon VALUES (4, 'Io', 628, 4500, 5, NULL, NULL);
INSERT INTO public.moon VALUES (5, 'Europa', 628, 4500, 5, NULL, NULL);
INSERT INTO public.moon VALUES (6, 'Ganymede', 628, 4500, 5, NULL, NULL);
INSERT INTO public.moon VALUES (7, 'Callisto', 628, 4500, 5, NULL, NULL);
INSERT INTO public.moon VALUES (8, 'Titan', 1275, 4500, 6, NULL, NULL);
INSERT INTO public.moon VALUES (9, 'Enceladus', 1275, 4500, 6, NULL, NULL);
INSERT INTO public.moon VALUES (10, 'Mimas', 1275, 4500, 6, NULL, NULL);
INSERT INTO public.moon VALUES (11, 'Rhea', 1275, 4500, 6, NULL, NULL);
INSERT INTO public.moon VALUES (12, 'Dione', 1275, 4500, 6, NULL, NULL);
INSERT INTO public.moon VALUES (13, 'Tethys', 1275, 4500, 6, NULL, NULL);
INSERT INTO public.moon VALUES (14, 'Iapetus', 1275, 4500, 6, NULL, NULL);
INSERT INTO public.moon VALUES (15, 'Miranda', 2723, 4500, 7, NULL, NULL);
INSERT INTO public.moon VALUES (16, 'Ariel', 2723, 4500, 7, NULL, NULL);
INSERT INTO public.moon VALUES (17, 'Umbriel', 2723, 4500, 7, NULL, NULL);
INSERT INTO public.moon VALUES (18, 'Titania', 2723, 4500, 7, NULL, NULL);
INSERT INTO public.moon VALUES (19, 'Oberon', 2723, 4500, 7, NULL, NULL);
INSERT INTO public.moon VALUES (20, 'Triton', 4351, 4500, 8, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 91, 4500, 2439.7, false, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 41, 4500, 6051.8, false, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 0, 4540, 6371.0, true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 78, 4500, 3389.5, false, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 628, 4500, 69911.0, false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 1275, 4500, 58232.0, false, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 2723, 4500, 25362.0, false, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 4351, 4500, 24622.0, false, true, 1);
INSERT INTO public.planet VALUES (9, 'Sirius B-1', 8, 200, 5500.0, false, true, 2);
INSERT INTO public.planet VALUES (10, 'Proxima b', 4, 4850, 6800.0, false, true, 3);
INSERT INTO public.planet VALUES (11, 'Alpheratz Prime', 97, 1000, 8900.0, false, true, 4);
INSERT INTO public.planet VALUES (12, 'Spica Major', 260, 100, 15000.0, false, true, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 0, 4600, 'The center of our solar system', 1);
INSERT INTO public.star VALUES (2, 'Sirius', 8, 242, 'The brightest star in the night sky', 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri', 4, 6000, 'Closest star system to the Sun', 1);
INSERT INTO public.star VALUES (4, 'Alpheratz', 97, 360, 'Brightest star in Andromeda', 2);
INSERT INTO public.star VALUES (5, 'M33-01', 3000000, 5000, 'A massive star in Triangulum', 3);
INSERT INTO public.star VALUES (6, 'Spica', 260, 12, 'Brightest object in Virgo', 4);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: galaxy_relate_galaxy_relate_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_relate_galaxy_relate_id_seq', 9, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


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
-- Name: galaxy_relate galaxy_relate_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_relate
    ADD CONSTRAINT galaxy_relate_name_key UNIQUE (name);


--
-- Name: galaxy_relate galaxy_relate_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_relate
    ADD CONSTRAINT galaxy_relate_pkey PRIMARY KEY (galaxy_relate_id);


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
-- Name: galaxy_relate galaxy_relate_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_relate
    ADD CONSTRAINT galaxy_relate_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: galaxy_relate galaxy_relate_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_relate
    ADD CONSTRAINT galaxy_relate_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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
