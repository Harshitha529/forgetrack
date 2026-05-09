import { Search } from 'lucide-react';
import { useLocation } from 'react-router-dom';

export default function TopBar() {
  const location = useLocation();
  const pathParts = location.pathname.split('/').filter(Boolean);
  const currentPathName = pathParts.length > 0 ? pathParts[pathParts.length - 1] : 'Dashboard';
  const displayTitle = currentPathName.charAt(0).toUpperCase() + currentPathName.slice(1);

  return (
    <header className="h-[72px] px-6 lg:px-12 flex items-center justify-between z-10 relative">
      <div className="text-body-sm text-tertiary">
        Overview / <span className="text-primary capitalize">{displayTitle}</span>
      </div>

      <div className="flex items-center gap-6">
        <div className="relative hidden md:block">
          <Search className="w-4 h-4 text-tertiary absolute left-3 top-1/2 -translate-y-1/2" />
          <input 
            type="text" 
            placeholder="Search..." 
            className="input w-[240px] pl-9 h-[36px] bg-surface rounded-full border-none shadow-card text-body-sm"
          />
        </div>
        
        <div className="w-8 h-8 rounded-full bg-surface-raised border border-subtle flex items-center justify-center cursor-pointer">
          <span className="text-body-sm text-primary font-medium">U</span>
        </div>
      </div>
    </header>
  );
}
