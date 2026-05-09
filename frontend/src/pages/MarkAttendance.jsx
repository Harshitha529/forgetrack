import { useState, useEffect } from 'react';
import { supabase } from '../lib/supabase';
import { Check, X, Save, Calendar, CheckSquare, Square } from 'lucide-react';

export default function MarkAttendance() {
  const [date, setDate] = useState(new Date().toISOString().split('T')[0]);
  const [students, setStudents] = useState([]);
  const [session, setSession] = useState(null);
  const [attendance, setAttendance] = useState({}); // { student_id: boolean }
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [message, setMessage] = useState(null);

  useEffect(() => {
    fetchData();
  }, [date]);

  async function fetchData() {
    setLoading(true);
    try {
      // 1. Get Session for this date
      const { data: sessionData } = await supabase
        .from('sessions')
        .select('*')
        .eq('date', date)
        .single();
      
      setSession(sessionData);

      // 2. Get All Active Students
      const { data: studentData } = await supabase
        .from('students')
        .select('*')
        .eq('is_active', true)
        .order('name');
      
      setStudents(studentData || []);

      // 3. If session exists, get existing attendance
      if (sessionData) {
        const { data: existingAttendance } = await supabase
          .from('attendance')
          .select('student_id, present')
          .eq('session_id', sessionData.id);
        
        const attMap = {};
        existingAttendance?.forEach(a => {
          attMap[a.student_id] = a.present;
        });
        setAttendance(attMap);
      } else {
        setAttendance({});
      }
    } catch (err) {
      console.error("Fetch error:", err);
    } finally {
      setLoading(false);
    }
  }

  const handleToggle = (studentId) => {
    setAttendance(prev => ({
      ...prev,
      [studentId]: !prev[studentId]
    }));
  };

  const handleSelectAll = (present) => {
    const newAtt = {};
    students.forEach(s => {
      newAtt[s.id] = present;
    });
    setAttendance(newAtt);
  };

  const handleSave = async () => {
    setSaving(true);
    setMessage(null);
    try {
      let sessionId = session?.id;

      // 1. Create session if it doesn't exist
      if (!sessionId) {
        const { data: newSession, error: sessionError } = await supabase
          .from('sessions')
          .insert({
            date,
            topic: 'New Session', // Default topic
            month_number: new Date(date).getMonth() + 1,
          })
          .select()
          .single();
        
        if (sessionError) throw sessionError;
        sessionId = newSession.id;
        setSession(newSession);
      }

      // 2. Build attendance rows
      const rows = students.map(s => ({
        student_id: s.id,
        session_id: sessionId,
        present: !!attendance[s.id],
        marked_by: 'mentor'
      }));

      // 3. Upsert
      const { error: upsertError } = await supabase
        .from('attendance')
        .upsert(rows, { onConflict: 'student_id,session_id' });

      if (upsertError) throw upsertError;

      setMessage({ type: 'success', text: `Attendance saved for ${date}` });
    } catch (err) {
      console.error("Save error:", err);
      setMessage({ type: 'error', text: err.message });
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="max-w-4xl mx-auto">
      <div className="flex flex-col md:flex-row md:items-center justify-between gap-4 mb-8">
        <div>
          <h1 className="text-h1 mb-2">Mark Attendance</h1>
          <p className="text-secondary text-body">Select date and toggle student presence.</p>
        </div>
        
        <div className="flex items-center gap-3">
          <Calendar className="w-5 h-5 text-tertiary" />
          <input 
            type="date" 
            className="input" 
            value={date}
            max={new Date().toISOString().split('T')[0]}
            onChange={(e) => setDate(e.target.value)}
          />
        </div>
      </div>

      {session && (
        <div className="card mb-6 bg-surface-raised border-accent-glow/20">
          <div className="flex items-center gap-3 mb-2">
            <span className="text-label text-accent-glow">CURRENT SESSION</span>
          </div>
          <h3 className="text-h3">{session.topic}</h3>
          <p className="text-body-sm text-secondary mt-1">
            {session.duration_hours} hours • {session.session_type}
          </p>
        </div>
      )}

      <div className="card p-0 overflow-hidden">
        <div className="p-4 border-b border-subtle flex items-center justify-between bg-surface-raised/50">
          <div className="text-label text-tertiary">STUDENT LIST</div>
          <div className="flex gap-2">
            <button 
              className="btn-secondary py-1.5 px-3 text-caption"
              onClick={() => handleSelectAll(true)}
            >
              All Present
            </button>
            <button 
              className="btn-secondary py-1.5 px-3 text-caption"
              onClick={() => handleSelectAll(false)}
            >
              All Absent
            </button>
          </div>
        </div>

        <div className="divide-y divide-subtle">
          {loading ? (
            <div className="p-12 text-center text-tertiary">Loading students...</div>
          ) : students.length > 0 ? (
            students.map(student => (
              <div 
                key={student.id} 
                className="flex items-center justify-between p-4 hover:bg-surface-raised transition-colors cursor-pointer"
                onClick={() => handleToggle(student.id)}
              >
                <div className="flex items-center gap-4">
                  <div className={`w-10 h-10 rounded-full flex items-center justify-center text-body-sm font-bold ${attendance[student.id] ? 'bg-success-bg text-success-fg border border-success-border' : 'bg-surface-inset text-tertiary border border-subtle'}`}>
                    {student.name.charAt(0)}
                  </div>
                  <div>
                    <div className="text-body font-medium">{student.name}</div>
                    <div className="text-caption font-mono text-tertiary uppercase">{student.usn}</div>
                  </div>
                </div>
                
                <div className="flex items-center gap-3">
                  <span className={`text-label ${attendance[student.id] ? 'text-success-fg' : 'text-danger-fg'}`}>
                    {attendance[student.id] ? 'PRESENT' : 'ABSENT'}
                  </span>
                  <div className={`w-6 h-6 rounded-md border flex items-center justify-center transition-all ${attendance[student.id] ? 'bg-success-fg border-success-fg text-white' : 'border-strong text-transparent'}`}>
                    <Check className="w-4 h-4" strokeWidth={3} />
                  </div>
                </div>
              </div>
            ))
          ) : (
            <div className="p-12 text-center text-tertiary">No active students found.</div>
          )}
        </div>
      </div>

      <div className="mt-8 flex items-center justify-between">
        {message && (
          <div className={`text-body-sm ${message.type === 'success' ? 'text-success-fg' : 'text-danger-fg'}`}>
            {message.text}
          </div>
        )}
        <button 
          className="btn-primary ml-auto flex items-center gap-2"
          disabled={saving || loading}
          onClick={handleSave}
        >
          {saving ? 'Saving...' : (
            <>
              <Save className="w-4 h-4" />
              Save Attendance
            </>
          )}
        </button>
      </div>
    </div>
  );
}

