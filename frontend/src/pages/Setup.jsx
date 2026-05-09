import { useState } from 'react';
import { supabase } from '../lib/supabase';

export default function Setup() {
  const [status, setStatus] = useState([]);
  const [loading, setLoading] = useState(false);

  const mentors = [
    { email: 'nischay@theboringpeople.in', password: 'password123', name: 'Nischay B K' },
    { email: 'varun@theboringpeople.in', password: 'password123', name: 'Varun' }
  ];

  const fixAuth = async () => {
    setLoading(true);
    setStatus(['Starting setup...']);
    
    for (const mentor of mentors) {
      setStatus(prev => [...prev, `Creating ${mentor.email}...`]);
      
      // 1. Sign up the user via API (This is the most reliable way)
      const { data, error } = await supabase.auth.signUp({
        email: mentor.email,
        password: mentor.password,
        options: {
          data: { role: 'mentor', display_name: mentor.name }
        }
      });

      if (error) {
        setStatus(prev => [...prev, `❌ Error: ${error.message}`]);
        // If user already exists, we skip to linking
        if (error.message.includes('already registered')) {
          // Attempt to get user ID
          setStatus(prev => [...prev, `ℹ️ User exists, attempting to link...`]);
        } else {
          continue;
        }
      } else {
        setStatus(prev => [...prev, `✅ Auth user created successfully!`]);
      }

      // 2. Link to public.user_profiles
      // Note: We need to find the user ID first if signup skipped
      const { data: { users } } = await supabase.from('user_profiles').select('id').eq('email', mentor.email);
      
      setStatus(prev => [...prev, `Syncing public.user_profiles table...`]);
      const { error: syncError } = await supabase
        .from('user_profiles')
        .upsert({ 
          email: mentor.email, 
          role: 'mentor', 
          display_name: mentor.name 
        }, { onConflict: 'email' });

      if (syncError) {
        setStatus(prev => [...prev, `❌ Sync error: ${syncError.message}`]);
      } else {
        setStatus(prev => [...prev, `🎉 ${mentor.name} is ready!`]);
      }
    }
    
    setStatus(prev => [...prev, 'Setup finished. Try logging in now!']);
    setLoading(false);
  };

  return (
    <div className="min-h-screen flex items-center justify-center bg-void p-8">
      <div className="card w-full max-w-lg p-10">
        <h1 className="text-h2 mb-4">Emergency Auth Setup</h1>
        <p className="text-secondary mb-8 text-body">
          Click the button below to create the Mentor accounts directly through the Supabase API.
        </p>
        
        <button 
          onClick={fixAuth} 
          disabled={loading}
          className="btn-primary w-full py-4 text-body-lg mb-8"
        >
          {loading ? 'Processing...' : 'Fix Authentication & Create Mentors'}
        </button>

        <div className="bg-surface-inset p-4 rounded-xl font-mono text-micro space-y-2 max-h-60 overflow-y-auto">
          {status.map((s, i) => (
            <div key={i} className={s.startsWith('❌') ? 'text-danger-fg' : s.startsWith('✅') ? 'text-success-fg' : 'text-tertiary'}>
              {s}
            </div>
          ))}
          {status.length === 0 && <div className="text-tertiary italic">Logs will appear here...</div>}
        </div>

        <div className="mt-8 text-center">
          <button onClick={() => window.location.href = '/login'} className="text-accent-glow hover:underline">
            Go to Login Page
          </button>
        </div>
      </div>
    </div>
  );
}
