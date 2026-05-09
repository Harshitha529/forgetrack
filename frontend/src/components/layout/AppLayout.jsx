import { Outlet } from 'react-router-dom';
import Sidebar from './Sidebar';
import TopBar from './TopBar';

export default function AppLayout({ userRole }) {
  return (
    <div className="flex min-h-screen bg-canvas text-primary font-body">
      <Sidebar userRole={userRole} />
      
      <main className="flex-1 lg:ml-[260px] relative min-h-screen">
        {/* The one radial glow per page */}
        <div 
          className="absolute inset-0 pointer-events-none z-0" 
          style={{ background: 'var(--glow-cosmic)' }}
        />
        
        <div className="relative z-10 flex flex-col min-h-screen">
          <TopBar />
          <div className="flex-1 px-6 lg:px-12 pb-12 pt-8 max-w-[1440px] mx-auto w-full">
            <Outlet />
          </div>
        </div>
      </main>
    </div>
  );
}
