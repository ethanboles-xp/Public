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
-- Name: black_holes; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_holes (
    black_holes_id integer NOT NULL,
    name character varying(30),
    ly_from_sun integer NOT NULL
);


ALTER TABLE public.black_holes OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    has_green boolean,
    has_purple boolean,
    type character varying(30)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    color text,
    is_spherical boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    miles_in_millions_from_sun integer,
    is_spherical boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    lightyears_away numeric(10,2),
    percent_of_mass_of_sun integer,
    type text
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: black_holes; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_holes VALUES (1, 'Gaia BH1', 1561);
INSERT INTO public.black_holes VALUES (2, 'Gaia BH3', 1983);
INSERT INTO public.black_holes VALUES (3, 'Gaia BH2', 4853);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda Galaxy', true, false, NULL);
INSERT INTO public.galaxy VALUES (2, 'Antennae Galaxies', true, false, 'Galaxy Pair');
INSERT INTO public.galaxy VALUES (3, 'Aquarius Dwarf', true, true, 'Irregular Dwarf');
INSERT INTO public.galaxy VALUES (4, 'Atoms-for-Peace', false, false, 'Peculiar');
INSERT INTO public.galaxy VALUES (5, 'Backward Galaxy', false, true, 'Unbarred Spiral');
INSERT INTO public.galaxy VALUES (6, 'Barnards Galaxy', true, true, 'Barred Irregular');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'White', true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Orange', false, 4);
INSERT INTO public.moon VALUES (3, 'Diemos', 'White', false, 4);
INSERT INTO public.moon VALUES (4, 'Ganymede', 'White', true, 6);
INSERT INTO public.moon VALUES (5, 'Callisto', 'Yellow & Blue', true, 6);
INSERT INTO public.moon VALUES (6, 'Europa', 'Yellow & Red', true, 6);
INSERT INTO public.moon VALUES (7, 'Elara', 'White', false, 6);
INSERT INTO public.moon VALUES (8, 'Titan', 'Yellow', true, 7);
INSERT INTO public.moon VALUES (9, 'Rhea', 'White', true, 7);
INSERT INTO public.moon VALUES (10, 'Dione', 'White', true, 7);
INSERT INTO public.moon VALUES (11, 'Mimas', 'White', true, 7);
INSERT INTO public.moon VALUES (12, 'Hyperion', 'Yellow', false, 7);
INSERT INTO public.moon VALUES (13, 'Titania', 'Brown', true, 8);
INSERT INTO public.moon VALUES (14, 'Oberon', 'White & Red', true, 8);
INSERT INTO public.moon VALUES (15, 'Ariel', 'Yellow', true, 8);
INSERT INTO public.moon VALUES (16, 'Puck', 'White', false, 8);
INSERT INTO public.moon VALUES (17, 'Triton', 'White & Blue', true, 9);
INSERT INTO public.moon VALUES (18, 'Proteus', 'White', false, 9);
INSERT INTO public.moon VALUES (19, 'Charon', 'White', true, 10);
INSERT INTO public.moon VALUES (20, 'Nix', 'White & Orange', false, 10);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 36, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 67, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 92, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 142, true, 1);
INSERT INTO public.planet VALUES (5, 'Ceres', 257, true, 1);
INSERT INTO public.planet VALUES (6, 'Jupiter', 484, true, 1);
INSERT INTO public.planet VALUES (7, 'Saturn', 891, true, 1);
INSERT INTO public.planet VALUES (8, 'Uranus', 1800, true, 1);
INSERT INTO public.planet VALUES (9, 'Neptune', 2777, true, 1);
INSERT INTO public.planet VALUES (10, 'Pluto', 3700, true, 1);
INSERT INTO public.planet VALUES (11, 'Charon', 3700, true, 1);
INSERT INTO public.planet VALUES (12, 'Eris', 6300, true, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (2, 'Alpha Centauri', 4.40, 110, 'Galaxy Pair');
INSERT INTO public.star VALUES (1, 'Sol', 4.40, 100, 'Galaxy Pair');
INSERT INTO public.star VALUES (3, 'Barnard Star', 6.00, 14, 'Barred Irregular');
INSERT INTO public.star VALUES (4, 'Luhman 16', 6.50, 3, 'Peculiar');
INSERT INTO public.star VALUES (5, 'Wolf 359', 7.90, 11, 'Peculiar');
INSERT INTO public.star VALUES (6, 'Lalande 21185', 8.30, 46, 'Irregular Dwarf');


--
-- Name: black_holes black_holes_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_pkey PRIMARY KEY (black_holes_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy galaxy_type_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_type_key UNIQUE (type);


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
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: black_holes unique_blackhole_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT unique_blackhole_name UNIQUE (name);


--
-- Name: galaxy unique_galaxy_names; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_names UNIQUE (name);


--
-- Name: planet unique_planet_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_id UNIQUE (planet_id);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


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
-- Name: star star_type_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_type_fkey FOREIGN KEY (type) REFERENCES public.galaxy(type);


--
-- PostgreSQL database dump complete
--

