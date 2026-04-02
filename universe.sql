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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    orbital_period_years integer,
    distance_from_earth numeric,
    description text NOT NULL
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30),
    age_in_millions_of_years integer,
    number_of_stars integer NOT NULL,
    distance_from_earth numeric,
    description text NOT NULL,
    is_spherical boolean,
    has_life boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_galaxy_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_galaxy_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_galaxy_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_galaxy_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_galaxy_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    orbital_period_days integer,
    distance_from_earth numeric,
    description text NOT NULL,
    is_spherical boolean,
    has_life boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_moon_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_moon_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_moon_seq OWNER TO freecodecamp;

--
-- Name: moon_id_moon_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_moon_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_million_of_years integer,
    number_of_moons integer,
    distance_from_earth numeric,
    description text NOT NULL,
    has_life boolean,
    is_spherical boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_planet_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_planet_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_planet_seq OWNER TO freecodecamp;

--
-- Name: planet_id_planet_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_planet_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    temperature_kelvin integer,
    distance_from_earth numeric,
    description text NOT NULL,
    is_spherical boolean,
    has_life boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_star_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_star_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_star_seq OWNER TO freecodecamp;

--
-- Name: star_id_star_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_star_seq OWNED BY public.star.star_id;


--
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_galaxy_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_moon_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_planet_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_star_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 76, 0.00058, 'Cometa famoso periodico');
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 2533, 7.2, 'Muy brillante');
INSERT INTO public.comet VALUES (3, 'Encke', 3, 0.00024, 'Orbita corta');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'via lactea', 13600, 2500000, 0, 'Nuestra galaxia, contiene el sistema solar', false, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 100000000, 25370000, 'Galaxia espiral mas cercana a la via lactea', false, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulo', 5000, 40000000, 3000000, 'Galaxia pequeña del grupo local', false, false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 9000, 80000000, 29000000, 'Galaxia con nucleo brillante y forma peculiar', true, false);
INSERT INTO public.galaxy VALUES (5, 'Eliptica M87', 13000, 1000000, 5300000, 'Galaxia eliptica gigante con agujero negro supermasivo', true, false);
INSERT INTO public.galaxy VALUES (6, 'Gran nube de magallanes', 11000, 3000000, 16300, 'Galaxia satelite de la via lactea', false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Luna', 4500, 27, 0.000257, 'Satelite de la Tierra', true, false, 1);
INSERT INTO public.moon VALUES (22, 'Fobos', 4500, 0, 0.0000051, 'Luna de Marte', false, false, 2);
INSERT INTO public.moon VALUES (23, 'Deimos', 4500, 1, 0.000051, 'Luna pequeña', false, false, 3);
INSERT INTO public.moon VALUES (24, 'Io', 4500, 2, 0.000826, 'Volcanica', true, false, 4);
INSERT INTO public.moon VALUES (25, 'Europa', 4500, 4, 0.0000826, 'Hielo superficial', true, false, 5);
INSERT INTO public.moon VALUES (26, 'Ganimedes', 4500, 7, 0.000826, 'La mas grande', true, false, 6);
INSERT INTO public.moon VALUES (27, 'Calisto', 4500, 17, 0.000826, 'Muy craterizada', true, false, 7);
INSERT INTO public.moon VALUES (28, 'Titan', 4500, 16, 0.000150, 'Atmosfera densa', true, false, 8);
INSERT INTO public.moon VALUES (29, 'Encelado', 4500, 1, 0.000150, 'Geiseres de hielo', true, false, 9);
INSERT INTO public.moon VALUES (30, 'Rea', 4500, 5, 0.000150, 'Superficie helada', true, false, 10);
INSERT INTO public.moon VALUES (31, 'Japeto', 4500, 79, 0.000150, 'Dos colores', true, false, 11);
INSERT INTO public.moon VALUES (32, 'Dione', 4500, 3, 0.000150, 'Luna de Saturno', true, false, 12);
INSERT INTO public.moon VALUES (33, 'Tetis', 4500, 2, 0.000150, 'Gran crater', true, false, 1);
INSERT INTO public.moon VALUES (34, 'Miranda', 4500, 1, 0.000300, 'Superficie extraña', true, false, 2);
INSERT INTO public.moon VALUES (35, 'Ariel', 4500, 3, 0.000300, 'Brillante', true, false, 3);
INSERT INTO public.moon VALUES (36, 'Umbriel', 4500, 4, 0.000300, 'Oscura', true, false, 4);
INSERT INTO public.moon VALUES (37, 'Titania', 4500, 9, 0.000300, 'Grande', true, false, 5);
INSERT INTO public.moon VALUES (38, 'Oberon', 4500, 13, 0.000300, 'Exterior', true, false, 6);
INSERT INTO public.moon VALUES (39, 'Triton', 4500, 6, 0.000450, 'Orbita retrogada', true, false, 7);
INSERT INTO public.moon VALUES (40, 'Caronte', 4500, 6, 0.000600, 'Luna Pluton', true, false, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercurio', 4500, 0, 0.0000158, 'Pequeño y rocoso', false, true, 2);
INSERT INTO public.planet VALUES (2, 'Venus', 4500, 0, 0.0000272, 'Muy caliente', false, true, 1);
INSERT INTO public.planet VALUES (3, 'Tierra', 4500, 1, 0, 'Vida conocida', true, false, 1);
INSERT INTO public.planet VALUES (4, 'Marte', 4500, 2, 0.0000051, 'Planeta rojo', false, true, 3);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4500, 95, 0.0000826, ' Gigante rocoso', false, true, 4);
INSERT INTO public.planet VALUES (6, 'Saturno', 4500, 146, 0.000150, 'Con anillos', false, true, 5);
INSERT INTO public.planet VALUES (7, 'Urano', 4500, 27, 0.000300, 'Gigante helado', false, true, 6);
INSERT INTO public.planet VALUES (8, 'Neptuno', 4500, 14, 0.000450, 'Muy frio', false, true, 2);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 4000, 0, 600, 'Posible habitable', false, true, 3);
INSERT INTO public.planet VALUES (10, 'Proxima b', 4500, 0, 4.24, 'Exoplaneta cercano', false, true, 4);
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 4000, 0, 159, 'Jupiter caliente', false, true, 5);
INSERT INTO public.planet VALUES (12, 'Gliese 581g', 7000, 0, 20, 'Zona habitable', false, true, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 4600, 5778, 0, 'Estrella del sistema solar', true, false, 1);
INSERT INTO public.star VALUES (2, 'Sirio', 300, 9940, 8.6, 'La estrella mas brillante del cielo nocturno', true, false, 2);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 8000, 3500, 642.5, 'Supergigante roja en la constelacion de Orion', true, false, 1);
INSERT INTO public.star VALUES (4, 'Rigel', 8000, 12100, 860, 'Estrella azul brillante de Orion', true, false, 1);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 4500, 3042, 4.24, 'La estrella mas cercana al sol', true, false, 1);
INSERT INTO public.star VALUES (6, 'Vega', 455, 9600, 25, 'Estrella brillante en la constelacion de Lira', true, false, 3);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_id_galaxy_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_galaxy_seq', 6, true);


--
-- Name: moon_id_moon_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_moon_seq', 40, true);


--
-- Name: planet_id_planet_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_planet_seq', 12, true);


--
-- Name: star_id_star_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_star_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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
-- Name: moon moon_id_planet_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_id_planet_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_id_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_id_star_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_id_galaxy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_id_galaxy_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

