import { useState, useEffect } from 'react';
import { supabase } from '../lib/supabase';
import { BookOpen, Link, FileText, Video, ExternalLink, Plus, Search, X } from 'lucide-react';

export default function Materials() {
  const [sessions, setSessions] = useState([]);
  const [materials, setMaterials] = useState([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [showModal, setShowModal] = useState(false);
  
  // Form State
  const [newMaterial, setNewMaterial] = useState({
    session_id: '',
    title: '',
    type: 'link',
    url: '',
    description: ''
  });

  useEffect(() => {
    fetchData();
  }, []);

  async function fetchData() {
    try {
      const [sessionsRes, materialsRes] = await Promise.all([
        supabase.from('sessions').select('*').order('date', { ascending: false }),
        supabase.from('materials').select('*, sessions(topic)')
      ]);
      setSessions(sessionsRes.data || []);
      setMaterials(materialsRes.data || []);
    } catch (err) {
      console.error("Materials fetch error:", err);
    } finally {
      setLoading(false);
    }
  }

  const handleAddMaterial = async (e) => {
    e.preventDefault();
    try {
      const { error } = await supabase.from('materials').insert([newMaterial]);
      if (error) throw error;
      
      setShowModal(false);
      setNewMaterial({ session_id: '', title: '', type: 'link', url: '', description: '' });
      fetchData();
    } catch (err) {
      alert(err.message);
    }
  };

  const getIcon = (type) => {
    switch (type) {
      case 'recording': return <Video className="w-4 h-4" />;
      case 'slides': return <FileText className="w-4 h-4" />;
      default: return <Link className="w-4 h-4" />;
    }
  };

  const filteredMaterials = materials.filter(m => 
    m.title.toLowerCase().includes(searchTerm.toLowerCase()) || 
    m.sessions?.topic.toLowerCase().includes(searchTerm.toLowerCase())
  );

  return (
    <div className="flex flex-col gap-8">
      <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
        <div>
          <h1 className="text-h1 mb-2">Materials Library</h1>
          <p className="text-secondary text-body">Access slides, recordings, and references for all sessions.</p>
        </div>
        <button 
          className="btn-primary flex items-center gap-2"
          onClick={() => setShowModal(true)}
        >
          <Plus className="w-4 h-4" /> Add Material
        </button>
      </div>

      <div className="relative max-w-md">
        <Search className="w-5 h-5 text-tertiary absolute left-3 top-1/2 -translate-y-1/2" />
        <input 
          type="text" 
          placeholder="Filter by topic or title..." 
          className="input w-full pl-10"
          value={searchTerm}
          onChange={(e) => setSearchTerm(e.target.value)}
        />
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        {loading ? (
          <div className="col-span-full py-20 text-center text-tertiary">Loading materials...</div>
        ) : filteredMaterials.length > 0 ? (
          filteredMaterials.map(material => (
            <div key={material.id} className="card group hover:border-accent-glow/30 transition-all">
              <div className="flex items-start justify-between mb-4">
                <div className={`p-2 rounded-lg bg-surface-raised border border-subtle text-accent-glow`}>
                  {getIcon(material.type)}
                </div>
                <a 
                  href={material.url} 
                  target="_blank" 
                  rel="noopener noreferrer"
                  className="text-tertiary hover:text-primary transition-colors"
                >
                  <ExternalLink className="w-4 h-4" />
                </a>
              </div>
              
              <div className="text-micro text-tertiary mb-1 uppercase tracking-widest">
                {material.sessions?.topic}
              </div>
              <h3 className="text-h3 mb-2 group-hover:text-accent-glow transition-colors">
                {material.title}
              </h3>
              <p className="text-body-sm text-secondary line-clamp-2">
                {material.description || 'No description provided.'}
              </p>
            </div>
          ))
        ) : (
          <div className="col-span-full py-20 text-center card bg-surface-inset border-dashed">
            <BookOpen className="w-12 h-12 text-tertiary mx-auto mb-4 opacity-20" />
            <h3 className="text-h3 text-secondary">No materials found</h3>
            <p className="text-body-sm text-tertiary">Try a different search term or add a new material.</p>
          </div>
        )}
      </div>

      {/* Add Material Modal */}
      {showModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-void/80 backdrop-blur-sm">
          <div className="card w-full max-w-lg shadow-raised animate-in fade-in zoom-in duration-200">
            <div className="flex items-center justify-between mb-6">
              <h2 className="text-h2">Add New Material</h2>
              <button onClick={() => setShowModal(false)} className="text-tertiary hover:text-primary">
                <X className="w-6 h-6" />
              </button>
            </div>

            <form onSubmit={handleAddMaterial} className="space-y-4">
              <div>
                <label className="text-label text-tertiary mb-2 block">SELECT SESSION</label>
                <select 
                  className="input w-full bg-surface-inset"
                  value={newMaterial.session_id}
                  onChange={(e) => setNewMaterial({...newMaterial, session_id: e.target.value})}
                  required
                >
                  <option value="">Select a session...</option>
                  {sessions.map(s => (
                    <option key={s.id} value={s.id}>{s.topic} ({s.date})</option>
                  ))}
                </select>
              </div>

              <div>
                <label className="text-label text-tertiary mb-2 block">TITLE</label>
                <input 
                  type="text" 
                  className="input w-full" 
                  placeholder="e.g. Week 1 Slides"
                  value={newMaterial.title}
                  onChange={(e) => setNewMaterial({...newMaterial, title: e.target.value})}
                  required
                />
              </div>

              <div className="grid grid-cols-2 gap-4">
                <div>
                  <label className="text-label text-tertiary mb-2 block">TYPE</label>
                  <select 
                    className="input w-full bg-surface-inset"
                    value={newMaterial.type}
                    onChange={(e) => setNewMaterial({...newMaterial, type: e.target.value})}
                  >
                    <option value="link">Link</option>
                    <option value="slides">Slides</option>
                    <option value="recording">Recording</option>
                    <option value="document">Document</option>
                  </select>
                </div>
                <div>
                  <label className="text-label text-tertiary mb-2 block">URL</label>
                  <input 
                    type="url" 
                    className="input w-full" 
                    placeholder="https://..."
                    value={newMaterial.url}
                    onChange={(e) => setNewMaterial({...newMaterial, url: e.target.value})}
                    required
                  />
                </div>
              </div>

              <div>
                <label className="text-label text-tertiary mb-2 block">DESCRIPTION (OPTIONAL)</label>
                <textarea 
                  className="input w-full h-24 py-3 resize-none" 
                  placeholder="Briefly describe this resource..."
                  value={newMaterial.description}
                  onChange={(e) => setNewMaterial({...newMaterial, description: e.target.value})}
                />
              </div>

              <div className="flex justify-end gap-3 pt-4">
                <button type="button" onClick={() => setShowModal(false)} className="btn-secondary">Cancel</button>
                <button type="submit" className="btn-primary">Add Material</button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}

