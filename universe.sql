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
-- Name: astronaut; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.astronaut (
    astronaut_id integer NOT NULL,
    name character varying(100) NOT NULL,
    missions_completed integer NOT NULL,
    is_active boolean NOT NULL,
    biography text
);


ALTER TABLE public.astronaut OWNER TO freecodecamp;

--
-- Name: astronaut_astronaut_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.astronaut_astronaut_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.astronaut_astronaut_id_seq OWNER TO freecodecamp;

--
-- Name: astronaut_astronaut_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.astronaut_astronaut_id_seq OWNED BY public.astronaut.astronaut_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    age_million_years integer NOT NULL,
    diameter_light_years numeric(12,2),
    has_black_hole boolean NOT NULL,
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
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    moon_type character varying(50) NOT NULL,
    diameter_km integer NOT NULL,
    is_spherical boolean NOT NULL,
    description text,
    planet_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    planet_type character varying(50) NOT NULL,
    orbital_period_days integer NOT NULL,
    distance_from_star numeric(12,2),
    has_life boolean NOT NULL,
    description text,
    star_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    star_type character varying(50) NOT NULL,
    temperature_k integer NOT NULL,
    is_spherical boolean NOT NULL,
    description text,
    galaxy_id integer NOT NULL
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
-- Name: astronaut astronaut_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronaut ALTER COLUMN astronaut_id SET DEFAULT nextval('public.astronaut_astronaut_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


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
-- Data for Name: astronaut; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.astronaut VALUES (1, 'Neil Armstrong', 2, false, 'The first person to walk on the Moon.');
INSERT INTO public.astronaut VALUES (2, 'Sally Ride', 2, false, 'The first American woman in space.');
INSERT INTO public.astronaut VALUES (3, 'Mae Jemison', 1, false, 'The first African American woman to travel into space.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral', 13600, 100000.00, true, 'The galaxy containing the Solar System.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, 220000.00, true, 'A large neighboring spiral galaxy.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 12000, 60000.00, true, 'The third-largest galaxy in the Local Group.');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Spiral', 13000, 76000.00, true, 'A spiral galaxy known for its distinct arms.');
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Spiral', 13250, 50000.00, true, 'A galaxy with a bright center and large dust ring.');
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 'Spiral', 12500, 170000.00, true, 'A face-on spiral galaxy with prominent arms.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Natural Satellite', 3474, true, 'Earth''s natural satellite.', 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Captured Asteroid', 22, false, 'The larger inner moon of Mars.', 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Captured Asteroid', 12, false, 'The smaller outer moon of Mars.', 2);
INSERT INTO public.moon VALUES (4, 'A-One Alpha', 'Rocky Moon', 3100, true, 'A fictional moon.', 3);
INSERT INTO public.moon VALUES (5, 'A-One Beta', 'Icy Moon', 2800, true, 'A fictional icy moon.', 3);
INSERT INTO public.moon VALUES (6, 'A-Two Alpha', 'Icy Moon', 1900, true, 'A fictional moon.', 4);
INSERT INTO public.moon VALUES (7, 'A-Two Beta', 'Irregular Moon', 450, false, 'A fictional irregular moon.', 4);
INSERT INTO public.moon VALUES (8, 'T-One Alpha', 'Rocky Moon', 1400, true, 'A fictional rocky moon.', 5);
INSERT INTO public.moon VALUES (9, 'T-One Beta', 'Irregular Moon', 300, false, 'A fictional irregular moon.', 5);
INSERT INTO public.moon VALUES (10, 'T-Two Alpha', 'Ocean Moon', 2500, true, 'A fictional moon containing liquid water.', 6);
INSERT INTO public.moon VALUES (11, 'T-Two Beta', 'Icy Moon', 1700, true, 'A fictional frozen moon.', 6);
INSERT INTO public.moon VALUES (12, 'W-One Alpha', 'Volcanic Moon', 3600, true, 'A fictional volcanic moon.', 7);
INSERT INTO public.moon VALUES (13, 'W-One Beta', 'Icy Moon', 2900, true, 'A fictional icy moon.', 7);
INSERT INTO public.moon VALUES (14, 'W-One Gamma', 'Rocky Moon', 2100, true, 'A fictional rocky moon.', 7);
INSERT INTO public.moon VALUES (15, 'W-Two Alpha', 'Natural Satellite', 1100, true, 'A fictional natural satellite.', 8);
INSERT INTO public.moon VALUES (16, 'S-One Alpha', 'Icy Moon', 4200, true, 'A fictional large icy moon.', 9);
INSERT INTO public.moon VALUES (17, 'S-One Beta', 'Irregular Moon', 750, false, 'A fictional irregular moon.', 9);
INSERT INTO public.moon VALUES (18, 'S-Two Alpha', 'Rocky Moon', 500, false, 'A fictional moon of a dwarf planet.', 10);
INSERT INTO public.moon VALUES (19, 'P-One Alpha', 'Rocky Moon', 1600, true, 'A fictional moon orbiting Pinwheel One.', 11);
INSERT INTO public.moon VALUES (20, 'P-Two Alpha', 'Icy Moon', 3300, true, 'A fictional moon orbiting Pinwheel Two.', 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Terrestrial', 365, 149.60, true, 'The third planet from the Sun.', 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'Terrestrial', 687, 227.90, false, 'A cold desert planet known as the Red Planet.', 1);
INSERT INTO public.planet VALUES (3, 'Andromeda One', 'Gas Giant', 900, 410.50, false, 'A fictional gas giant.', 2);
INSERT INTO public.planet VALUES (4, 'Andromeda Two', 'Ice Giant', 1350, 620.75, false, 'A fictional ice giant.', 2);
INSERT INTO public.planet VALUES (5, 'Triangulum One', 'Terrestrial', 220, 98.40, false, 'A fictional rocky planet.', 3);
INSERT INTO public.planet VALUES (6, 'Triangulum Two', 'Ocean Planet', 360, 130.25, true, 'A fictional planet covered mostly by water.', 3);
INSERT INTO public.planet VALUES (7, 'Whirlpool One', 'Gas Giant', 1700, 850.20, false, 'A fictional massive gas planet.', 4);
INSERT INTO public.planet VALUES (8, 'Whirlpool Two', 'Terrestrial', 410, 180.80, false, 'A fictional rocky world.', 4);
INSERT INTO public.planet VALUES (9, 'Sombrero One', 'Ice Giant', 2400, 1200.50, false, 'A fictional frozen giant planet.', 5);
INSERT INTO public.planet VALUES (10, 'Sombrero Two', 'Dwarf Planet', 4800, 2500.00, false, 'A fictional distant dwarf planet.', 5);
INSERT INTO public.planet VALUES (11, 'Pinwheel One', 'Terrestrial', 180, 75.30, false, 'A fictional planet orbiting a neutron star.', 6);
INSERT INTO public.planet VALUES (12, 'Pinwheel Two', 'Gas Giant', 780, 355.60, false, 'A fictional gas giant orbiting a neutron star.', 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-Type Main Sequence', 5778, true, 'The central star of the Solar System.', 1);
INSERT INTO public.star VALUES (2, 'Andromeda Alpha', 'Blue Giant', 15000, true, 'A fictional blue giant in the Andromeda galaxy.', 2);
INSERT INTO public.star VALUES (3, 'Triangulum Prime', 'Red Dwarf', 3400, true, 'A fictional red dwarf in the Triangulum galaxy.', 3);
INSERT INTO public.star VALUES (4, 'Whirlpool Major', 'Yellow Giant', 5100, true, 'A fictional yellow giant in the Whirlpool galaxy.', 4);
INSERT INTO public.star VALUES (5, 'Sombrero Central', 'White Dwarf', 11000, true, 'A fictional white dwarf in the Sombrero galaxy.', 5);
INSERT INTO public.star VALUES (6, 'Pinwheel Beacon', 'Neutron Star', 600000, true, 'A fictional neutron star in the Pinwheel galaxy.', 6);


--
-- Name: astronaut_astronaut_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.astronaut_astronaut_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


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
-- Name: astronaut astronaut_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronaut
    ADD CONSTRAINT astronaut_name_key UNIQUE (name);


--
-- Name: astronaut astronaut_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronaut
    ADD CONSTRAINT astronaut_pkey PRIMARY KEY (astronaut_id);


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

