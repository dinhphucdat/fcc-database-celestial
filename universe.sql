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
    name character varying(60) NOT NULL,
    my_preference integer,
    description text,
    age_billion_years numeric(100,5)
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
    name character varying(60),
    description text,
    haslife boolean,
    diameter_million_km numeric(1000,16),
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
    name character varying(60),
    diameter_million_km numeric(1000,16),
    number_of_moons integer NOT NULL,
    description text,
    star_id integer NOT NULL,
    haslife boolean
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
-- Name: planet_star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_star (
    planet_id integer NOT NULL,
    star_id integer NOT NULL,
    planet_star_id integer NOT NULL,
    name character varying(60) NOT NULL
);


ALTER TABLE public.planet_star OWNER TO freecodecamp;

--
-- Name: planet_star_planet_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_star_planet_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_star_planet_star_id_seq OWNER TO freecodecamp;

--
-- Name: planet_star_planet_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_star_planet_star_id_seq OWNED BY public.planet_star.planet_star_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    diameter_billion_km numeric(1000,16),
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
-- Name: planet_star planet_star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_star ALTER COLUMN planet_star_id SET DEFAULT nextval('public.planet_star_planet_star_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (2, 'Andromeda', 5, 'Our closest major neighbor. A massive spiral galaxy on a collision course to merge with us in about 4.5 billion years', 10.00000);
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 5, 'Named for its hat-like appearance, it features a massive central bulge and a thick, dark dust lane encircling its rim', 9.50000);
INSERT INTO public.galaxy VALUES (4, 'Triangulum', 5, 'The third-largest in our "Local Group." It is a smaller spiral known for its incredibly high rate of star formation', 10.00000);
INSERT INTO public.galaxy VALUES (5, 'Centaurus A', 5, 'A peculiar elliptical galaxy. It is one of the brightest radio sources in the sky and has a strange "scar" of dust across its middle', 13.00000);
INSERT INTO public.galaxy VALUES (6, 'Cigar', 5, 'A starburst galaxy. It looks like a long, thin cigar and is currently "erupting" with new stars due to a nearby galactic encounter', 13.00000);
INSERT INTO public.galaxy VALUES (1, 'Milky Way', 10, 'A barred spiral galaxy and our home. It has a central bar of stars and sweeping arms where our Sun lives', 13.60000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 'Only place outside Earth where humans have walked', false, 0.0034700000000000, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Moves so fast it orbits Mars three times a day', false, 0.0000200000000000, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smallest of the major moons; looks like a lumpy potato', false, 0.0000100000000000, 4);
INSERT INTO public.moon VALUES (4, 'Ganymede', 'Largest moon in the solar system (bigger than Mercury)', false, 0.0052700000000000, 11);
INSERT INTO public.moon VALUES (5, 'Callisto', 'The most heavily cratered object in our system', false, 0.0048200000000000, 11);
INSERT INTO public.moon VALUES (6, 'Io', 'Most volcanic body in the system; covered in sulfur', false, 0.0036400000000000, 11);
INSERT INTO public.moon VALUES (7, 'Europa', 'Has a global saltwater ocean hidden under thick ice', false, 0.0031200000000000, 11);
INSERT INTO public.moon VALUES (8, 'Titan', 'Has a thick atmosphere and lakes of liquid methane', false, 0.0051500000000000, 12);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Shoots giant "geysers" of water vapor into space', false, 0.0005000000000000, 12);
INSERT INTO public.moon VALUES (10, 'Triton', 'Orbits Neptune backwards (retrograde)', false, 0.0027100000000000, 14);
INSERT INTO public.moon VALUES (11, 'Proteus', 'Extremely dark moon; as black as soot.', false, 0.0004200000000000, 14);
INSERT INTO public.moon VALUES (12, 'Charon', 'So big it makes Pluto wobble as they orbit each other', false, 0.0012100000000000, 15);
INSERT INTO public.moon VALUES (13, 'Titania', 'The largest moon of Uranus; covered in giant fault lines', false, 0.0015780000000000, 13);
INSERT INTO public.moon VALUES (14, 'Oberon', 'The outermost large moon; has an ancient, heavily cratered surface', false, 0.0015230000000000, 13);
INSERT INTO public.moon VALUES (15, 'Ariel', 'The brightest moon of Uranus; shows signs of recent "ice-volcano" activity', false, 0.0011580000000000, 13);
INSERT INTO public.moon VALUES (16, 'Umbriel', 'The darkest of Uranus''s large moons; reflects very little light', false, 0.0011690000000000, 13);
INSERT INTO public.moon VALUES (17, 'Miranda', '"Frankenstein Moon"—looks like it was smashed apart and glued back together', false, 0.0004720000000000, 13);
INSERT INTO public.moon VALUES (18, 'Mimas', 'Known as the "Death Star" moon due to its massive Herschel Crater', false, 0.0003960000000000, 12);
INSERT INTO public.moon VALUES (19, 'Iapetus', '"Two-faced" moon—one half is pitch black, the other is snow white', false, 0.0014700000000000, 12);
INSERT INTO public.moon VALUES (20, 'Amalthea', 'An odd, potato-shaped moon that is the reddest object in the solar system', false, 0.0001670000000000, 11);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0.0049000000000000, 0, 'Terrestrial (Rock)', 1, false);
INSERT INTO public.planet VALUES (2, 'Venus', 0.0121000000000000, 0, 'Terrestrial (Rock)', 1, false);
INSERT INTO public.planet VALUES (3, 'Earth', 0.0127000000000000, 1, 'Terrestrial (Life-bearing)', 1, true);
INSERT INTO public.planet VALUES (4, 'Mars', 0.0068000000000000, 2, 'Terrestrial (Rock)', 1, false);
INSERT INTO public.planet VALUES (11, 'Jupiter', 0.1398000000000000, 95, 'Gas Giant', 1, false);
INSERT INTO public.planet VALUES (12, 'Saturn', 0.1165000000000000, 274, 'Gas Giant (Rings)', 1, false);
INSERT INTO public.planet VALUES (13, 'Uranus', 0.0507000000000000, 29, 'Ice Giant', 1, false);
INSERT INTO public.planet VALUES (14, 'Neptune', 0.0492000000000000, 16, 'Ice Giant', 1, false);
INSERT INTO public.planet VALUES (15, 'Pluto', 0.0024000000000000, 5, 'Dwarf Planet', 1, false);
INSERT INTO public.planet VALUES (16, 'Sirius Ab', 0.1400000000000000, 0, 'Candidate: A theorized planet searched for by the Hubble Telescope', 2, true);
INSERT INTO public.planet VALUES (17, 'PA-99-N2 b', 0.1600000000000000, 0, 'Extragalactic Candidate: The first suspected planet found in Andromeda', 4, false);
INSERT INTO public.planet VALUES (18, 'GR 290-b', 0.1750000000000000, 0, 'Ultra-Hot Super-Jupiter', 7, false);


