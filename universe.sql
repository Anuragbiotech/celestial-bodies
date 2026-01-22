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
-- Name: asteroid_belt; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid_belt (
    asteroid_belt_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    estimated_objects integer NOT NULL,
    average_distance_au numeric(6,3) NOT NULL,
    is_main_belt boolean NOT NULL
);


ALTER TABLE public.asteroid_belt OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_belt_asteroid_belt_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_belt_asteroid_belt_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_belt_asteroid_belt_id_seq OWNED BY public.asteroid_belt.asteroid_belt_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    diameter_light_years numeric(10,2) NOT NULL,
    has_supermassive_black_hole boolean NOT NULL,
    is_spiral boolean NOT NULL,
    estimated_stars_billions integer NOT NULL,
    distance_from_milky_way_mly integer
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
    planet_id integer NOT NULL,
    description text,
    diameter_km integer NOT NULL,
    orbital_period_days numeric(8,3) NOT NULL,
    is_tidally_locked boolean NOT NULL,
    has_geological_activity boolean NOT NULL,
    surface_temperature_k integer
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
    star_id integer NOT NULL,
    orbital_period_days numeric(10,3) NOT NULL,
    radius_earth_radii numeric(8,3),
    has_atmosphere boolean NOT NULL,
    is_habitable_candidate boolean NOT NULL,
    moons_count integer NOT NULL,
    discovery_year integer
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
    galaxy_id integer NOT NULL,
    spectral_type character varying(10) NOT NULL,
    mass_solar_masses numeric(6,3),
    is_main_sequence boolean DEFAULT false NOT NULL,
    has_planetary_system boolean DEFAULT false NOT NULL,
    luminosity_solar integer,
    age_billions_years integer DEFAULT 0 NOT NULL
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
-- Name: asteroid_belt asteroid_belt_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt ALTER COLUMN asteroid_belt_id SET DEFAULT nextval('public.asteroid_belt_asteroid_belt_id_seq'::regclass);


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
-- Data for Name: asteroid_belt; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid_belt VALUES (1, 'Main Asteroid Belt', 1, 1000000, 2.700, true);
INSERT INTO public.asteroid_belt VALUES (2, 'Kuiper Belt', 1, 100000, 40.000, false);
INSERT INTO public.asteroid_belt VALUES (3, 'Hypothetical Proxima Belt', 2, 50000, 1.500, true);
INSERT INTO public.asteroid_belt VALUES (4, 'Alpha Centauri Asteroids', 4, 20000, 2.100, true);
INSERT INTO public.asteroid_belt VALUES (5, 'Kepler Debris Disk', 1, 150000, 3.500, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 100000.00, true, true, 250, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy', 220000.00, true, true, 1000, 3);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third largest in Local Group', 60000.00, false, true, 40, 3);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Distinctive hat-like appearance', 50000.00, true, true, 100, 29);
INSERT INTO public.galaxy VALUES (5, 'Centaurus A', 'Prominent radio source', 60000.00, true, false, 100, 13);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'Iconic interacting galaxy', 76000.00, true, true, 100, 23);
INSERT INTO public.galaxy VALUES (7, 'Large Magellanic Cloud', 'Satellite of Milky Way', 14000.00, false, false, 10, 0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, 'Earth''s only natural satellite', 3474, 27.322, true, false, 250);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 'Larger moon of Mars', 22, 0.319, true, false, 230);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 'Smaller moon of Mars', 12, 1.263, true, false, 233);
INSERT INTO public.moon VALUES (4, 'Io', 3, 'Most volcanically active body', 3643, 1.769, true, true, 110);
INSERT INTO public.moon VALUES (5, 'Europa', 3, 'Icy moon with subsurface ocean', 3122, 3.551, true, true, 102);
INSERT INTO public.moon VALUES (6, 'Ganymede', 3, 'Largest moon in Solar System', 5268, 7.154, true, false, 110);
INSERT INTO public.moon VALUES (7, 'Callisto', 3, 'Heavily cratered moon', 4821, 16.689, true, false, 134);
INSERT INTO public.moon VALUES (8, 'Titan', 14, 'Thick atmosphere, lakes of methane', 5150, 15.945, true, true, 94);
INSERT INTO public.moon VALUES (9, 'Enceladus', 14, 'Geysers of water ice', 504, 1.370, true, true, 75);
INSERT INTO public.moon VALUES (10, 'Mimas', 14, 'Death Star-like crater', 396, 0.942, true, false, 64);
INSERT INTO public.moon VALUES (11, 'Triton', 15, 'Retrograde orbit, geysers', 2707, 5.877, true, true, 38);
INSERT INTO public.moon VALUES (12, 'Charon', 1, 'Pluto''s largest moon (hypothetical)', 1212, 6.387, true, false, 50);
INSERT INTO public.moon VALUES (13, 'Luna 1', 4, 'Fictional moon of Proxima b', 1000, 5.000, true, false, 200);
INSERT INTO public.moon VALUES (14, 'Luna 2', 4, 'Another moon', 800, 10.000, true, false, 180);
INSERT INTO public.moon VALUES (15, 'Kepler Moon A', 6, 'Hypothetical habitable moon', 2000, 12.500, true, true, 288);
INSERT INTO public.moon VALUES (16, 'Kepler Moon B', 6, 'Second moon', 1500, 20.000, true, false, 250);
INSERT INTO public.moon VALUES (17, 'TRAPPIST Moon 1', 7, 'Small icy moon', 600, 2.100, true, false, 200);
INSERT INTO public.moon VALUES (18, 'TRAPPIST Moon 2', 8, 'Potential subsurface ocean', 1800, 8.300, true, true, 220);
INSERT INTO public.moon VALUES (19, 'HD Moon', 10, 'Hot Jupiter moon', 3000, 1.200, true, false, 1200);
INSERT INTO public.moon VALUES (20, 'Pegasus Moon', 11, 'Hypothetical moon', 2500, 2.500, true, false, 1000);
INSERT INTO public.moon VALUES (21, 'Rhea', 14, 'Ringed moon of Saturn', 1528, 4.518, true, false, 80);
INSERT INTO public.moon VALUES (22, 'Iapetus', 14, 'Two-tone coloration', 1470, 79.330, true, false, 90);
INSERT INTO public.moon VALUES (23, 'Dione', 14, 'Icy moon with wispy terrain', 1123, 2.737, true, false, 85);
INSERT INTO public.moon VALUES (24, 'Tethys', 14, 'Large crater Odysseus', 1062, 1.888, true, false, 86);
INSERT INTO public.moon VALUES (25, 'Hyperion', 14, 'Chaotic rotation', 270, 21.277, false, false, 93);
INSERT INTO public.moon VALUES (26, 'Phoebe', 14, 'Captured asteroid moon', 213, 550.310, false, false, 100);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 365.256, 1.000, true, true, 1, NULL);
INSERT INTO public.planet VALUES (2, 'Mars', 1, 686.980, 0.532, true, false, 2, NULL);
INSERT INTO public.planet VALUES (3, 'Jupiter', 1, 4332.589, 11.209, true, false, 95, NULL);
INSERT INTO public.planet VALUES (4, 'Proxima b', 2, 11.186, 1.170, true, true, 0, 2016);
INSERT INTO public.planet VALUES (5, 'Alpha Centauri Bb', 4, 3.236, 1.130, true, false, 0, 2012);
INSERT INTO public.planet VALUES (6, 'Kepler-22b', 1, 289.862, 2.400, true, true, 0, 2011);
INSERT INTO public.planet VALUES (7, 'TRAPPIST-1d', 1, 4.049, 0.770, true, true, 0, 2016);
INSERT INTO public.planet VALUES (8, 'TRAPPIST-1e', 1, 6.101, 0.920, true, true, 0, 2016);
INSERT INTO public.planet VALUES (9, 'TRAPPIST-1f', 1, 9.207, 1.045, true, true, 0, 2017);
INSERT INTO public.planet VALUES (10, 'HD 209458 b', 1, 3.525, 13.500, true, false, 0, 1999);
INSERT INTO public.planet VALUES (11, '51 Pegasi b', 1, 4.231, 15.000, true, false, 0, 1995);
INSERT INTO public.planet VALUES (12, 'Mercury', 1, 87.969, 0.383, false, false, 0, NULL);
INSERT INTO public.planet VALUES (13, 'Venus', 1, 224.701, 0.949, true, false, 0, NULL);
INSERT INTO public.planet VALUES (14, 'Saturn', 1, 10759.220, 9.449, true, false, 146, NULL);
INSERT INTO public.planet VALUES (15, 'Neptune', 1, 60182.000, 3.883, true, false, 16, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 1.000, true, true, 1, 5);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5Ve', 0.122, true, true, 0, 5);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 'A1V', 2.063, true, false, 25, 0);
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 1, 'G2V', 1.100, true, true, 2, 5);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 1, 'M1-2Ia-Iab', 11.600, false, false, 126000, 0);
INSERT INTO public.star VALUES (6, 'Rigel', 1, 'B8Ia', 21.000, false, false, 120000, 0);
INSERT INTO public.star VALUES (7, 'Alpheratz', 2, 'B8IV', 3.800, false, false, 240, 0);
INSERT INTO public.star VALUES (8, 'Mirach', 2, 'M0III', 4.000, false, false, 200, 2);


--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_belt_asteroid_belt_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 26, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: asteroid_belt asteroid_belt_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_name_key UNIQUE (name);


--
-- Name: asteroid_belt asteroid_belt_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_pkey PRIMARY KEY (asteroid_belt_id);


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
-- Name: asteroid_belt asteroid_belt_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

