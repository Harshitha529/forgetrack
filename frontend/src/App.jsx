import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom';
import DevTokens from './pages/DevTokens';
import Login from './pages/Login';
import Forbidden from './pages/Forbidden';
import Setup from './pages/Setup';
import RoleGuard from './components/auth/RoleGuard';
import AppLayout from './components/layout/AppLayout';

// Mentor Pages
import Dashboard from './pages/Dashboard';
import MarkAttendance from './pages/MarkAttendance';
import StudentHistory from './pages/StudentHistory';
import Materials from './pages/Materials';
import UploadCSV from './pages/UploadCSV';

// Student Pages
import MyAttendance from './pages/student/MyAttendance';
import Upcoming from './pages/student/Upcoming';
import StudentMaterials from './pages/student/StudentMaterials';

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/login" element={<Login />} />
        <Route path="/setup" element={<Setup />} />
        <Route path="/403" element={<Forbidden />} />
        <Route path="/dev-tokens" element={<DevTokens />} />
        
        {/* Default route redirects based on role - simple implementation */}
        <Route path="/" element={<Navigate to="/login" replace />} />

        {/* Mentor Routes */}
        <Route element={
          <RoleGuard allowedRoles={['mentor']}>
            <AppLayout userRole="mentor" />
          </RoleGuard>
        }>
          <Route path="/dashboard" element={<Dashboard />} />
          <Route path="/attendance" element={<MarkAttendance />} />
          <Route path="/history" element={<StudentHistory />} />
          <Route path="/materials" element={<Materials />} />
          <Route path="/upload" element={<UploadCSV />} />
          <Route path="/settings" element={<div className="p-8">Settings</div>} />
        </Route>

        {/* Student Routes */}
        <Route element={
          <RoleGuard allowedRoles={['student']}>
            <AppLayout userRole="student" />
          </RoleGuard>
        }>
          <Route path="/me/attendance" element={<MyAttendance />} />
          <Route path="/me/upcoming" element={<Upcoming />} />
          <Route path="/me/materials" element={<StudentMaterials />} />
        </Route>

        {/* Fallback */}
        <Route path="*" element={<Navigate to="/login" replace />} />
      </Routes>
    </BrowserRouter>
  );
}

export default App;

