import { GoogleGenerativeAI } from "@google/generative-ai";

const apiKey = import.meta.env.VITE_GEMINI_API_KEY;
const genAI = apiKey ? new GoogleGenerativeAI(apiKey) : null;

export const geminiService = {
  async processCSVMapping(headers, sampleRow, fileMetadata) {
    if (!genAI) {
      console.warn("Gemini API key missing. Using fallback mapping.");
      return this.fallbackMapping(headers);
    }

    try {
      const model = genAI.getGenerativeModel({ model: "gemini-1.5-flash" });
      const prompt = `
        You are a data engineer for "ForgeTrack". I have a spreadsheet file with headers: [${headers.join(", ")}].
        Sample row: ${JSON.stringify(sampleRow)}.
        File metadata (filename/sheet): ${JSON.stringify(fileMetadata)}.
        
        Task 1: Map headers to: "name" (Student Name), "usn" (USN/Roll Number), "status" (Attendance Status).
        Task 2: Identify the "sessionDate" (YYYY-MM-DD) and "topic" if mentioned in headers or file metadata.
        
        Return ONLY a JSON object:
        {
          "mapping": {"name": "header", "usn": "header", "status": "header"},
          "sessionInfo": {"date": "YYYY-MM-DD or null", "topic": "string or null"}
        }
      `;

      const result = await model.generateContent(prompt);
      const response = await result.response;
      const text = response.text();
      const jsonMatch = text.match(/\{.*\}/s);
      return jsonMatch ? JSON.parse(jsonMatch[0]) : { mapping: this.fallbackMapping(headers), sessionInfo: null };
    } catch (error) {
      console.error("Gemini mapping failed:", error);
      return { mapping: this.fallbackMapping(headers), sessionInfo: null };
    }
  },

  async suggestDates(usualDays, count, startDate) {
    if (!genAI) return [];
    try {
      const model = genAI.getGenerativeModel({ model: "gemini-1.5-flash" });
      const prompt = `
        A teacher has ${count} attendance sheets without dates. 
        Classes are usually held on: ${usualDays}. 
        The program roughly started around: ${startDate || 'Last month'}.
        
        Suggest the most likely ${count} dates (YYYY-MM-DD) for these sessions, skipping weekends unless specified.
        Return ONLY a JSON array of strings.
      `;
      const result = await model.generateContent(prompt);
      const text = (await result.response).text();
      const jsonMatch = text.match(/\[.*\]/s);
      return jsonMatch ? JSON.parse(jsonMatch[0]) : [];
    } catch (error) {
      return [];
    }
  },

  fallbackMapping(headers) {
    const mapping = {};
    headers.forEach(h => {
      const low = h.toLowerCase();
      if (low.includes('name')) mapping.name = h;
      if (low.includes('usn') || low.includes('roll')) mapping.usn = h;
      if (low.includes('status') || low.includes('attendance') || low.includes('present')) mapping.status = h;
    });
    return { 
      mapping: {
        name: mapping.name || headers[0],
        usn: mapping.usn || headers[1],
        status: mapping.status || headers[2]
      }, 
      sessionInfo: { date: null, topic: null } 
    };
  }
};
