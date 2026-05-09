import { useState, useEffect } from 'react';
import { supabase } from '../../lib/supabase';
import { CheckCircle2, XCircle, Calendar, TrendingUp, Award } from 'lucide-react';

export default function MyAttendance() {
  const [attendance, setAttendance] = useState([]);
  const [sessions, setSessions] = useState([]);
  const [loading, setLoading] = useState(true);
  const [stats, setStats] = useState({ percentage: 0, present: 0, total: 0 });

  useEffect(() => {
    fetchMyAttendance();
  }, []);

  async function fetchMyAttendance() {
    try {
      const { data: { session: authSession } } = await supabase.auth.getSession();
      if (!authSession) return;

      // Get student's internal ID from user profile
      const { data: userProfile } = await supabase
        .from('user_profiles')
        .select('student_id')
        .eq('id', authSession.user.id)
        .single();

      if (!userProfile?.student_id) return;

      const [sessionsRes, attendanceRes] = await Promise.all([
        supabase.from('sessions').select('*').order('date', { ascending: false }),
        supabase.from('attendance').select('*, sessions(*)').eq('student_id', userProfile.student_id)
      ]);

      setSessions(sessionsRes.data || []);
      setAttendance(attendanceRes.data || []);

      const present = attendanceRes.data?.filter(a => a.present).length || 0;
      const total = sessionsRes.data?.length || 0;
      setStats({
        present,
        total,
        percentage: total === 0 ? 0 : Math.round((present / total) * 100)
      });

    } catch (err) {
      console.error("Student attendance fetch error:", err);
    } finally {
      setLoading(false);
    }
  }

  return (
    <div className="flex flex-col gap-10">
      {/* Header / Stats */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        <div className="md:col-span-2">
          <h1 className="text-display-hero mb-4">My Attendance</h1>
          <p className="text-body-lg text-secondary max-w-lg">
            Track your progress through the Forge program. Aim for at least 75% attendance to qualify for certification.
          </p>
        </div>
        
        <div className="card bg-accent-glow/5 border-accent-glow/20 flex flex-col items-center justify-center py-8">
          <div className={`text-display-lg tabular-nums mb-2 ${stats.percentage >= 75 ? 'text-success-fg' : 'text-warning-fg'}`}>
            {stats.percentage}%
          </div>
          <div className="text-label text-tertiary">CURRENT PERCENTAGE</div>
        </div>
      </div>

      {/* Mini Ticker */}
      <div className="flex items-center gap-12 border-y border-subtle py-6">
        <div className="flex items-center gap-3">
          <CheckCircle2 className="w-5 h-5 text-success-fg" />
          <div>
            <div className="text-micro text-tertiary uppercase">PRESENT</div>
            <div className="text-body font-bold tabular-nums">{stats.present}</div>
          </div>
        </div>
        <div className="flex items-center gap-3">
          <XCircle className="w-5 h-5 text-danger-fg" />
          <div>
            <div className="text-micro text-tertiary uppercase">ABSENT</div>
            <div className="text-body font-bold tabular-nums">{stats.total - stats.present}</div>
          </div>
        </div>
        <div className="flex items-center gap-3">
          <Award className="w-5 h-5 text-accent-glow" />
          <div>
            <div className="text-micro text-tertiary uppercase">STATUS</div>
            <div className="text-body font-bold uppercase">{stats.percentage >= 75 ? 'Qualified' : 'On Track'}</div>
          </div>
        </div>
      </div>

      {/* List */}
      <div className="space-y-4">
        <h3 className="text-h3">Attendance History</h3>
        <div className="card p-0 overflow-hidden">
          <div className="overflow-x-auto">
            <table className="w-full text-left">
              <thead className="bg-surface/50 border-b border-subtle">
                <tr>
                  <th className="p-4 text-label text-tertiary">DATE</th>
                  <th className="p-4 text-label text-tertiary">SESSION TOPIC</th>
                  <th className="p-4 text-label text-tertiary text-right">STATUS</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-subtle">
                {sessions.map(session => {
                  const record = attendance.find(a => a.session_id === session.id);
                  return (
                    <tr key={session.id} className="hover:bg-surface-raised/30 transition-colors">
                      <td className="p-4 text-body-sm font-mono text-secondary">
                        {new Date(session.date).toLocaleDateString(undefined, { month: 'short', day: 'numeric', year: 'numeric' })}
                      </td>
                      <td className="p-4 text-body-sm font-medium">
                        {session.topic}
                      </td>
                      <td className="p-4 text-right">
                        {record ? (
                          record.present ? (
                            <span className="inline-flex items-center gap-1.5 text-success-fg font-medium text-caption">
                              <CheckCircle2 className="w-4 h-4" /> Present
                            </span>
                          ) : (
                            <span className="inline-flex items-center gap-1.5 text-danger-fg font-medium text-caption">
                              <XCircle className="w-4 h-4" /> Absent
                            </span>
                          )
                        ) : (
                          <span className="text-micro text-tertiary italic">No record</span>
                        )}
                      </td>
                    </tr>
                  );
                })}
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>
  );
}

