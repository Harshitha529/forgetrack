import { createClient } from '@supabase/supabase-js';
import { readFileSync } from 'fs';

// Load env variables manually since we are running a standalone script
const envFile = readFileSync('.env.local', 'utf8');
const env = Object.fromEntries(
  envFile.split('\n')
    .filter(line => line.includes('='))
    .map(line => line.split('='))
);

const supabaseUrl = env.VITE_SUPABASE_URL;
const supabaseAnonKey = env.VITE_SUPABASE_ANON_KEY;

const supabase = createClient(supabaseUrl, supabaseAnonKey);

async function testAuth() {
  console.log('\n=========================================');
  console.log('      FORGETRACK DIAGNOSTIC TOOL      ');
  console.log('=========================================\n');
  
  console.log('1. CONNECTION CHECK');
  console.log('URL:', supabaseUrl);
  console.log('Key:', supabaseAnonKey.substring(0, 10) + '...');
  
  // 1. Check public.users
  console.log('\n2. DATABASE CHECK (public.users)');
  const { data: users, error: usersError } = await supabase
    .from('users')
    .select('id, email, role, display_name');
    
  if (usersError) {
    console.error('❌ Error fetching users:', usersError.message);
  } else {
    console.log('✅ Found', users.length, 'users in public.users:');
    users.forEach(u => console.log(`   - ${u.display_name} (${u.email}) [Role: ${u.role}]`));
  }

  // 2. Mentor Auth Check
  console.log('\n3. MENTOR AUTH CHECK');
  const testMentor = 'nischay@theboringpeople.in';
  const testPass = 'password123';
  
  console.log(`Trying login: ${testMentor} / ${testPass}`);
  const { data: mData, error: mError } = await supabase.auth.signInWithPassword({
    email: testMentor,
    password: testPass,
  });

  if (mError) {
    console.error('❌ Mentor Login Failed:', mError.message);
    if (mError.message === 'Invalid login credentials') {
      console.log('   TIP: This means the user is not in Supabase Auth or the password in Seed.sql failed.');
    }
  } else {
    console.log('✅ Mentor Login Success!');
    console.log('   User ID:', mData.user.id);
  }

  // 3. Student USN Mapping Check
  console.log('\n4. STUDENT USN MAPPING CHECK');
  const testUSN = '4SH24CS001';
  const mappedEmail = `${testUSN.toLowerCase()}@forge.local`;
  console.log(`Testing mapping: USN "${testUSN}" -> Auth Email "${mappedEmail}"`);
  
  const { data: sData, error: sError } = await supabase.auth.signInWithPassword({
    email: mappedEmail,
    password: testUSN,
  });

  if (sError) {
    console.error('❌ Student Login Failed:', sError.message);
    if (sError.message === 'Email not confirmed') {
      console.log('   TIP: YOU MUST DISABLE "CONFIRM EMAIL" IN SUPABASE AUTH SETTINGS!');
    }
  } else {
    console.log('✅ Student Login Success!');
  }
}

testAuth();

