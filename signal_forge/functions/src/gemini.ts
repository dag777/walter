import { VertexAI, GenerativeModel } from '@google-cloud/vertexai';

const project = process.env.GCLOUD_PROJECT || 'signal-forge';
const location = 'us-central1';

const vertexAI = new VertexAI({ project: project, location: location });
const model = vertexAI.getGenerativeModel({ model: 'gemini-1.5-flash' });

export async function generateJSON(prompt: string, schema?: any): Promise<any> {
    const result = await model.generateContent(prompt);
    const response = result.response;
    const text = response.candidates?.[0].content.parts[0].text;

    if (!text) {
        throw new Error('No response from Gemini');
    }

    // Clean up markdown code blocks if present
    const cleanedText = text.replace(/```json\n|\n```/g, '').trim();

    try {
        return JSON.parse(cleanedText);
    } catch (e) {
        console.error('Failed to parse JSON:', text);
        throw new Error('Invalid JSON response from Gemini');
    }
}

export async function summarizeSignal(content: string): Promise<{ summary: string; topics: string[]; score: number }> {
    const prompt = `
    Analyze the following content and provide a summary, list of topics, and a relevance score (0-100) for a social media post.
    
    Content: "${content}"
    
    Output JSON format:
    {
      "summary": "One sentence summary",
      "topics": ["topic1", "topic2"],
      "score": 85
    }
  `;

    return generateJSON(prompt);
}

export async function generateQuestion(topic: string, context: string): Promise<{ question_text: string; archetype: string; novelty_reason: string }> {
    const prompt = `
    Generate a deep, specific interview question about "${topic}" based on the following context:
    ${context}
    
    Use one of these archetypes:
    1) Contrarian extraction: “What do most people get wrong about X?”
    2) Tradeoff reveal: “What did choosing this force you to give up?”
    3) Rule formation: “What rule do you follow now that you didn’t before?”
    4) Reality check: “What’s harder than people admit?”
    5) Decision moment: “What decision changed the direction more than expected?”
    6) Compression: “Say the point in one sentence.”
    
    Constraints:
    - Max 14 words
    - No "how do you feel"
    - Answerable in < 60s
    
    Output JSON format:
    {
      "question_text": "The question?",
      "archetype": "The archetype used",
      "novelty_reason": "Why this is a good question"
    }
  `;

    return generateJSON(prompt);
}

export async function generateDrafts(transcript: string, topic: string): Promise<any> {
    const prompt = `
      Based on the following transcript about "${topic}", generate social media drafts.
      
      Transcript: "${transcript}"
      
      Output JSON format:
      {
        "thesis": "One sentence thesis",
        "quote": "Best quote from transcript",
        "hooks": ["Hook 1", "Hook 2", "Hook 3"],
        "x_draft": "Draft for X (Twitter), 5-8 lines",
        "linkedin_draft": "Draft for LinkedIn, structured",
        "alt_angles": ["Angle 1", "Angle 2"],
        "pillar": "Suggested content pillar",
        "suggested_post_time": "Best time to post"
      }
    `;

    return generateJSON(prompt);
}
