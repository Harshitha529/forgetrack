import { useState, useEffect } from 'react';
import { supabase } from '../../lib/supabase';
import { BookOpen, Link, FileText, Video, ExternalLink, Search } from 'lucide-react';

export default function StudentMaterials() {
  const [materials, setMaterials] = useState([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');

  useEffect(() => {
    async function fetchMaterials() {
      const { data } = await supabase.from('materials').select('*, sessions(topic, date)');
      setMaterials(data || []);
      setLoading(false);
    }
    fetchMaterials();
  }, []);

  const getIcon = (type) => {
    switch (type) {
      case 'recording': return <Video className="w-5 h-5" />;
      case 'slides': return <FileText className="w-5 h-5" />;
      default: return <Link className="w-5 h-5" />;
    }
  };

  const filteredMaterials = materials.filter(m => 
    m.title.toLowerCase().includes(searchTerm.toLowerCase()) || 
    m.sessions?.topic.toLowerCase().includes(searchTerm.toLowerCase())
  );

  return (
    <div className="flex flex-col gap-8">
      <div>
        <h1 className="text-display-hero mb-2">Learning Materials</h1>
        <p className="text-body-lg text-secondary">Access recordings, slides, and extra resources from all sessions.</p>
      </div>

      <div className="relative max-w-md">
        <Search className="w-5 h-5 text-tertiary absolute left-3 top-1/2 -translate-y-1/2" />
        <input 
          type="text" 
          placeholder="Search by topic or title..." 
          className="input w-full pl-10"
          value={searchTerm}
          onChange={(e) => setSearchTerm(e.target.value)}
        />
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        {loading ? (
          <div className="col-span-full py-20 text-center text-tertiary">Loading library...</div>
        ) : filteredMaterials.length > 0 ? (
          filteredMaterials.map(material => (
            <a 
              key={material.id} 
              href={material.url} 
              target="_blank" 
              rel="noopener noreferrer"
              className="card group hover:border-accent-glow/50 transition-all cursor-pointer"
            >
              <div className="flex items-center justify-between mb-4">
                <div className="p-3 rounded-xl bg-surface-inset border border-subtle text-accent-glow group-hover:scale-110 transition-transform">
                  {getIcon(material.type)}
                </div>
                <ExternalLink className="w-4 h-4 text-tertiary group-hover:text-primary transition-colors" />
              </div>
              
              <div className="text-micro text-tertiary mb-1 uppercase font-bold tracking-widest">
                {material.sessions?.topic}
              </div>
              <h3 className="text-h3 mb-2 group-hover:text-accent-glow transition-colors">
                {material.title}
              </h3>
              <p className="text-body-sm text-secondary line-clamp-2">
                Session date: {new Date(material.sessions?.date).toLocaleDateString()}
              </p>
            </a>
          ))
        ) : (
          <div className="col-span-full py-20 text-center card bg-surface-inset border-dashed">
            <BookOpen className="w-12 h-12 text-tertiary mx-auto mb-4 opacity-20" />
            <h3 className="text-h3 text-secondary">No materials found</h3>
            <p className="text-body-sm text-tertiary">Try a different search term or check back later.</p>
          </div>
        )}
      </div>
    </div>
  );
}

