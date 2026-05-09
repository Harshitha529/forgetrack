import { useState, useEffect } from 'react';
import { supabase } from '../lib/supabase';
import { useNavigate } from 'react-router-dom';
import { Clock, Users, CalendarDays, TrendingUp, CheckCircle, XCircle } from 'lucide-react';

export default function Dashboard() {
  const [userName, setUserName] = useState('');
  const [loading, setLoading] = useState(true);
  const [stats, setStats] = useState({ totalSessions: 0, overallAttendance: 0, activeStudents: 0, lastSessionDate: null });
  const [todaySession, setTodaySession] = useState(null);
  const [todayAttendance, setTodayAttendance] = useState({ present: 0, total: 0, absentees: [] });
  const [recentActivity, setRecentActivity] = useState([]);
  const navigate = useNavigate();

  useEffect(() => {
    async function fetchData() {
      try {
        const { data: { session } } = await supabase.auth.getSession();
        if (session) {
          const { data } = await supabase.from('user_profiles').select('display_name').eq('id', session.user.id).single();
          if (data) setUserName(data.display_name);
        }

        // Ticker Stats
        const { count: sessionCount } = await supabase.from('sessions').select('*', { count: 'exact', head: true });
        const { count: activeStudentCount } = await supabase.from('students').select('*', { count: 'exact', head: true }).eq('is_active', true);
        const { data: lastSession } = await supabase.from('sessions').select('date').order('date', { ascending: false }).limit(1).single();
        
        // Overall Attendance
        const { data: attendanceData } = await supabase.from('attendance').select('present');
        const presentCount = attendanceData?.filter(a => a.present).length || 0;
        const totalAttendance = attendanceData?.length || 0;
        const overall = totalAttendance === 0 ? 0 : Math.round((presentCount / totalAttendance) * 100);

        setStats({
          totalSessions: sessionCount || 0,
          activeStudents: activeStudentCount || 0,
          lastSessionDate: lastSession ? new Date(lastSession.date).toLocaleDateString() : 'None',
          overallAttendance: overall
        });

        // Today's Session
        const today = new Date().toISOString().split('T')[0];
        const { data: sessionData } = await supabase.from('sessions').select('*').eq('date', today).single();
        setTodaySession(sessionData);

        if (sessionData) {
          // Today's Attendance
          const { data: todayAtt } = await supabase
            .from('attendance')
            .select('present, students(name)')
            .eq('session_id', sessionData.id);

          if (todayAtt && todayAtt.length > 0) {
            const present = todayAtt.filter(a => a.present).length;
            const absentees = todayAtt.filter(a => !a.present).map(a => a.students.name);
            setTodayAttendance({ present, total: todayAtt.length, absentees });
          }
        }

        // Recent Activity
        const { data: recentAtt } = await supabase
          .from('attendance')
          .select('marked_at, marked_by, sessions(topic)')
          .order('marked_at', { ascending: false })
          .limit(5);
        setRecentActivity(recentAtt || []);

      } catch (error) {
        console.error("Dashboard fetch error:", error);
      } finally {
        setLoading(false);
      }
    }

    fetchData();
  }, []);

  if (loading) return <div className="text-secondary p-8">Loading dashboard...</div>;

  return (
    <div className="flex flex-col gap-12">
      {/* Hero */}
      <div>
        <h1 className="text-display-hero mb-2">Welcome Back, {userName.split(' ')[0] || 'Mentor'}</h1>
        <p className="text-body-sm text-secondary">Last login: Today</p>
      </div>

      {/* Ticker Strip */}
      <div className="flex items-center overflow-x-auto gap-[24px] pb-4 no-scrollbar">
        <div className="flex items-center gap-3 whitespace-nowrap">
          <CalendarDays className="w-5 h-5 text-tertiary" />
          <div className="flex flex-col">
            <span className="text-label text-tertiary">TOTAL SESSIONS</span>
            <span className="text-body-lg font-semibold tabular-nums">{stats.totalSessions}</span>
          </div>
        </div>
        <div className="w-[1px] h-8 bg-subtle" />
        <div className="flex items-center gap-3 whitespace-nowrap">
          <TrendingUp className="w-5 h-5 text-tertiary" />
          <div className="flex flex-col">
            <span className="text-label text-tertiary">OVERALL ATTENDANCE</span>
            <span className="text-body-lg font-semibold tabular-nums">{stats.overallAttendance}%</span>
          </div>
        </div>
        <div className="w-[1px] h-8 bg-subtle" />
        <div className="flex items-center gap-3 whitespace-nowrap">
          <Users className="w-5 h-5 text-tertiary" />
          <div className="flex flex-col">
            <span className="text-label text-tertiary">ACTIVE STUDENTS</span>
            <span className="text-body-lg font-semibold tabular-nums">{stats.activeStudents}</span>
          </div>
        </div>
        <div className="w-[1px] h-8 bg-subtle" />
        <div className="flex items-center gap-3 whitespace-nowrap">
          <Clock className="w-5 h-5 text-tertiary" />
          <div className="flex flex-col">
            <span className="text-label text-tertiary">LAST SESSION</span>
            <span className="text-body-lg font-semibold tabular-nums">{stats.lastSessionDate}</span>
          </div>
        </div>
      </div>

      {/* Grid */}
      <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
        {/* Today's Session */}
        <div className="card rounded-[24px] p-[40px] flex flex-col justify-between">
          <div>
            <div className="text-label text-tertiary mb-2">TODAY'S SESSION</div>
            <h2 className="text-display-sm mb-4">
              {todaySession ? todaySession.topic : 'No Session Today'}
            </h2>
            {todaySession && (
              <p className="text-secondary text-body-lg mb-8">
                {todaySession.duration_hours} hours • {todaySession.session_type}
              </p>
            )}
          </div>
          <button 
            className="btn-primary w-full md:w-auto self-start"
            onClick={() => navigate('/attendance')}
          >
            {todaySession ? 'Mark Attendance' : 'Create Session'}
          </button>
        </div>

        {/* Today's Attendance */}
        <div className="card rounded-[24px] p-[40px]">
          <div className="text-label text-tertiary mb-2">TODAY'S ATTENDANCE</div>
          {todaySession ? (
            todayAttendance.total > 0 ? (
              <div className="flex flex-col h-full justify-between">
                <div>
                  <div className="text-display-md tabular-nums mb-4">
                    {todayAttendance.present} <span className="text-h2 text-tertiary">/ {todayAttendance.total}</span>
                  </div>
                  {/* Progress bar placeholder */}
                  <div className="w-full h-2 bg-surface-inset rounded-full overflow-hidden mb-6">
                    <div 
                      className="h-full bg-success" 
                      style={{ width: `${(todayAttendance.present / todayAttendance.total) * 100}%` }}
                    />
                  </div>
                </div>
                <div>
                  <h4 className="text-caption text-secondary uppercase tracking-wider mb-3">Absentees</h4>
                  {todayAttendance.absentees.length > 0 ? (
                    <ul className="space-y-2">
                      {todayAttendance.absentees.slice(0, 5).map((name, i) => (
                        <li key={i} className="text-body-sm text-primary flex items-center gap-2">
                          <XCircle className="w-4 h-4 text-danger-fg" /> {name}
                        </li>
                      ))}
                      {todayAttendance.absentees.length > 5 && (
                        <li className="text-caption text-tertiary">+{todayAttendance.absentees.length - 5} more</li>
                      )}
                    </ul>
                  ) : (
                    <div className="text-body-sm text-success-fg flex items-center gap-2">
                      <CheckCircle className="w-4 h-4" /> 100% Attendance!
                    </div>
                  )}
                </div>
              </div>
            ) : (
              <div className="flex flex-col items-start justify-center h-full">
                <p className="text-secondary text-body-lg mb-4">Attendance not yet marked.</p>
                <button className="btn-secondary" onClick={() => navigate('/attendance')}>Mark Now</button>
              </div>
            )
          ) : (
            <div className="flex items-center justify-center h-[200px] text-tertiary">
              N/A
            </div>
          )}
        </div>
      </div>
    </div>
  );
}

