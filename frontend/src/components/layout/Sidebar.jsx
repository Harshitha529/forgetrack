import { NavLink, useNavigate } from 'react-router-dom';
import { supabase } from '../../lib/supabase';
import { 
  LayoutDashboard, 
  CheckSquare, 
  Users, 
  BookOpen, 
  Upload, 
  UserCheck, 
  Calendar, 
  Settings, 
  LogOut,
  ChevronLeft
} from 'lucide-react';
import { useEffect, useState } from 'react';

export default function Sidebar({ userRole }) {
  const navigate = useNavigate();
  const [userName, setUserName] = useState('');

  useEffect(() => {
    async function fetchUser() {
      const { data: { session } } = await supabase.auth.getSession();
      if (session) {
        const { data } = await supabase.from('user_profiles').select('display_name').eq('id', session.user.id).single();
        if (data) setUserName(data.display_name);
      }
    }
    fetchUser();
  }, []);

  const handleLogout = async () => {
    await supabase.auth.signOut();
    navigate('/login');
  };

  const NavItem = ({ to, icon: Icon, label, exact }) => (
    <NavLink
      to={to}
      end={exact}
      className={({ isActive }) => `
        flex items-center h-[44px] px-[16px] rounded-[14px] mb-1 transition-colors
        ${isActive 
          ? 'bg-surface-raised text-primary shadow-sm border-l-2 border-accent-glow' 
          : 'text-secondary hover:bg-surface hover:text-primary'}
      `}
    >
      <Icon className="w-5 h-5 mr-3" strokeWidth={1.75} />
      <span className="text-body font-medium">{label}</span>
    </NavLink>
  );

  return (
    <aside className="w-[260px] hidden lg:flex flex-col border-r border-subtle h-screen bg-canvas fixed left-0 top-0 overflow-y-auto">
      <div className="p-6 flex items-center justify-between">
        <div className="flex items-center gap-3">
          <div className="w-8 h-8 rounded-full bg-accent-glow flex items-center justify-center">
            <span className="text-white font-bold text-lg">F</span>
          </div>
          <span className="text-h2">ForgeTrack</span>
        </div>
        <button className="text-tertiary hover:text-secondary">
          <ChevronLeft className="w-5 h-5" />
        </button>
      </div>

      <div className="px-6 pb-6 border-b border-subtle mb-6">
        <div className="text-body-sm text-tertiary mb-1">Welcome Back,</div>
        <div className="text-body-lg font-medium text-primary">{userName || 'User'}</div>
      </div>

      <div className="flex-1 px-4 flex flex-col gap-6">
        {userRole === 'mentor' && (
          <>
            <div>
              <div className="text-label text-tertiary mb-[24px] px-2">OVERVIEW</div>
              <NavItem to="/dashboard" icon={LayoutDashboard} label="Dashboard" />
            </div>
            
            <div>
              <div className="text-label text-tertiary mb-[24px] px-2">ACTIVITY</div>
              <NavItem to="/attendance" icon={CheckSquare} label="Mark Attendance" />
              <NavItem to="/history" icon={Users} label="Student History" />
              <NavItem to="/materials" icon={BookOpen} label="Materials" />
            </div>

            <div>
              <div className="text-label text-tertiary mb-[24px] px-2">DATA</div>
              <NavItem to="/upload" icon={Upload} label="Upload CSV" />
            </div>
          </>
        )}

        {userRole === 'student' && (
          <>
            <div>
              <div className="text-label text-tertiary mb-[24px] px-2">PORTAL</div>
              <NavItem to="/me/attendance" icon={UserCheck} label="My Attendance" />
              <NavItem to="/me/upcoming" icon={Calendar} label="Upcoming" />
              <NavItem to="/me/materials" icon={BookOpen} label="Materials" />
            </div>
          </>
        )}
      </div>

      <div className="p-4 mt-auto border-t border-subtle">
        <div className="text-label text-tertiary mb-[24px] px-2">ACCOUNT</div>
        <NavItem to="/settings" icon={Settings} label="Settings" />
        <button 
          onClick={handleLogout}
          className="w-full flex items-center h-[44px] px-[16px] rounded-[14px] text-secondary hover:bg-surface hover:text-primary transition-colors"
        >
          <LogOut className="w-5 h-5 mr-3" strokeWidth={1.75} />
          <span className="text-body font-medium">Logout</span>
        </button>
      </div>
    </aside>
  );
}