--
-- Data for Name: planet_star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_star VALUES (3, 1, 1, 'Livable composite among Milky Way');
INSERT INTO public.planet_star VALUES (11, 1, 2, 'These two protect Earth from comets');
INSERT INTO public.planet_star VALUES (15, 1, 3, 'Humans cannot see this');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 0.0014000000000000, 'Our star, what we see every day!', 1);
INSERT INTO public.star VALUES (2, 'Sirius', 0.0024000000000000, 'The brightest star in our night sky, located 8.6 light-years away', 1);
INSERT INTO public.star VALUES (3, 'Hubble V1', 0.1500000000000000, 'The Cepheid variable star used by Edwin Hubble to prove Andromeda was a separate galaxy', 2);
INSERT INTO public.star VALUES (4, 'AF Andromedae', 0.7000000000000000, 'One of the most luminous Blue Variable stars known in Andromeda', 2);
INSERT INTO public.star VALUES (5, 'SN 1960H', 20.0000000000000000, 'A famous Type Ia Supernova recorded in this galaxy in 1960', 3);
INSERT INTO public.star VALUES (6, 'SN 1964L', 20.0000000000000000, 'Another massive supernova explosion detected within the galaxy''s disks', 3);
INSERT INTO public.star VALUES (7, 'Romano''s Star', 0.8000000000000000, 'A "Luminous Blue Variable" star, one of the most massive and bright stars in the Local Group', 4);
INSERT INTO public.star VALUES (8, 'B-324', 0.8900000000000000, 'An extremely hot and luminous hypergiant star', 4);
INSERT INTO public.star VALUES (9, 'SN 1986G', 20.0000000000000000, 'A supernova that helped astronomers study the dust lanes of this galaxy', 5);
INSERT INTO public.star VALUES (10, 'V1 (Cepheid)', 0.1500000000000000, 'One of the rare individual variable stars used to calculate the distance to this galaxy', 5);
INSERT INTO public.star VALUES (11, 'SN 2014J', 20.0000000000000000, 'The closest Type Ia supernova discovered in decades, appearing in 2014', 6);
INSERT INTO public.star VALUES (12, 'M82-V1', 0.1500000000000000, 'A very bright Cepheid variable star located in the starburst region', 6);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 18, true);


--
-- Name: planet_star_planet_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_star_planet_star_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 12, true);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet_star planet_star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_star
    ADD CONSTRAINT planet_star_name_key UNIQUE (name);


--
-- Name: planet_star planet_star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_star
    ADD CONSTRAINT planet_star_pkey PRIMARY KEY (planet_star_id);


--
-- Name: planet planet_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_unique UNIQUE (name);


--
-- Name: planet_star relation_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_star
    ADD CONSTRAINT relation_unique UNIQUE (planet_id, star_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_unique UNIQUE (name);


--
-- Name: galaxy unique_galaxy; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy UNIQUE (name);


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
-- Name: planet_star planet_star_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_star
    ADD CONSTRAINT planet_star_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet_star planet_star_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_star
    ADD CONSTRAINT planet_star_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

