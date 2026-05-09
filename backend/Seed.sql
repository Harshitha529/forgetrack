-- Master Seed Script for ForgeTrack (Clean Version)
-- This script resets the database and creates Mentor accounts only.
-- Use the "Upload CSV" feature in the app to add your students!

-- 1. CLEANUP (Nuclear Reset)
DROP TABLE IF EXISTS attendance CASCADE;
DROP TABLE IF EXISTS materials CASCADE;
DROP TABLE IF EXISTS sessions CASCADE;
DROP TABLE IF EXISTS import_log CASCADE;
DROP TABLE IF EXISTS user_profiles CASCADE;
DROP TABLE IF EXISTS public.users CASCADE;
DROP TABLE IF EXISTS profiles CASCADE;
DROP TABLE IF EXISTS students CASCADE;

-- 2. CORE TABLES
CREATE TABLE students (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  usn TEXT UNIQUE NOT NULL,
  admission_number TEXT,
  email TEXT,
  branch_code TEXT NOT NULL,
  batch TEXT DEFAULT '2024-2028',
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE sessions (
  id SERIAL PRIMARY KEY,
  date DATE NOT NULL UNIQUE,
  topic TEXT NOT NULL,
  month_number INTEGER NOT NULL,
  duration_hours DECIMAL(3,1) DEFAULT 2.0,
  session_type TEXT DEFAULT 'offline',
  notes TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE user_profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id),
  email TEXT UNIQUE NOT NULL,
  role TEXT NOT NULL CHECK (role IN ('mentor', 'student')),
  student_id INTEGER REFERENCES students(id),
  display_name TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE attendance (
  id SERIAL PRIMARY KEY,
  student_id INTEGER REFERENCES students(id) NOT NULL,
  session_id INTEGER REFERENCES sessions(id) NOT NULL,
  present BOOLEAN NOT NULL,
  marked_at TIMESTAMP DEFAULT NOW(),
  marked_by TEXT DEFAULT 'system',
  UNIQUE (student_id, session_id)
);

CREATE TABLE materials (
  id SERIAL PRIMARY KEY,
  session_id INTEGER REFERENCES sessions(id) NOT NULL,
  title TEXT NOT NULL,
  type TEXT NOT NULL,
  url TEXT NOT NULL,
  description TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- 3. DATA INSERTION (Sessions Only)
INSERT INTO sessions (date, topic, month_number, duration_hours) VALUES
('2025-08-04', 'Orientation & Web Basics', 1, 3.0);

-- 4. SYNC MENTOR PROFILES
-- We assume these mentors already exist in auth.users (Created via Dashboard)
INSERT INTO user_profiles (id, email, role, display_name)
SELECT id, email, 'mentor', 'Nischay B K' FROM auth.users WHERE email = 'nischay@theboringpeople.in'
ON CONFLICT (email) DO UPDATE SET id = EXCLUDED.id;

INSERT INTO user_profiles (id, email, role, display_name)
SELECT id, email, 'mentor', 'Varun' FROM auth.users WHERE email = 'varun@theboringpeople.in'
ON CONFLICT (email) DO UPDATE SET id = EXCLUDED.id;

-- 5. PERMISSIONS
ALTER TABLE user_profiles DISABLE ROW LEVEL SECURITY;
ALTER TABLE students ENABLE ROW LEVEL SECURITY;
ALTER TABLE sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE attendance ENABLE ROW LEVEL SECURITY;

-- Helper function for Mentor access
CREATE OR REPLACE FUNCTION is_mentor() RETURNS BOOLEAN AS $$
  SELECT role = 'mentor' FROM user_profiles WHERE id = auth.uid();
$$ LANGUAGE sql SECURITY DEFINER;

-- Simple Mentor Policies
CREATE POLICY "Mentors can manage students" ON students FOR ALL USING (is_mentor());
CREATE POLICY "Mentors can manage sessions" ON sessions FOR ALL USING (is_mentor());
CREATE POLICY "Mentors can manage attendance" ON attendance FOR ALL USING (is_mentor());

NOTIFY pgrst, 'reload schema';