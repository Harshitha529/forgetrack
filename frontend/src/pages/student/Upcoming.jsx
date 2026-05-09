import { useState, useEffect } from 'react';
import { supabase } from '../../lib/supabase';
import { Calendar, Clock, MapPin, Bell } from 'lucide-react';

export default function Upcoming() {
  const [sessions, setSessions] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function fetchUpcoming() {
      const today = new Date().toISOString().split('T')[0];
      const { data } = await supabase
        .from('sessions')
        .select('*')
        .gte('date', today)
        .order('date');
      setSessions(data || []);
      setLoading(false);
    }
    fetchUpcoming();
  }, []);

  return (
    <div className="max-w-4xl">
      <div className="mb-10">
        <h1 className="text-display-hero mb-2">Upcoming Sessions</h1>
        <p className="text-body-lg text-secondary">Stay updated with the next steps in your learning journey.</p>
      </div>

      <div className="space-y-6">
        {loading ? (
          <div className="py-20 text-center text-tertiary">Loading schedule...</div>
        ) : sessions.length > 0 ? (
          sessions.map(session => (
            <div key={session.id} className="card group hover:border-accent-glow/40 transition-all flex flex-col md:flex-row md:items-center justify-between gap-6">
              <div className="flex items-start gap-6">
                <div className="w-16 h-16 rounded-2xl bg-surface-inset flex flex-col items-center justify-center border border-subtle group-hover:bg-accent-glow/10 group-hover:border-accent-glow/30 transition-colors">
                  <span className="text-micro text-tertiary font-bold uppercase">
                    {new Date(session.date).toLocaleDateString(undefined, { month: 'short' })}
                  </span>
                  <span className="text-h2 leading-none">
                    {new Date(session.date).getDate()}
                  </span>
                </div>
                
                <div>
                  <h3 className="text-h3 mb-2">{session.topic}</h3>
                  <div className="flex flex-wrap gap-4 text-body-sm text-secondary">
                    <div className="flex items-center gap-1.5">
                      <Clock className="w-4 h-4 text-tertiary" />
                      {session.duration_hours} Hours
                    </div>
                    <div className="flex items-center gap-1.5">
                      <MapPin className="w-4 h-4 text-tertiary" />
                      {session.session_type === 'offline' ? 'The Forge Studio' : 'Google Meet'}
                    </div>
                  </div>
                </div>
              </div>

              <div className="flex items-center gap-3 self-end md:self-center">
                <button className="btn-secondary py-2 px-4 flex items-center gap-2">
                  <Bell className="w-4 h-4" /> Notify Me
                </button>
              </div>
            </div>
          ))
        ) : (
          <div className="py-20 text-center card bg-surface-inset border-dashed">
            <Calendar className="w-12 h-12 text-tertiary mx-auto mb-4 opacity-20" />
            <h3 className="text-h3 text-secondary">No upcoming sessions</h3>
            <p className="text-body-sm text-tertiary">Check back later for the updated schedule.</p>
          </div>
        )}
      </div>
    </div>
  );
}

