export default function DevTokens() {
  return (
    <div className="p-8">
      <h1 className="text-display-lg mb-8">Design Tokens Test</h1>
      
      <div className="card max-w-md">
        <p className="text-label text-tertiary mb-2">LIVE COMPONENT</p>
        <h3 className="text-h2 mb-4">Sample Card</h3>
        
        <input 
          className="input w-full mb-4" 
          placeholder="Enter some text here..." 
        />
        
        <div className="flex gap-4 items-center">
          <button className="btn-primary">Primary Action</button>
          
          <span className="pill pill-success">
            Success Pill
          </span>
          <span className="pill pill-danger">
            Danger Pill
          </span>
        </div>
      </div>
    </div>
  );
}
