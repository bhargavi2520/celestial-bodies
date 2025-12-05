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
    name character varying(30),
    description text,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric(100,9),
    has_life boolean,
    is_spherical boolean,
    rings integer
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
    name character varying(30),
    description text,
    age_in_millions_of_years integer NOT NULL,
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30),
    description text,
    age_in_millions_of_years integer NOT NULL,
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
    name character varying(30),
    description text,
    age_in_millions_of_years integer NOT NULL,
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
-- Name: system; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.system (
    description text,
    no_of_planets integer NOT NULL,
    age_of_system integer NOT NULL,
    system_id integer NOT NULL,
    name character varying(30)
);


ALTER TABLE public.system OWNER TO freecodecamp;

--
-- Name: system_system_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.system_system_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.system_system_id_seq OWNER TO freecodecamp;

--
-- Name: system_system_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.system_system_id_seq OWNED BY public.system.system_id;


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
-- Name: system system_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.system ALTER COLUMN system_id SET DEFAULT nextval('public.system_system_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES 
(1, 'Milky Way', 'Home galaxy of Earth; barred spiral galaxy', 13, 0, true, true, 200_000_000_000);
INSERT INTO public.galaxy VALUES 
(2, 'Andromeda', 'Closest large galaxy to the Milky Way; spiral galaxy', 10, 2_537_000, false, true, 1_000_000_000_000);
INSERT INTO public.galaxy VALUES 
(3, 'Triangulum Galaxy', 'Third-largest in the Local Group; spiral galaxy', 12, 2_730_000, false, true, 40_000_000_000);
INSERT INTO public.galaxy VALUES 
(4, 'Sombrero Galaxy', 'Bright galaxy with a huge central bulge; looks like a sombrero', 13, 31_000_000, false, true, 100_000_000_000);
INSERT INTO public.galaxy VALUES 
(5, 'Whirlpool Galaxy', 'Famous interacting spiral galaxy with striking arms', 10, 23_000_000, false, true, 100_000_000_000);
INSERT INTO public.galaxy VALUES 
(6, 'Large Magellanic Cloud', 'Irregular dwarf galaxy orbiting the Milky Way', 13, 160_000, false, true, 20_000_000_000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES 
(1, 'Moon', 'Earth’s only natural satellite', 4520, 1);
INSERT INTO public.moon VALUES 
(2, 'Phobos', 'Inner moon of Mars, irregular shape', 4500, 6);
INSERT INTO public.moon VALUES 
(3, 'Deimos', 'Outer small moon of Mars', 4500, 6);
INSERT INTO public.moon VALUES 
(4, 'Io', 'Most volcanically active body in the Solar System', 4520, 4);
INSERT INTO public.moon VALUES 
(5, 'Europa', 'Icy moon suspected to have a subsurface ocean', 4520, 4);
INSERT INTO public.moon VALUES 
(6, 'Ganymede', 'Largest moon in the Solar System', 4520, 4);
INSERT INTO public.moon VALUES 
(7, 'Callisto', 'Heavily cratered ancient moon', 4520, 4);
INSERT INTO public.moon VALUES 
(8, 'Titan', 'Saturn’s largest moon with thick atmosphere', 4520, 3);
INSERT INTO public.moon VALUES 
(9, 'Enceladus', 'Contains geysers ejecting water vapor', 4520, 3);
INSERT INTO public.moon VALUES 
(10, 'Rhea', 'Second-largest moon of Saturn', 4520, 3);
INSERT INTO public.moon VALUES 
(11, 'Tethys', 'Icy moon with large impact crater', 4520, 3);
INSERT INTO public.moon VALUES 
(12, 'Dione', 'Cratered and streaked icy moon', 4520, 3);
INSERT INTO public.moon VALUES 
(13, 'Iapetus', 'Two-toned coloration; dark and bright sides', 4520, 3);
INSERT INTO public.moon VALUES 
(14, 'Mimas', 'Small moon with a large crater (looks like Death Star)', 4520, 3);
INSERT INTO public.moon VALUES 
(15, 'Hyperion', 'Chaotic rotation, sponge-like surface', 4520, 3);
INSERT INTO public.moon VALUES 
(16, 'Triton', 'Largest moon of Neptune, retrograde orbit', 4520, 8);
INSERT INTO public.moon VALUES 
(17, 'Nereid', 'Highly eccentric orbit around Neptune', 4520, 8);
INSERT INTO public.moon VALUES 
(18, 'Charon', 'Largest moon of Pluto; forms a binary system', 4520, 9);
INSERT INTO public.moon VALUES 
(19, 'Styx', 'Small moon of Pluto, irregular shape', 4500, 9);
INSERT INTO public.moon VALUES 
(20, 'Hydra', 'Outer moon of Pluto with reflective surface', 4500, 9);

--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1,'Earth','Only known planet with life; has liquid water',4540,1);
INSERT INTO public.planet VALUES (2,'Mercury','Smallest planet; closest to the Sun',4500,1);
INSERT INTO public.planet VALUES (3,'Saturn','Gas giant known for its rings',4500,1);
INSERT INTO public.planet VALUES (4,'Jupiter','Largest planet in the Solar System',4500,1);
INSERT INTO public.planet VALUES (5,'Venus','Thick toxic atmosphere; hottest planet',4500,1);
INSERT INTO public.planet VALUES (6,'Mars','Red planet with possibility of past water',4500,1);
INSERT INTO public.planet VALUES (7,'Neptune','Cold, windy ice giant; deep blue color',4500,1);
INSERT INTO public.planet VALUES (8,'Uranus','Ice giant tilted on its side',4500,1);
INSERT INTO public.planet VALUES (9,'Kepler-22b','Potentially habitable exoplanet',4000,4);
INSERT INTO public.planet VALUES (10,'Proxima Centauri b','Closest known exoplanet to Earth',4800,5);
INSERT INTO public.planet VALUES (11,'Gliese 581c','Super-Earth in the Gliese system',6000,6);
INSERT INTO public.planet VALUES (12,'HD 189733 b','Blue hot Jupiter with extreme winds',6000,4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1,'Sun','G-type main-sequence star; supports life on Earth',4600,1);
INSERT INTO public.star VALUES (2,'Proxima Centauri','Closest known star to the Sun',4500,5);
INSERT INTO public.star VALUES (3,'Alpha Centauri A','Bright G-type star in the Alpha Centauri system',5500,5);
INSERT INTO public.star VALUES (4,'Alpha Centauri B','K-type companion star to Alpha Centauri A',5500,5);
INSERT INTO public.star VALUES (5,'Kepler-22','Host star of exoplanet Kepler-22b',4000,1);
INSERT INTO public.star VALUES (6,'Gliese 581','Red dwarf star hosting multiple exoplanets',7000,6);


--
-- Data for Name: system; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.system VALUES ('Contains the Sun and eight planets',4600,8,1,'Solar System');
INSERT INTO public.system VALUES ('Star system containing Proxima Centauri and exoplanet Proxima b',4500,2,5,'Proxima Centauri System');
INSERT INTO public.system VALUES ('Star system hosting the exoplanet Kepler-22b',4000,1,1,'Kepler-22 System');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: system_system_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.system_system_id_seq', 1, false);


--
-- Name: galaxy galaxy_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_description_key UNIQUE (description);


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
-- Name: moon moon_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_description_key UNIQUE (description);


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
-- Name: planet planet_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_description_key UNIQUE (description);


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
-- Name: star star_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_description_key UNIQUE (description);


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
-- Name: system system_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.system
    ADD CONSTRAINT system_name_key UNIQUE (name);


--
-- Name: system system_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.system
    ADD CONSTRAINT system_pkey PRIMARY KEY (system_id);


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

