-- Import Students from Actual Program (Final Fix for INT IDs)

-- Adding name
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('name', 'usn', 'admission_number', 'email', 'branch_code')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('usn') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('usn') || '@forge.local', crypt('usn', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('usn') || '@forge.local', 'student', v_student_id, 'name')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding PAVAN
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('PAVAN', '4SF24CI115', '0707/CI/2024-25', 'kulalpavan338@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI115') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI115') || '@forge.local', crypt('4SF24CI115', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI115') || '@forge.local', 'student', v_student_id, 'PAVAN')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding ALFAN YASEEN SHAIKH
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('ALFAN YASEEN SHAIKH', '4SF24CI018', '0845/CI/2024-25', 'alfanshaikh902@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI018') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI018') || '@forge.local', crypt('4SF24CI018', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI018') || '@forge.local', 'student', v_student_id, 'ALFAN YASEEN SHAIKH')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding VAISHAL N V
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('VAISHAL N V', '4SF24CI180', '0385/CI/2024-25', 'vaishalnv819@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI180') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI180') || '@forge.local', crypt('4SF24CI180', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI180') || '@forge.local', 'student', v_student_id, 'VAISHAL N V')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding Adhithi Gatty
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('Adhithi Gatty', '4SF24CI007', '0380/CI/2024-25', 'adhithigatty0@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI007') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI007') || '@forge.local', crypt('4SF24CI007', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI007') || '@forge.local', 'student', v_student_id, 'Adhithi Gatty')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding PUNITH KUMAR
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('PUNITH KUMAR', '4SF24CI130', '0454/CI/2024-25', 'srinivass64350@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI130') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI130') || '@forge.local', crypt('4SF24CI130', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI130') || '@forge.local', 'student', v_student_id, 'PUNITH KUMAR')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding PRANAV K  K
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('PRANAV K  K', '4SF24CI123', '0165/CI/2024-25', 'pranavk10506@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI123') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI123') || '@forge.local', crypt('4SF24CI123', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI123') || '@forge.local', 'student', v_student_id, 'PRANAV K  K')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding DHANUSH P SHETTY
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('DHANUSH P SHETTY', '4SF24CI052', '0372/CI/2024-25', 'dhanushpshetty40@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI052') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI052') || '@forge.local', crypt('4SF24CI052', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI052') || '@forge.local', 'student', v_student_id, 'DHANUSH P SHETTY')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding B SNEHA SHENOY
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('B SNEHA SHENOY', '4SF24CI036', '0669/CI/2024-25', 'bsnehashenoy@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI036') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI036') || '@forge.local', crypt('4SF24CI036', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI036') || '@forge.local', 'student', v_student_id, 'B SNEHA SHENOY')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SAMEEKSHA SANTOSH NAIK
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SAMEEKSHA SANTOSH NAIK', '4SF24CI139', '0765/CI/2024-25', 'naiksameeksha1919@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI139') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI139') || '@forge.local', crypt('4SF24CI139', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI139') || '@forge.local', 'student', v_student_id, 'SAMEEKSHA SANTOSH NAIK')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding VIKAS THARANATH SHETTIGAR THARANATH SHETTIGAR
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('VIKAS THARANATH SHETTIGAR THARANATH SHETTIGAR', '4SF24CI185', '0473/CI/2024-25', 'vikasshettigar11@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI185') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI185') || '@forge.local', crypt('4SF24CI185', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI185') || '@forge.local', 'student', v_student_id, 'VIKAS THARANATH SHETTIGAR THARANATH SHETTIGAR')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding Mitra
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('Mitra', '4SF24CI085', '0408/CI/2024-25', 'kulalmitra@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI085') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI085') || '@forge.local', crypt('4SF24CI085', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI085') || '@forge.local', 'student', v_student_id, 'Mitra')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding AKANKSHA VINOD VARDHAMANE
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('AKANKSHA VINOD VARDHAMANE', '4SF24CI013', '0660/CI/2024-25', 'akankshavardhamane@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI013') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI013') || '@forge.local', crypt('4SF24CI013', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI013') || '@forge.local', 'student', v_student_id, 'AKANKSHA VINOD VARDHAMANE')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding Chaitrika
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('Chaitrika', '4SF24CI042', '0376/CI/2024-25', 'chaitrikat.2020@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI042') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI042') || '@forge.local', crypt('4SF24CI042', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI042') || '@forge.local', 'student', v_student_id, 'Chaitrika')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SHREYAS J NAYAK
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SHREYAS J NAYAK', '4SF24CI166', '0492/CI/2024-25', 'shreyasjnayak@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI166') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI166') || '@forge.local', crypt('4SF24CI166', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI166') || '@forge.local', 'student', v_student_id, 'SHREYAS J NAYAK')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding RAKSHITA K
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('RAKSHITA K', '4SF24CI131', '0718/CI/2024-25', 'rakshita13092006@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI131') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI131') || '@forge.local', crypt('4SF24CI131', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI131') || '@forge.local', 'student', v_student_id, 'RAKSHITA K')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding CHINTHAN
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('CHINTHAN', '4SF24CI046', '0460/CI/2024-25', 'chinthanrganiga@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI046') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI046') || '@forge.local', crypt('4SF24CI046', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI046') || '@forge.local', 'student', v_student_id, 'CHINTHAN')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SHIVANI RAMAKRISHNA NAIK
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SHIVANI RAMAKRISHNA NAIK', '4SF24CI159', '0489/CI/2024-25', 'naikshivani34@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI159') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI159') || '@forge.local', crypt('4SF24CI159', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI159') || '@forge.local', 'student', v_student_id, 'SHIVANI RAMAKRISHNA NAIK')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SAMARTH BHAT
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SAMARTH BHAT', '4SF24CI138', '0120/CI/2024-25', 'bhatsamarth98450@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI138') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI138') || '@forge.local', crypt('4SF24CI138', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI138') || '@forge.local', 'student', v_student_id, 'SAMARTH BHAT')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SHREELAKSHMI
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SHREELAKSHMI', '4SF24CI163', '0398/CI/2024-25', 'shrilaxmishettyshrilaxmi@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI163') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI163') || '@forge.local', crypt('4SF24CI163', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI163') || '@forge.local', 'student', v_student_id, 'SHREELAKSHMI')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding MOHAMMED ZISHAAN
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('MOHAMMED ZISHAAN', '4SF24CI095', '0092/CI/2024-25', 'mohammedzishaan386@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI095') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI095') || '@forge.local', crypt('4SF24CI095', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI095') || '@forge.local', 'student', v_student_id, 'MOHAMMED ZISHAAN')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding V NAVAKRUTHIKA
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('V NAVAKRUTHIKA', '4SF24CI179', '0085/CI/2024-25', 'navakruthikavajravel@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI179') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI179') || '@forge.local', crypt('4SF24CI179', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI179') || '@forge.local', 'student', v_student_id, 'V NAVAKRUTHIKA')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding C VIKAS RAJU
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('C VIKAS RAJU', '4SF24CI041', '0810/CI/2024-25', 'vikasrajuc15@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI041') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI041') || '@forge.local', crypt('4SF24CI041', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI041') || '@forge.local', 'student', v_student_id, 'C VIKAS RAJU')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding BOOMIKA SRIRAJ
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('BOOMIKA SRIRAJ', '4SF24CI040', '0569/CI/2024-25', 'boomikaganiga@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI040') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI040') || '@forge.local', crypt('4SF24CI040', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI040') || '@forge.local', 'student', v_student_id, 'BOOMIKA SRIRAJ')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding Mohammed Ihaab Ibrahim
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('Mohammed Ihaab Ibrahim', '4SF24CI092', '0557/CI/2024-25', 'ihaab998@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI092') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI092') || '@forge.local', crypt('4SF24CI092', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI092') || '@forge.local', 'student', v_student_id, 'Mohammed Ihaab Ibrahim')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding CHAMAN CHANDRAGIRI HOUSE
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('CHAMAN CHANDRAGIRI HOUSE', '4SF24CI043', '0132/CI/2024-25', 'chamanch2006@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI043') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI043') || '@forge.local', crypt('4SF24CI043', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI043') || '@forge.local', 'student', v_student_id, 'CHAMAN CHANDRAGIRI HOUSE')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding YASHVIN
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('YASHVIN', '4SF24CI186', '0309/CI/2024-25', 'yashvin9911@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI186') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI186') || '@forge.local', crypt('4SF24CI186', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI186') || '@forge.local', 'student', v_student_id, 'YASHVIN')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding NISHCHAL BHANDARI
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('NISHCHAL BHANDARI', '4SF24CI107', '0697/CI/2024-25', 'nishchalbhandari18@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI107') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI107') || '@forge.local', crypt('4SF24CI107', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI107') || '@forge.local', 'student', v_student_id, 'NISHCHAL BHANDARI')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding DEEKSHA G R
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('DEEKSHA G R', '4SF24CI049', '0358/CI/2024-25', 'ravitdr585@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI049') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI049') || '@forge.local', crypt('4SF24CI049', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI049') || '@forge.local', 'student', v_student_id, 'DEEKSHA G R')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding H N APOORVA
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('H N APOORVA', '4SF24CI056', '0658/CI/2024-25', 'hnapoorva22@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI056') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI056') || '@forge.local', crypt('4SF24CI056', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI056') || '@forge.local', 'student', v_student_id, 'H N APOORVA')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding Charishma R Rai
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('Charishma R Rai', '4SF24CI044', '0512/CI/2024-25', 'charishmarrrai@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI044') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI044') || '@forge.local', crypt('4SF24CI044', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI044') || '@forge.local', 'student', v_student_id, 'Charishma R Rai')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding FATHIMA
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('FATHIMA', '4SF24CI053', '0746/CI/2024-25', 'fathimahabeeb7890@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI053') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI053') || '@forge.local', crypt('4SF24CI053', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI053') || '@forge.local', 'student', v_student_id, 'FATHIMA')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding KAVYA S N
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('KAVYA S N', '4SF24CI069', '0471/CI/2024-25', 'kavyasn707@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI069') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI069') || '@forge.local', crypt('4SF24CI069', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI069') || '@forge.local', 'student', v_student_id, 'KAVYA S N')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding MEDHA KODIALBAIL
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('MEDHA KODIALBAIL', '4SF24CI082', '0392/CI/2024-25', 'medha24kodialbail@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI082') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI082') || '@forge.local', crypt('4SF24CI082', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI082') || '@forge.local', 'student', v_student_id, 'MEDHA KODIALBAIL')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding CHASHMITHA D C
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('CHASHMITHA D C', '4SF24CI045', '0671/CI/2024-25', 'chashdc02@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI045') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI045') || '@forge.local', crypt('4SF24CI045', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI045') || '@forge.local', 'student', v_student_id, 'CHASHMITHA D C')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SAMRUDHI
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SAMRUDHI', '4SF24CI140', '0721/CI/2024-25', 'samruddhishetty54@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI140') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI140') || '@forge.local', crypt('4SF24CI140', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI140') || '@forge.local', 'student', v_student_id, 'SAMRUDHI')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding MONISHA VENKATESH NAIK
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('MONISHA VENKATESH NAIK', '4SF24CI097', '0853/CI/2024-25', 'monishanaik73385@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI097') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI097') || '@forge.local', crypt('4SF24CI097', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI097') || '@forge.local', 'student', v_student_id, 'MONISHA VENKATESH NAIK')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding RIHAA FATHIMA
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('RIHAA FATHIMA', '4SF24CI133', '0542/CI/2024-25', 'rihaafathima69@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI133') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI133') || '@forge.local', crypt('4SF24CI133', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI133') || '@forge.local', 'student', v_student_id, 'RIHAA FATHIMA')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding TANUSHREE SHETTY
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('TANUSHREE SHETTY', '4SF24CI175', '0866/CI/2024-25', 'tanushreemshetty@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI175') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI175') || '@forge.local', crypt('4SF24CI175', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI175') || '@forge.local', 'student', v_student_id, 'TANUSHREE SHETTY')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SHREYA N SHETTY
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SHREYA N SHETTY', '4SF24CI164', '0500/CI/2024-25', 'shreyanshetty74@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI164') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI164') || '@forge.local', crypt('4SF24CI164', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI164') || '@forge.local', 'student', v_student_id, 'SHREYA N SHETTY')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding AHANI SHETTY
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('AHANI SHETTY', '4SF24CI012', '0816/CI/2024-25', 'ahanishetty3@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI012') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI012') || '@forge.local', crypt('4SF24CI012', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI012') || '@forge.local', 'student', v_student_id, 'AHANI SHETTY')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding V KEERTHANA
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('V KEERTHANA', '4SF24CI178', '0784/CI/2024-25', 'keerthanavalkamdinni@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI178') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI178') || '@forge.local', crypt('4SF24CI178', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI178') || '@forge.local', 'student', v_student_id, 'V KEERTHANA')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding JANITH BOPANNA A M
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('JANITH BOPANNA A M', '4SF24CI063', '0411/CI/2024-25', 'janithbopanna@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI063') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI063') || '@forge.local', crypt('4SF24CI063', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI063') || '@forge.local', 'student', v_student_id, 'JANITH BOPANNA A M')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SHRUTHI K K
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SHRUTHI K K', '4SF24CI168', '0541/CI/2024-25', 'shruthikk58@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI168') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI168') || '@forge.local', crypt('4SF24CI168', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI168') || '@forge.local', 'student', v_student_id, 'SHRUTHI K K')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding NUHA MARIAM
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('NUHA MARIAM', '4SF24CI109', '0158/CI/2024-25', 'nuha2837@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI109') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI109') || '@forge.local', crypt('4SF24CI109', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI109') || '@forge.local', 'student', v_student_id, 'NUHA MARIAM')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding REHAN PATEL
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('REHAN PATEL', '4SF24CI132', '0450/CI/2024-25', 'rehanpatel2194@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI132') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI132') || '@forge.local', crypt('4SF24CI132', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI132') || '@forge.local', 'student', v_student_id, 'REHAN PATEL')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding BASAVA REDDY
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('BASAVA REDDY', '4SF24CI037', '0740/CI/2024-25', 'basavareddy57641@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI037') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI037') || '@forge.local', crypt('4SF24CI037', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI037') || '@forge.local', 'student', v_student_id, 'BASAVA REDDY')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding THRUSHA Y K
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('THRUSHA Y K', '4SF24CI177', '0572/CI/2024-25', 'ykthrusha@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI177') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI177') || '@forge.local', crypt('4SF24CI177', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI177') || '@forge.local', 'student', v_student_id, 'THRUSHA Y K')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding AMARNATH SINGH
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('AMARNATH SINGH', '4SF24CI020', '0755/CI/2024-25', 'amarnathsingh10122006@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI020') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI020') || '@forge.local', crypt('4SF24CI020', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI020') || '@forge.local', 'student', v_student_id, 'AMARNATH SINGH')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding AMRUTHA SOMASHEKAR SHETTY
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('AMRUTHA SOMASHEKAR SHETTY', '4SF24CI021', '0706/CI/2024-25', 'amruthasomashekarshetty@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI021') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI021') || '@forge.local', crypt('4SF24CI021', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI021') || '@forge.local', 'student', v_student_id, 'AMRUTHA SOMASHEKAR SHETTY')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding MOIDIN FAARISH AHMED
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('MOIDIN FAARISH AHMED', '4SF24CI096', '0346/CI/2024-25', 'farishahmed266@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI096') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI096') || '@forge.local', crypt('4SF24CI096', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI096') || '@forge.local', 'student', v_student_id, 'MOIDIN FAARISH AHMED')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding PAVAN RAI K
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('PAVAN RAI K', '4SF24CI119', '0410/CI/2024-25', 'kusumaraikb8@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI119') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI119') || '@forge.local', crypt('4SF24CI119', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI119') || '@forge.local', 'student', v_student_id, 'PAVAN RAI K')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding AKHILESH
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('AKHILESH', '4SF24CI017', '0465/CI/2024-25', 'akhileshkulal135@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI017') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI017') || '@forge.local', crypt('4SF24CI017', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI017') || '@forge.local', 'student', v_student_id, 'AKHILESH')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding ABHISHEK
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('ABHISHEK', '4SF24CI005', '0743/CI/2024-25', 'abhihosamani1967@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI005') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI005') || '@forge.local', crypt('4SF24CI005', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI005') || '@forge.local', 'student', v_student_id, 'ABHISHEK')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding MOULYASHREE M
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('MOULYASHREE M', '4SF24CI098', '0689/CI/2024-25', 'moulyashreem2@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI098') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI098') || '@forge.local', crypt('4SF24CI098', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI098') || '@forge.local', 'student', v_student_id, 'MOULYASHREE M')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SAISMITHA M N
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SAISMITHA M N', '4SF24CI136', '0166/CI/2024-25', 'saismithamanibettu@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI136') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI136') || '@forge.local', crypt('4SF24CI136', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI136') || '@forge.local', 'student', v_student_id, 'SAISMITHA M N')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding S SAVEEN RAI
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('S SAVEEN RAI', '4SF24CI134', '0715/CI/2024-25', 'saveenraimanglore@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI134') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI134') || '@forge.local', crypt('4SF24CI134', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI134') || '@forge.local', 'student', v_student_id, 'S SAVEEN RAI')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding PAVAN KUMAR P
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('PAVAN KUMAR P', '4SF24CI117', '0155/CI/2024-25', 'divakara11k@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI117') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI117') || '@forge.local', crypt('4SF24CI117', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI117') || '@forge.local', 'student', v_student_id, 'PAVAN KUMAR P')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding JEEVAN K SALIAN
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('JEEVAN K SALIAN', '4SF24CI065', '0148/CI/2024-25', 'jeevansalian26@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI065') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI065') || '@forge.local', crypt('4SF24CI065', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI065') || '@forge.local', 'student', v_student_id, 'JEEVAN K SALIAN')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SHRADDHA J S
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SHRADDHA J S', '4SF24CI160', '0518/CI/2024-25', 'shraddhaacharya051@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI160') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI160') || '@forge.local', crypt('4SF24CI160', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI160') || '@forge.local', 'student', v_student_id, 'SHRADDHA J S')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SHREYAS D BANGERA
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SHREYAS D BANGERA', '4SF24CI165', '0087/CI/2024-25', 'shreyasdbangeraa@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI165') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI165') || '@forge.local', crypt('4SF24CI165', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI165') || '@forge.local', 'student', v_student_id, 'SHREYAS D BANGERA')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding DHANUSH D
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('DHANUSH D', '4SF24CI051', '0858/CI/2024-25', 'ddanush2006@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI051') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI051') || '@forge.local', crypt('4SF24CI051', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI051') || '@forge.local', 'student', v_student_id, 'DHANUSH D')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding PRATHIKSHA V POOJARY
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('PRATHIKSHA V POOJARY', '4SF24CI126', '0657/CI/2024-25', 'prathikshavpoojary6@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI126') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI126') || '@forge.local', crypt('4SF24CI126', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI126') || '@forge.local', 'student', v_student_id, 'PRATHIKSHA V POOJARY')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding Preksha
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('Preksha', '4SF24CI128', '0712/CI/2024-25', 'prekshashettys79@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI128') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI128') || '@forge.local', crypt('4SF24CI128', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI128') || '@forge.local', 'student', v_student_id, 'Preksha')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SAGARA S K  S K
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SAGARA S K  S K', '4SF24CI135', '0695/CI/2024-25', 'ss3185531@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI135') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI135') || '@forge.local', crypt('4SF24CI135', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI135') || '@forge.local', 'student', v_student_id, 'SAGARA S K  S K')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding PRANAV
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('PRANAV', '4SF24CI122', '0735/CI/2024-25', 'pranavpavan641@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI122') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI122') || '@forge.local', crypt('4SF24CI122', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI122') || '@forge.local', 'student', v_student_id, 'PRANAV')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding P B VAISHAKH
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('P B VAISHAKH', '4SF24CI111', '0176/CI/2024-25', 'vaishakhpuriya@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI111') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI111') || '@forge.local', crypt('4SF24CI111', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI111') || '@forge.local', 'student', v_student_id, 'P B VAISHAKH')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding GAGAN D
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('GAGAN D', '4SF24CI054', '0578/CI/2024-25', 'iamgagan124@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI054') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI054') || '@forge.local', crypt('4SF24CI054', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI054') || '@forge.local', 'student', v_student_id, 'GAGAN D')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding NIDHI H V
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('NIDHI H V', '4SF24CI104', '0865/CI/2024-25', 'nidhiharish99@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI104') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI104') || '@forge.local', crypt('4SF24CI104', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI104') || '@forge.local', 'student', v_student_id, 'NIDHI H V')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding PAVAN D P
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('PAVAN D P', '4SF24CI116', '0153/CI/2024-25', 'pavanpoojary822@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI116') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI116') || '@forge.local', crypt('4SF24CI116', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI116') || '@forge.local', 'student', v_student_id, 'PAVAN D P')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding MOHAMMED HAFIL
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('MOHAMMED HAFIL', '4SF24CI090', '0711/CI/2024-25', 'hafilmohammed418@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI090') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI090') || '@forge.local', crypt('4SF24CI090', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI090') || '@forge.local', 'student', v_student_id, 'MOHAMMED HAFIL')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding SANVITH S RAI
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('SANVITH S RAI', '4SF24CI147', '0457/CI/2024-25', 'sanvithsrai9@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI147') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI147') || '@forge.local', crypt('4SF24CI147', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI147') || '@forge.local', 'student', v_student_id, 'SANVITH S RAI')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding THARUN RAI
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('THARUN RAI', '4SF24CI176', '0434/CI/2024-25', 'raitharun568@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI176') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI176') || '@forge.local', crypt('4SF24CI176', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI176') || '@forge.local', 'student', v_student_id, 'THARUN RAI')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding HARSHITHA
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('HARSHITHA', '4SF24CI060', '0417/CI/2024-25', 'harshik997@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI060') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI060') || '@forge.local', crypt('4SF24CI060', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI060') || '@forge.local', 'student', v_student_id, 'HARSHITHA')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding KSHETHRA B J
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('KSHETHRA B J', '4SF24CI073', '0760/CI/2024-25', 'kshethrabj79@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI073') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI073') || '@forge.local', crypt('4SF24CI073', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI073') || '@forge.local', 'student', v_student_id, 'KSHETHRA B J')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding AFIFA PARVEEN
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('AFIFA PARVEEN', '4SF24CI010', '0807/CI/2024-25', 'afifaparveen3690@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI010') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI010') || '@forge.local', crypt('4SF24CI010', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI010') || '@forge.local', 'student', v_student_id, 'AFIFA PARVEEN')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding AKASH M ACHARYA
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('AKASH M ACHARYA', '4SF24CI016', '0475/CI/2024-25', 'akashmacharya2010053@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI016') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI016') || '@forge.local', crypt('4SF24CI016', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI016') || '@forge.local', 'student', v_student_id, 'AKASH M ACHARYA')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding PAVAN KUMAR S
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('PAVAN KUMAR S', '4SF24CI118', '0731/CI/2024-25', 'pavanpcmb12@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI118') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI118') || '@forge.local', crypt('4SF24CI118', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI118') || '@forge.local', 'student', v_student_id, 'PAVAN KUMAR S')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding Ananya Mahalatkar S
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('Ananya Mahalatkar S', '4SF24CI023', '0884/CI/2024-25', 'ananyamahalatkarrs@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI023') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI023') || '@forge.local', crypt('4SF24CI023', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI023') || '@forge.local', 'student', v_student_id, 'Ananya Mahalatkar S')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding ANANYA
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('ANANYA', '4SF24CI022', '0834/CI/2024-25', 'ananyapoojary74@gmail.com', 'CI')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI022') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI022') || '@forge.local', crypt('4SF24CI022', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI022') || '@forge.local', 'student', v_student_id, 'ANANYA')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding Aarya shetty
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('Aarya shetty', '4SF24CS001', 'undefined', 'undefined', 'CS')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CS001') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CS001') || '@forge.local', crypt('4SF24CS001', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CS001') || '@forge.local', 'student', v_student_id, 'Aarya shetty')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;

-- Adding Varun
DO $$
DECLARE
  v_student_id INT; -- FIXED: Using INT instead of UUID
  v_auth_id UUID;
BEGIN
  -- 1. Insert/Update student and get their internal ID
  INSERT INTO public.students (name, usn, admission_number, email, branch_code)
  VALUES ('Varun', '4SF24CI183', 'undefined', 'varunsuresh2005@gmail.com', 'undefined')
  ON CONFLICT (usn) DO UPDATE SET 
    name = EXCLUDED.name,
    email = EXCLUDED.email,
    admission_number = EXCLUDED.admission_number,
    branch_code = EXCLUDED.branch_code
  RETURNING id INTO v_student_id;

  -- 2. Create Auth User (if not exists)
  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE email = LOWER('4SF24CI183') || '@forge.local') THEN
    v_auth_id := gen_random_uuid();
    
    INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
    VALUES (v_auth_id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', LOWER('4SF24CI183') || '@forge.local', crypt('4SF24CI183', gen_salt('bf')), NOW(), NOW(), NOW());
    
    -- 3. Link to user_profiles
    INSERT INTO public.user_profiles (id, email, role, student_id, display_name)
    VALUES (v_auth_id, LOWER('4SF24CI183') || '@forge.local', 'student', v_student_id, 'Varun')
    ON CONFLICT (email) DO NOTHING;
  END IF;
END $$;
