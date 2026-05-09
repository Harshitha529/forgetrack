-- Schema for ForgeTrack

-- 1. Tables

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

CREATE TABLE import_log (
  id SERIAL PRIMARY KEY,
  filename TEXT NOT NULL,
  uploaded_by TEXT NOT NULL,
  uploaded_at TIMESTAMP DEFAULT NOW(),
  total_rows INTEGER NOT NULL,
  imported_rows INTEGER NOT NULL,
  skipped_rows INTEGER NOT NULL,
  warnings TEXT,
  column_mapping TEXT,
  status TEXT NOT NULL
);

CREATE TABLE attendance (
  id SERIAL PRIMARY KEY,
  student_id INTEGER REFERENCES students(id) NOT NULL,
  session_id INTEGER REFERENCES sessions(id) NOT NULL,
  present BOOLEAN NOT NULL,
  marked_at TIMESTAMP DEFAULT NOW(),
  marked_by TEXT DEFAULT 'system',
  import_id INTEGER REFERENCES import_log(id),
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

CREATE TABLE public.users (
  id UUID PRIMARY KEY REFERENCES auth.users(id),
  email TEXT UNIQUE NOT NULL,
  role TEXT NOT NULL CHECK (role IN ('mentor', 'student')),
  student_id INTEGER REFERENCES students(id),
  display_name TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);


-- 2. RLS Setup

ALTER TABLE students ENABLE ROW LEVEL SECURITY;
ALTER TABLE sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE attendance ENABLE ROW LEVEL SECURITY;
ALTER TABLE materials ENABLE ROW LEVEL SECURITY;
ALTER TABLE import_log ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

-- Helper function to check mentor role
CREATE OR REPLACE FUNCTION is_mentor() RETURNS BOOLEAN AS $$
  SELECT role = 'mentor' FROM public.users WHERE id = auth.uid();
$$ LANGUAGE sql SECURITY DEFINER;

-- Students
CREATE POLICY "Mentors can manage students" ON students FOR ALL USING (is_mentor());
CREATE POLICY "Students can read own profile" ON students FOR SELECT USING (id = (SELECT student_id FROM public.users WHERE id = auth.uid()));

-- Sessions
CREATE POLICY "Mentors can manage sessions" ON sessions FOR ALL USING (is_mentor());
CREATE POLICY "Students can read sessions" ON sessions FOR SELECT USING (TRUE);

-- Attendance
CREATE POLICY "Mentors can manage attendance" ON attendance FOR ALL USING (is_mentor());
CREATE POLICY "Students can read own attendance" ON attendance FOR SELECT USING (student_id = (SELECT student_id FROM public.users WHERE id = auth.uid()));

-- Materials
CREATE POLICY "Mentors can manage materials" ON materials FOR ALL USING (is_mentor());
CREATE POLICY "Students can read materials" ON materials FOR SELECT USING (TRUE);

-- ImportLog
CREATE POLICY "Mentors can manage import logs" ON import_log FOR ALL USING (is_mentor());

-- Users
CREATE POLICY "Mentors can read all users" ON public.users FOR SELECT USING (is_mentor());
CREATE POLICY "Users can read own record" ON public.users FOR SELECT USING (id = auth.uid());


-- 3. Triggers & Functions

-- Prevent future dates
CREATE OR REPLACE FUNCTION check_attendance_date() RETURNS trigger AS $$
DECLARE
  session_date DATE;
BEGIN
  SELECT date INTO session_date FROM sessions WHERE id = NEW.session_id;
  IF session_date > CURRENT_DATE THEN
    RAISE EXCEPTION 'Cannot mark attendance for future dates';
  END IF;
  IF session_date < '2025-08-04' THEN
    RAISE EXCEPTION 'Cannot mark attendance for dates before program start';
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER check_attendance_date_trigger
BEFORE INSERT OR UPDATE ON attendance
FOR EACH ROW EXECUTE FUNCTION check_attendance_date();


-- Create auth user on student insert
CREATE OR REPLACE FUNCTION handle_new_student() RETURNS trigger AS $$
DECLARE
  generated_user_id UUID;
  student_email TEXT;
  default_password TEXT;
BEGIN
  -- Email format required by spec: usn@forge.local
  student_email := LOWER(NEW.usn) || '@forge.local';
  default_password := NEW.usn;

  -- Create user in auth.users
  INSERT INTO auth.users (
    instance_id,
    id,
    aud,
    role,
    email,
    encrypted_password,
    email_confirmed_at,
    raw_user_meta_data,
    created_at,
    updated_at
  ) VALUES (
    '00000000-0000-0000-0000-000000000000',
    gen_random_uuid(),
    'authenticated',
    'authenticated',
    student_email,
    crypt(default_password, gen_salt('bf')),
    NOW(),
    jsonb_build_object('role', 'student', 'student_id', NEW.id),
    NOW(),
    NOW()
  ) RETURNING id INTO generated_user_id;

  -- Create user in public.users
  INSERT INTO public.users (id, email, role, student_id, display_name)
  VALUES (generated_user_id, student_email, 'student', NEW.id, NEW.name);

  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_student_created
AFTER INSERT ON students
FOR EACH ROW EXECUTE FUNCTION handle_new_student();
