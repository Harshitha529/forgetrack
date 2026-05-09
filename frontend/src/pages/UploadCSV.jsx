import { useState, useEffect } from 'react';
import { supabase } from '../lib/supabase';
import { geminiService } from '../lib/gemini';
import Papa from 'papaparse';
import * as XLSX from 'xlsx';
import { 
  Upload, FileText, CheckCircle2, AlertCircle, RefreshCcw, 
  ArrowRight, BrainCircuit, Layers, Calendar, HelpCircle, Eye, Edit3, User, Check, X
} from 'lucide-react';

export default function UploadCSV() {
  const [file, setFile] = useState(null);
  const [workbook, setWorkbook] = useState(null);
  const [sheets, setSheets] = useState([]);
  const [selectedSheets, setSelectedSheets] = useState([]);
  const [importData, setImportData] = useState([]); 
  const [loading, setLoading] = useState(false);
  const [step, setStep] = useState(1); 
  const [usualDays, setUsualDays] = useState('');
  const [log, setLog] = useState([]);

  const addLog = (msg) => setLog(prev => [...prev, msg]);
  
  const handleFileChange = (e) => {
    const selectedFile = e.target.files[0];
    if (!selectedFile) return;
    setFile(selectedFile);
    const extension = selectedFile.name.split('.').pop().toLowerCase();
    
    if (extension === 'csv') {
      Papa.parse(selectedFile, {
        header: true,
        skipEmptyLines: true,
        complete: (results) => {
          const initial = [{ sheetName: 'CSV Data', data: results.data, status: 'pending' }];
          setImportData(initial);
          setStep(3);
          analyzeSheets(initial);
        }
      });
    } else {
      const reader = new FileReader();
      reader.onload = (evt) => {
        const bstr = evt.target.result;
        const wb = XLSX.read(bstr, { type: 'binary' });
        setWorkbook(wb);
        setSheets(wb.SheetNames);
        setStep(2);
      };
      reader.readAsBinaryString(selectedFile);
    }
  };

  const handleSheetSelection = () => {
    const selectedData = selectedSheets.map(name => {
      const ws = workbook.Sheets[name];
      const data = XLSX.utils.sheet_to_json(ws);
      return { sheetName: name, data, status: 'pending' };
    });
    setImportData(selectedData);
    setStep(3);
    analyzeSheets(selectedData);
  };

  const analyzeSheets = async (sheetsToAnalyze) => {
    setLoading(true);
    const updatedSheets = [...sheetsToAnalyze];
    for (let i = 0; i < updatedSheets.length; i++) {
      try {
        const sheet = updatedSheets[i];
        if (!sheet.data || sheet.data.length === 0) continue;
        const headers = Object.keys(sheet.data[0]);
        const result = await geminiService.processCSVMapping(headers, sheet.data[0], { filename: file.name, sheet: sheet.sheetName });
        
        // Ensure result has expected structure even if Gemini fails
        const mapping = result?.mapping || { name: headers[0], usn: headers[1], status: headers[2] };
        const sessionInfo = result?.sessionInfo || { date: '', topic: '' };

        updatedSheets[i] = {
          ...sheet,
          mapping,
          sessionInfo,
          status: sessionInfo.date ? 'ready' : 'no-date'
        };
        
        if (sessionInfo.date) {
          await checkConflict(i, sessionInfo.date, updatedSheets);
        }
      } catch (err) {
        console.error("Sheet analysis failed:", err);
        updatedSheets[i].status = 'no-date';
        updatedSheets[i].mapping = updatedSheets[i].mapping || {};
        updatedSheets[i].sessionInfo = updatedSheets[i].sessionInfo || { date: '', topic: '' };
      }
    }
    setImportData(updatedSheets);
    setLoading(false);
  };

  const checkConflict = async (idx, date, sheetsArray) => {
    const { data: existing } = await supabase.from('sessions').select('id, topic').eq('date', date).maybeSingle();
    const updated = sheetsArray || [...importData];
    if (existing) {
      updated[idx].status = 'conflict';
      updated[idx].existingSession = existing;
    } else if (date) {
      updated[idx].status = 'ready';
    }
    if (!sheetsArray) setImportData(updated);
  };

  const updateSheetInfo = (idx, field, value) => {
    const updated = [...importData];
    updated[idx].sessionInfo[field] = value;
    if (field === 'date') {
      if (value) checkConflict(idx, value);
      else updated[idx].status = 'no-date';
    }
    setImportData(updated);
  };

  const finalizeImport = async () => {
    setLoading(true);
    setLog(['Syncing data...']);
    try {
      const { data: students } = await supabase.from('students').select('id, usn');
      for (const sheet of importData) {
        if (!sheet.sessionInfo.date) continue;
        const { data: session } = await supabase.from('sessions').upsert({
          date: sheet.sessionInfo.date,
          topic: sheet.sessionInfo.topic || sheet.sheetName,
          month_number: new Date(sheet.sessionInfo.date).getMonth() + 1
        }, { onConflict: 'date' }).select().single();

        const records = sheet.data.map(row => {
          const usn = String(row[sheet.mapping.usn] || '').trim();
          const student = students.find(s => s.usn.toLowerCase() === usn.toLowerCase());
          if (!student) return null;
          const statusVal = String(row[sheet.mapping.status] || '').toLowerCase();
          const isPresent = statusVal.includes('p') || statusVal.includes('present') || statusVal === '1';
          return { student_id: student.id, session_id: session.id, present: isPresent, marked_by: 'ai-import' };
        }).filter(Boolean);
        if (records.length > 0) await supabase.from('attendance').upsert(records, { onConflict: 'student_id,session_id' });
      }
      setStep(4);
    } catch (err) {
      addLog(`Error: ${err.message}`);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="max-w-5xl mx-auto p-8">
      {/* Header */}
      <div className="mb-12">
        <h1 className="text-display-md mb-2 flex items-center gap-4 text-primary">
          <BrainCircuit className="w-10 h-10 text-accent-glow" />
          Attendance Importer
        </h1>
        <p className="text-secondary text-body-lg">Verify student records before finalizing the import.</p>
      </div>

      {step === 1 && (
        <div className="card p-12 text-center border-dashed border-2 border-subtle hover:border-accent-glow cursor-pointer" 
             onClick={() => document.getElementById('file-upload').click()}>
          <input type="file" id="file-upload" className="hidden" accept=".csv,.xlsx,.xls" onChange={handleFileChange} />
          <Upload className="w-16 h-16 text-tertiary mx-auto mb-6" />
          <h3 className="text-h3 mb-2">Upload CSV or Excel</h3>
          <p className="text-secondary">Click to browse your files</p>
        </div>
      )}

      {step === 2 && (
        <div className="card p-10">
          <h3 className="text-h3 mb-6">Select Sheets</h3>
          <div className="grid grid-cols-2 gap-4 mb-10">
            {sheets.map(name => (
              <button key={name} onClick={() => setSelectedSheets(prev => prev.includes(name) ? prev.filter(n => n !== name) : [...prev, name])}
                className={`p-4 rounded-xl border-2 text-left ${selectedSheets.includes(name) ? 'border-accent-glow bg-surface-raised' : 'border-subtle'}`}>
                {name}
              </button>
            ))}
          </div>
          <button onClick={handleSheetSelection} className="btn-primary w-full py-4">Analyze Selection</button>
        </div>
      )}

      {step === 3 && (
        <div className="space-y-8">
          {loading ? (
            <div className="card p-20 text-center animate-pulse">
              <RefreshCcw className="w-12 h-12 text-accent-glow animate-spin mx-auto mb-6" />
              <div className="text-h3">AI is verifying data...</div>
            </div>
          ) : (
            <>
              {importData.map((sheet, idx) => (
                <div key={idx} className={`card p-8 border-l-8 ${sheet.status === 'no-date' ? 'border-l-danger bg-danger/5' : 'border-l-success bg-surface'}`}>
                  <div className="flex flex-col lg:flex-row gap-10">
                    {/* Left: Metadata & Date Select */}
                    <div className="lg:w-1/3">
                      <div className="flex items-center gap-3 mb-6">
                        <FileText className="w-6 h-6 text-accent-glow" />
                        <h3 className="text-h3 truncate">{sheet.sheetName}</h3>
                      </div>

                      <div className="space-y-6">
                        <div>
                          <label className="text-label text-accent-glow block mb-2 font-bold tracking-wider">WHICH DATE WAS THIS SESSION?</label>
                          <div className="flex gap-2">
                            <input 
                              type="date" 
                              value={sheet.sessionInfo.date || ''} 
                              onChange={(e) => updateSheetInfo(idx, 'date', e.target.value)}
                              className={`input-field text-body-lg py-4 px-6 border-2 border-accent-glow/30 bg-surface-raised focus:border-accent-glow focus:ring-4 focus:ring-accent-glow/20 transition-all ${sheet.status === 'no-date' ? 'border-danger-fg ring-2 ring-danger/20' : ''}`} 
                            />
                            <button 
                              onClick={() => updateSheetInfo(idx, 'date', new Date().toISOString().split('T')[0])} 
                              className="btn-primary px-4 bg-accent-glow/10 hover:bg-accent-glow/20 border-accent-glow/50 text-accent-glow" 
                              title="Set to Today"
                            >
                              Today
                            </button>
                          </div>
                          {sheet.status === 'no-date' && <p className="text-danger-fg text-micro mt-2 font-bold flex items-center gap-1 animate-pulse"><AlertCircle className="w-3 h-3"/> Date required to sync this sheet</p>}
                        </div>

                        <div>
                          <label className="text-label text-tertiary block mb-2 font-bold">SESSION TOPIC / NAME</label>
                          <div className="relative">
                            <input 
                              type="text" 
                              value={sheet.sessionInfo.topic || ''} 
                              onChange={(e) => updateSheetInfo(idx, 'topic', e.target.value)}
                              className="input-field pl-12 py-4 bg-surface-raised border-subtle focus:border-accent-glow transition-all" 
                              placeholder="e.g. Introduction to React (Section A)" 
                            />
                            <Edit3 className="w-5 h-5 absolute left-4 top-1/2 -translate-y-1/2 text-accent-glow" />
                          </div>
                        </div>
                      </div>
                    </div>

                    {/* Right: Smart Preview */}
                    <div className="flex-1">
                      <div className="text-label text-tertiary mb-4 flex items-center justify-between">
                        <span>DATA PREVIEW (IS THIS CORRECT?)</span>
                        <span className="text-accent-glow font-bold">{sheet.data.length} Records</span>
                      </div>
                      
                      <div className="bg-surface-inset rounded-2xl p-6 border border-subtle">
                        <table className="w-full text-body-sm">
                          <thead>
                            <tr className="text-tertiary border-b border-subtle">
                              <th className="pb-3 font-medium"><User className="w-4 h-4 inline mr-2"/>Student</th>
                              <th className="pb-3 font-medium">USN</th>
                              <th className="pb-3 font-medium">Status</th>
                            </tr>
                          </thead>
                          <tbody className="divide-y divide-subtle/30">
                            {sheet.data.slice(0, 3).map((row, ri) => (
                              <tr key={ri}>
                                <td className="py-4 font-medium text-primary">{row[sheet.mapping.name] || 'Unknown'}</td>
                                <td className="py-4 text-secondary font-mono">{row[sheet.mapping.usn] || 'N/A'}</td>
                                <td className="py-4">
                                  {String(row[sheet.mapping.status]).toLowerCase().includes('p') || String(row[sheet.mapping.status]) === '1' ? (
                                    <span className="text-success-fg flex items-center gap-1 font-bold"><Check className="w-4 h-4"/> Present</span>
                                  ) : (
                                    <span className="text-danger-fg flex items-center gap-1 font-bold"><X className="w-4 h-4"/> Absent</span>
                                  )}
                                </td>
                              </tr>
                            ))}
                          </tbody>
                        </table>
                        {sheet.data.length > 3 && <div className="text-center mt-4 text-tertiary text-micro">+ {sheet.data.length - 3} more students</div>}
                      </div>
                    </div>
                  </div>
                </div>
              ))}

              <div className="flex gap-4 pt-10">
                <button onClick={() => setStep(1)} className="btn-secondary px-10">Cancel</button>
                <button onClick={finalizeImport} disabled={importData.some(s => s.status === 'no-date')}
                  className="btn-primary flex-1 py-5 text-h3 shadow-xl shadow-accent-glow/20">
                  Import Valid Sessions
                </button>
              </div>
            </>
          )}
        </div>
      )}

      {step === 4 && (
        <div className="card p-20 text-center">
          <div className="w-24 h-24 bg-success/20 rounded-full flex items-center justify-center mx-auto mb-8">
            <CheckCircle2 className="w-16 h-16 text-success" />
          </div>
          <h2 className="text-display-sm mb-4">Sync Successful!</h2>
          <p className="text-secondary text-body-lg mb-10">Attendance data has been merged into the student database.</p>
          <button onClick={() => window.location.href = '/dashboard'} className="btn-primary px-16 py-4">Back to Dashboard</button>
        </div>
      )}
    </div>
  );
}
