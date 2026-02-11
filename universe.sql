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
    has_life boolean,
    size integer,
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
-- Name: job; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.job (
    job_id integer NOT NULL,
    name character varying(50) NOT NULL,
    min_salary_in_thousands numeric,
    max_salary_in_thousands numeric,
    personal_ranking integer
);


ALTER TABLE public.job OWNER TO freecodecamp;

--
-- Name: job_job_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.job_job_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.job_job_id_seq OWNER TO freecodecamp;

--
-- Name: job_job_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.job_job_id_seq OWNED BY public.job.job_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    planet_id integer NOT NULL,
    is_spherical boolean,
    age_in_millions_of_years integer,
    distance_from_earth integer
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
    star_id integer NOT NULL,
    diameter integer,
    is_spherical boolean,
    age_in_millions_of_years integer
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
    galaxy_id integer NOT NULL,
    distance_from_earth integer,
    has_life boolean,
    description text,
    diameter integer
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
-- Name: job job_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.job ALTER COLUMN job_id SET DEFAULT nextval('public.job_job_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Milky Way', true, 105700, 13600, 'Home galaxy containing Earth and Solar System');
INSERT INTO public.galaxy VALUES (2, 'Andromeda (M31)', false, 220000, 10000, 'Nearest major spiral galaxy to the Milky Way');
INSERT INTO public.galaxy VALUES (3, 'Triangulum (M33)', false, 60000, 12000, 'Small spiral galaxy in the Local Group');
INSERT INTO public.galaxy VALUES (4, 'Sombrero Galaxy (M104)', false, 50000, 13000, 'Bright galaxy with a distinctive dust ring');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool Galaxy (M51)', false, 76000, 400, 'Interacting spiral galaxy with strong star formation');
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud (LMC)', false, 14000, 13000, 'Satellite galaxy of the Milky Way');


--
-- Data for Name: job; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.job VALUES (1, 'Software Engineer', 90000, 140000, 1);
INSERT INTO public.job VALUES (2, 'Data Scientist', 100000, 160000, 2);
INSERT INTO public.job VALUES (3, 'DevOps Engineer', 95000, 150000, 3);
INSERT INTO public.job VALUES (4, 'Product Manager', 105000, 170000, 4);
INSERT INTO public.job VALUES (5, 'Cybersecurity Analyst', 85000, 135000, 5);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, true, 4520, 0);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, false, 4500, 77);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, false, 4500, 77);
INSERT INTO public.moon VALUES (4, 'Io', 5, true, 4500, 628);
INSERT INTO public.moon VALUES (5, 'Europa', 5, true, 4500, 628);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, true, 4500, 628);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, true, 4500, 628);
INSERT INTO public.moon VALUES (8, 'Titan', 6, true, 4500, 1200);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, true, 4500, 1200);
INSERT INTO public.moon VALUES (10, 'Rhea', 6, true, 4500, 1200);
INSERT INTO public.moon VALUES (11, 'Iapetus', 6, true, 4500, 1200);
INSERT INTO public.moon VALUES (12, 'Dione', 6, true, 4500, 1200);
INSERT INTO public.moon VALUES (13, 'Tethys', 6, true, 4500, 1200);
INSERT INTO public.moon VALUES (14, 'Miranda', 7, true, 4500, 2900);
INSERT INTO public.moon VALUES (15, 'Ariel', 7, true, 4500, 2900);
INSERT INTO public.moon VALUES (16, 'Umbriel', 7, true, 4500, 2900);
INSERT INTO public.moon VALUES (17, 'Titania', 7, true, 4500, 2900);
INSERT INTO public.moon VALUES (18, 'Oberon', 7, true, 4500, 2900);
INSERT INTO public.moon VALUES (19, 'Triton', 8, true, 4500, 4300);
INSERT INTO public.moon VALUES (20, 'Charon', 9, true, 4500, 4);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 4879, true, 4500);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 12104, true, 4500);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 12742, true, 4540);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 6779, true, 4500);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 139820, true, 4600);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 116460, true, 4500);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 50724, true, 4500);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 49244, true, 4500);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 11400, true, 4800);
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 19000, true, 4800);
INSERT INTO public.planet VALUES (11, 'Sirius b I', 3, 9000, true, 300);
INSERT INTO public.planet VALUES (12, 'Vega I', 6, 15000, true, 500);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 0, true, 'Main sequence star powering life on Earth', 1392700);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 4, false, 'Closest star to the Sun in Alpha Centauri system', 200000);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 9, false, 'Brightest star visible from Earth', 2400000);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 642, false, 'Red supergiant nearing the end of its life', 1200000000);
INSERT INTO public.star VALUES (5, 'Rigel', 1, 860, false, 'Blue supergiant star in the Orion constellation', 110000000);
INSERT INTO public.star VALUES (6, 'Vega', 1, 25, false, 'Bright star used as a reference for stellar magnitude', 2360000);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: job_job_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.job_job_id_seq', 5, true);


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
-- Name: job job_personal_ranking_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.job
    ADD CONSTRAINT job_personal_ranking_key UNIQUE (personal_ranking);


--
-- Name: job job_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.job
    ADD CONSTRAINT job_pkey PRIMARY KEY (job_id);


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
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

