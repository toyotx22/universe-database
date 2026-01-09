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
    name character varying(20),
    distance_year_light numeric(20,10),
    age integer,
    size integer NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20),
    planet_id integer,
    age integer,
    size integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20),
    caracteristics text,
    terrestrial_planet boolean,
    inner_planet boolean,
    star_id integer,
    age integer,
    size integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20),
    galaxy_id integer,
    age integer,
    size integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: universe; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.universe (
    universe_id integer NOT NULL,
    name character varying(20),
    age integer,
    size integer NOT NULL
);


ALTER TABLE public.universe OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Lactea', 100.0000000000, 500, 10);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 400.0000000000, 300, 20);
INSERT INTO public.galaxy VALUES (3, 'Ye', 500.0000000000, 600, 30);
INSERT INTO public.galaxy VALUES (4, 'Ze', 600.0000000000, 800, 90);
INSERT INTO public.galaxy VALUES (5, 'Ue', 900.0000000000, 1100, 910);
INSERT INTO public.galaxy VALUES (6, 'Oe', 1030.0000000000, 11050, 9610);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'luna1', 1, 1, 2);
INSERT INTO public.moon VALUES (2, 'luna1', 1, 2, 3);
INSERT INTO public.moon VALUES (3, 'luna1', 1, 24, 34);
INSERT INTO public.moon VALUES (4, 'luna1', 1, 244, 344);
INSERT INTO public.moon VALUES (5, 'luna1', 1, 2544, 3544);
INSERT INTO public.moon VALUES (55, 'luna1', 1, 25445, 35544);
INSERT INTO public.moon VALUES (555, 'luna1', 1, 254455, 355544);
INSERT INTO public.moon VALUES (5555, 'luna1', 1, 2544555, 3555544);
INSERT INTO public.moon VALUES (8, 'luna1', 1, 25445545, 34555544);
INSERT INTO public.moon VALUES (9, 'luna1', 1, 254455445, 345545544);
INSERT INTO public.moon VALUES (10, 'luna1', 1, 254465, 345544);
INSERT INTO public.moon VALUES (11, 'luna1', 1, 5, 4);
INSERT INTO public.moon VALUES (12, 'luna1', 1, 54, 44);
INSERT INTO public.moon VALUES (13, 'luna1', 1, 543, 443);
INSERT INTO public.moon VALUES (14, 'luna1', 1, 5453, 4453);
INSERT INTO public.moon VALUES (15, 'luna1', 1, 54553, 44553);
INSERT INTO public.moon VALUES (16, 'luna1', 1, 545553, 445553);
INSERT INTO public.moon VALUES (17, 'luna1', 1, 5455553, 4455553);
INSERT INTO public.moon VALUES (18, 'luna1', 1, 54455553, 44455553);
INSERT INTO public.moon VALUES (19, 'luna1', 1, 544554553, 444545553);
INSERT INTO public.moon VALUES (20, 'luna1', 1, 5445453, 44445453);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'TIERRA', 'Hay vida', true, true, 1, 100, 200);
INSERT INTO public.planet VALUES (2, 'T4IERRA', 'Hay vida', true, true, 1, 1200, 2200);
INSERT INTO public.planet VALUES (3, 'T44IERRA', 'Hay vida', true, true, 1, 12400, 24200);
INSERT INTO public.planet VALUES (4, 'T44I4ERRA', 'Hay vida', true, true, 1, 124040, 244200);
INSERT INTO public.planet VALUES (5, 'T44I4ERRA', 'Hay vida', true, true, 1, 1240440, 2444200);
INSERT INTO public.planet VALUES (6, 'T444I4ERRA', 'Hay vida', true, true, 1, 12404440, 24444200);
INSERT INTO public.planet VALUES (7, 'T4444I4ERRA', 'Hay vida', true, true, 1, 124044440, 244444200);
INSERT INTO public.planet VALUES (8, 'T4444I44ERRA', 'Hay vida', true, true, 1, 4040, 400);
INSERT INTO public.planet VALUES (9, 'T4444I44ERRA', 'Hay vida', true, true, 1, 40640, 4600);
INSERT INTO public.planet VALUES (10, 'T4444I44ERRA', 'Hay vida', true, true, 1, 406460, 46600);
INSERT INTO public.planet VALUES (11, 'T4444I44ERRA', 'Hay vida', true, true, 1, 4064650, 465600);
INSERT INTO public.planet VALUES (12, 'T4444I44ERRA', 'Hay vida', true, true, 1, 40646550, 4655600);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 1, 100, 100);
INSERT INTO public.star VALUES (2, 'Sole', 2, 200, 200);
INSERT INTO public.star VALUES (3, 'Sofle', 3, 400, 500);
INSERT INTO public.star VALUES (4, 'Soflet', 4, 5050, 6500);
INSERT INTO public.star VALUES (5, 'So4flet', 4, 50550, 65500);
INSERT INTO public.star VALUES (6, 'S4o4flet', 4, 504550, 654500);


--
-- Data for Name: universe; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.universe VALUES (1, 'universo1', 1, 2);
INSERT INTO public.universe VALUES (2, 'universo1', 3, 4);
INSERT INTO public.universe VALUES (5, 'universo1', 4, 5);


--
-- Name: galaxy galaxy_age_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_age_key UNIQUE (age);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy galaxy_size_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_size_key UNIQUE (size);


--
-- Name: moon moon_age_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_age_key UNIQUE (age);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_size_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_size_key UNIQUE (size);


--
-- Name: planet planet_age_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_age_key UNIQUE (age);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_size_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_size_key UNIQUE (size);


--
-- Name: star star_age_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_age_key UNIQUE (age);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_size_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_size_key UNIQUE (size);


--
-- Name: universe universe_age_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe
    ADD CONSTRAINT universe_age_key UNIQUE (age);


--
-- Name: universe universe_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe
    ADD CONSTRAINT universe_pkey PRIMARY KEY (universe_id);


--
-- Name: universe universe_size_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe
    ADD CONSTRAINT universe_size_key UNIQUE (size);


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

