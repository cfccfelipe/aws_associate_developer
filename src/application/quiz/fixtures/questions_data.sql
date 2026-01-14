--
-- PostgreSQL database dump
--

\restrict 8cJNOvCY5tWP2d3lRKBKVdZrYEZ608Y3HV7M71Nf1mgHved53wv4QwEb4syze6s

-- Dumped from database version 16.11
-- Dumped by pg_dump version 16.11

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

--
-- Data for Name: questions; Type: TABLE DATA; Schema: public; Owner: aws_exam_user
--

COPY public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) FROM stdin;
\.


--
-- PostgreSQL database dump complete
--

\unrestrict 8cJNOvCY5tWP2d3lRKBKVdZrYEZ608Y3HV7M71Nf1mgHved53wv4QwEb4syze6s

