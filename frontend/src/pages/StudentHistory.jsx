import { useState, useEffect } from 'react';
import { supabase } from '../lib/supabase';
import { 
  Search, User, Mail, Hash, Calendar, ArrowRight, 
  CheckCircle, XCircle, Info, X, Users 
} from 'lucide-react';

export default function StudentHistory() {
  const [students, setStudents] = useState([]);
  const [selectedStudent, setSelectedStudent] = useState(null);
  const [sessions, setSessions] = useState([]);
  const [attendance, setAttendance] = useState([]);
  const [loading, setLoading] = useState(false);
  const [searchTerm, setSearchTerm] = useState('');
  
  // Session Detail Modal State
  const [selectedSession, setSelectedSession] = useState(null);
  const [sessionAttendance, setSessionAttendance] = useState([]);
  const [modalLoading, setModalLoading] = useState(false);

  useEffect(() => {
    fetchStudents();
  }, []);

  async function fetchStudents() {
    const { data } = await supabase.from('students').select('*').order('name');
    setStudents(data || []);
  }

  async function fetchHistory(student) {
    setLoading(true);
    setSelectedStudent(student);
    try {
      const [sessionsRes, attendanceRes] = await Promise.all([
        supabase.from('sessions').select('*').order('date', { ascending: false }),
        supabase.from('attendance').select('*, sessions(*)').eq('student_id', student.id)
      ]);

      setSessions(sessionsRes.data || []);
      setAttendance(attendanceRes.data || []);
    } catch (err) {
      console.error("History fetch error:", err);
    } finally {
      setLoading(false);
    }
  }

  async function fetchSessionDetail(session) {
    setModalLoading(true);
    setSelectedSession(session);
    try {
      const { data, error } = await supabase
        .from('attendance')
        .select('present, students(name, usn)')
        .eq('session_id', session.id);
      
      if (!error) setSessionAttendance(data || []);
    } catch (err) {
      console.error("Session detail error:", err);
    } finally {
      setModalLoading(false);
    }
  }

  const filteredStudents = students.filter(s => 
    s.name.toLowerCase().includes(searchTerm.toLowerCase()) || 
    s.usn.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const calculateStats = () => {
    if (!attendance.length || !sessions.length) return { percentage: 0, present: 0, total: sessions.length };
    const present = attendance.filter(a => a.present).length;
    const total = sessions.length;
    return { present, total, percentage: Math.round((present / total) * 100) };
  };

  const stats = calculateStats();

  return (
    <div className="flex flex-col gap-8 relative">
      <div>
        <h1 className="text-h1 mb-2">Student History</h1>
        <p className="text-secondary text-body">View individual student performance and deep-dive into specific session attendance.</p>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        {/* Left Column: Search & Selection */}
        <div className="lg:col-span-1 space-y-6">
          <div className="relative">
            <Search className="w-5 h-5 text-tertiary absolute left-3 top-1/2 -translate-y-1/2" />
            <input 
              type="text" 
              placeholder="Search by name or USN..." 
              className="input w-full pl-10 py-3"
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
            />
          </div>

          <div className="card p-0 overflow-hidden max-h-[700px] overflow-y-auto">
            <div className="p-4 border-b border-subtle bg-surface-raised/50 text-label text-accent-glow font-bold">
              STUDENTS ({filteredStudents.length})
            </div>
            <div className="divide-y divide-subtle">
              {filteredStudents.map(s => (
                <button
                  key={s.id}
                  onClick={() => fetchHistory(s)}
                  className={`w-full flex items-center gap-3 p-4 hover:bg-surface-raised transition-all text-left ${selectedStudent?.id === s.id ? 'bg-surface-raised border-l-4 border-accent-glow' : ''}`}
                >
                  <div className="w-10 h-10 rounded-full bg-surface-inset flex items-center justify-center text-body font-bold border border-subtle">
                    {s.name.charAt(0)}
                  </div>
                  <div>
                    <div className="text-body-sm font-bold text-primary">{s.name}</div>
                    <div className="text-micro font-mono text-tertiary">{s.usn}</div>
                  </div>
                </button>
              ))}
            </div>
          </div>
        </div>

        {/* Right Column: Details */}
        <div className="lg:col-span-2">
          {selectedStudent ? (
            <div className="space-y-6">
              {/* Profile Card */}
              <div className="card grid grid-cols-1 md:grid-cols-2 gap-8 items-center bg-gradient-to-br from-surface to-surface-raised">
                <div className="flex items-center gap-6">
                  <div className="w-24 h-24 rounded-2xl bg-surface-raised flex items-center justify-center border-2 border-accent-glow/20 shadow-lg shadow-accent-glow/5">
                    <User className="w-12 h-12 text-accent-glow" />
                  </div>
                  <div>
                    <h2 className="text-display-sm mb-1">{selectedStudent.name}</h2>
                    <div className="flex flex-col gap-1">
                      <div className="flex items-center gap-2 text-body-sm text-tertiary font-mono">
                        <Hash className="w-3.5 h-3.5" /> {selectedStudent.usn}
                      </div>
                      <div className="flex items-center gap-2 text-body-sm text-secondary">
                        <Mail className="w-3.5 h-3.5" /> {selectedStudent.email || 'No email provided'}
                      </div>
                    </div>
                  </div>
                </div>

                <div className="flex flex-col items-center md:items-end p-6 rounded-2xl bg-surface-inset/50 border border-subtle">
                  <div className={`text-display-md tabular-nums leading-none mb-2 ${stats.percentage >= 75 ? 'text-success-fg' : stats.percentage >= 60 ? 'text-warning-fg' : 'text-danger-fg'}`}>
                    {stats.percentage}%
                  </div>
                  <div className="text-label text-tertiary font-bold tracking-widest">OVERALL ATTENDANCE</div>
                  <div className="text-caption text-secondary mt-3 flex items-center gap-2">
                    <CheckCircle className="w-3.5 h-3.5 text-success" /> {stats.present} / {stats.total} Sessions
                  </div>
                </div>
              </div>

              {/* History Table */}
              <div className="card p-0 overflow-hidden border-t-4 border-t-accent-glow">
                <div className="p-4 border-b border-subtle bg-surface-raised/50 flex justify-between items-center">
                  <span className="text-label text-accent-glow font-bold">SESSION LOG</span>
                  <span className="text-micro text-tertiary">Click a row for batch details</span>
                </div>
                <div className="overflow-x-auto">
                  <table className="w-full text-left border-collapse">
                    <thead className="bg-surface/50">
                      <tr>
                        <th className="p-4 text-label text-tertiary">DATE</th>
                        <th className="p-4 text-label text-tertiary">TOPIC</th>
                        <th className="p-4 text-label text-tertiary text-right">STATUS</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-subtle">
                      {sessions.map(session => {
                        const record = attendance.find(a => a.session_id === session.id);
                        return (
                          <tr 
                            key={session.id} 
                            onClick={() => fetchSessionDetail(session)}
                            className="hover:bg-accent-glow/5 cursor-pointer transition-all group"
                          >
                            <td className="p-4 text-body-sm font-mono text-secondary group-hover:text-accent-glow">
                              {new Date(session.date).toLocaleDateString()}
                            </td>
                            <td className="p-4 text-body-sm font-medium">
                              {session.topic}
                            </td>
                            <td className="p-4 text-right">
                              {record ? (
                                record.present ? (
                                  <span className="bg-success/10 text-success-fg px-3 py-1 rounded-full text-micro font-bold border border-success/20">PRESENT</span>
                                ) : (
                                  <span className="bg-danger/10 text-danger-fg px-3 py-1 rounded-full text-micro font-bold border border-danger/20">ABSENT</span>
                                )
                              ) : (
                                <span className="text-micro text-tertiary bg-surface-inset px-2 py-1 rounded">NO RECORD</span>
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
          ) : (
            <div className="card h-[500px] flex flex-col items-center justify-center text-center">
              <div className="w-20 h-20 rounded-full bg-surface-raised flex items-center justify-center mb-6 shadow-inner">
                <Users className="w-10 h-10 text-tertiary" />
              </div>
              <h3 className="text-h3 mb-3">Select a student profile</h3>
              <p className="text-secondary text-body max-w-xs mx-auto">
                Select a student from the list to see their individual history and dive into batch-wide session data.
              </p>
            </div>
          )}
        </div>
      </div>

      {/* Session Detail Modal */}
      {selectedSession && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-canvas/80 backdrop-blur-sm animate-in fade-in duration-200">
          <div className="card max-w-2xl w-full max-h-[80vh] flex flex-col p-0 overflow-hidden shadow-2xl shadow-accent-glow/10 border-accent-glow/30">
            <div className="p-6 border-b border-subtle flex justify-between items-center bg-surface-raised">
              <div>
                <h3 className="text-h3">{selectedSession.topic}</h3>
                <p className="text-secondary text-body-sm font-mono">{new Date(selectedSession.date).toLocaleDateString()}</p>
              </div>
              <button 
                onClick={() => setSelectedSession(null)}
                className="p-2 hover:bg-surface rounded-lg transition-colors text-tertiary hover:text-primary"
              >
                <X className="w-6 h-6" />
              </button>
            </div>
            
            <div className="p-6 overflow-y-auto flex-1">
              <div className="flex gap-4 mb-8">
                <div className="flex-1 p-4 bg-success/10 rounded-xl border border-success/20 text-center">
                  <div className="text-h2 text-success-fg leading-none mb-1">
                    {sessionAttendance.filter(a => a.present).length}
                  </div>
                  <div className="text-micro text-success-fg uppercase font-bold">Present</div>
                </div>
                <div className="flex-1 p-4 bg-danger/10 rounded-xl border border-danger/20 text-center">
                  <div className="text-h2 text-danger-fg leading-none mb-1">
                    {sessionAttendance.filter(a => !a.present).length}
                  </div>
                  <div className="text-micro text-danger-fg uppercase font-bold">Absent</div>
                </div>
                <div className="flex-1 p-4 bg-surface-raised rounded-xl border border-subtle text-center">
                  <div className="text-h2 text-accent-glow leading-none mb-1">
                    {sessionAttendance.length > 0 ? Math.round((sessionAttendance.filter(a => a.present).length / sessionAttendance.length) * 100) : 0}%
                  </div>
                  <div className="text-micro text-tertiary uppercase font-bold">Overall</div>
                </div>
              </div>

              <div className="space-y-3">
                <div className="text-label text-tertiary px-1 uppercase tracking-widest">Attendance List</div>
                {modalLoading ? (
                  <div className="p-10 text-center text-tertiary animate-pulse">Loading names...</div>
                ) : (
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-2">
                    {sessionAttendance.map((rec, idx) => (
                      <div key={idx} className={`p-3 rounded-lg border flex items-center justify-between ${rec.present ? 'bg-success/5 border-success/10' : 'bg-danger/5 border-danger/10 opacity-60'}`}>
                        <div className="flex items-center gap-3">
                          {rec.present ? <CheckCircle className="w-4 h-4 text-success" /> : <XCircle className="w-4 h-4 text-danger" />}
                          <span className={`text-body-sm font-medium ${rec.present ? 'text-primary' : 'text-secondary line-through'}`}>
                            {rec.students.name}
                          </span>
                        </div>
                        <span className="text-micro font-mono text-tertiary">{rec.students.usn}</span>
                      </div>
                    ))}
                  </div>
                )}
              </div>
            </div>
            
            <div className="p-4 bg-surface-raised border-t border-subtle text-center">
              <button 
                onClick={() => setSelectedSession(null)}
                className="btn-primary w-full max-w-xs"
              >
                Close View
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
