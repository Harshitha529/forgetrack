import { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { supabase } from '../lib/supabase';

export default function Login() {
  const [isMentorTab, setIsMentorTab] = useState(true);
  const [identifier, setIdentifier] = useState('');
  const [password, setPassword] = useState('');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);
  const navigate = useNavigate();

  const handleLogin = async (e) => {
    e.preventDefault();
    setLoading(true);
    setError(null);

    try {
      // If student, the email is usn@forge.local as per spec
      const emailToUse = isMentorTab ? identifier : `${identifier.toLowerCase()}@forge.local`;
      
      const { data, error: signInError } = await supabase.auth.signInWithPassword({
        email: emailToUse,
        password: password,
      });

      if (signInError) {
        console.error("Supabase Sign In Error:", signInError);
        throw signInError;
      }

      // Check role to route properly
      const { data: userRow, error: roleError } = await supabase
        .from('user_profiles')
        .select('role')
        .eq('id', data.user.id)
        .single();
        
      if (roleError) {
        console.error("Role Fetch Error:", roleError);
        throw roleError;
      }

      if (userRow.role === 'mentor') {
        navigate('/dashboard');
      } else {
        navigate('/me/attendance');
      }

    } catch (err) {
      setError(err.message || 'Login failed');
    } finally {
      setLoading(false);
    }
  };

  const switchTab = (isMentor) => {
    setIsMentorTab(isMentor);
    setIdentifier('');
    setPassword('');
    setError(null);
  };

  return (
    <div className="min-h-screen flex items-center justify-center bg-void bg-cosmic-glow">
      <div className="card w-full max-w-[440px] p-[48px]">
        <div className="flex justify-center mb-4">
          <div className="w-8 h-8 rounded-full bg-accent-glow flex items-center justify-center">
            <span className="text-white font-bold text-lg">F</span>
          </div>
        </div>
        <h2 className="text-h2 text-center mb-8">ForgeTrack</h2>

        {/* Tab Toggle */}
        <div className="flex bg-surface-inset p-1 rounded-full mb-8">
          <button
            type="button"
            className={`flex-1 py-2 px-4 rounded-full text-body-sm font-medium transition-colors ${
              isMentorTab ? 'bg-surface-raised text-primary shadow-sm border border-subtle' : 'text-secondary hover:text-primary'
            }`}
            onClick={() => switchTab(true)}
          >
            Mentor Login
          </button>
          <button
            type="button"
            className={`flex-1 py-2 px-4 rounded-full text-body-sm font-medium transition-colors ${
              !isMentorTab ? 'bg-surface-raised text-primary shadow-sm border border-subtle' : 'text-secondary hover:text-primary'
            }`}
            onClick={() => switchTab(false)}
          >
            Student Login
          </button>
        </div>


        <form onSubmit={handleLogin} className="space-y-4">
          <div>
            <label className="block text-label text-secondary mb-2">
              {isMentorTab ? 'EMAIL' : 'USN'}
            </label>
            <input
              type={isMentorTab ? 'email' : 'text'}
              className="input w-full"
              placeholder={isMentorTab ? 'name@theboringpeople.in' : '4SH24CS...'}
              value={identifier}
              onChange={(e) => setIdentifier(e.target.value)}
              required
            />
          </div>

          <div>
            <label className="block text-label text-secondary mb-2">PASSWORD</label>
            <input
              type="password"
              className="input w-full"
              placeholder="••••••••"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              required
            />
          </div>

          {error && (
            <div className="text-caption text-danger-fg mt-2">
              {error}
            </div>
          )}

          <button
            type="submit"
            className="btn-primary w-full mt-6 flex justify-center"
            disabled={loading}
          >
            {loading ? 'Signing in...' : 'Sign In'}
          </button>
        </form>
      </div>
    </div>
  );
}
