import * as functions from 'firebase-functions';
import * as admin from 'firebase-admin';
import * as gemini from './gemini';
import { TextToSpeechClient } from '@google-cloud/text-to-speech';
import { SpeechClient } from '@google-cloud/speech';

admin.initializeApp();
const db = admin.firestore();
const storage = admin.storage();

const ttsClient = new TextToSpeechClient();
const speechClient = new SpeechClient();

export const ingestSignal = functions.https.onCall(async (data, context) => {
    if (!context.auth) {
        throw new functions.https.HttpsError('unauthenticated', 'User must be logged in');
    }

    const { type, raw_text, url, source } = data;
    const userId = context.auth.uid;

    try {
        const analysis = await gemini.summarizeSignal(raw_text || url || 'Image content'); // TODO: Handle image/audio content extraction

        const signalData = {
            type,
            raw_text,
            url,
            source,
            ai_summary: analysis.summary,
            ai_topics: analysis.topics,
            ai_relevance_score: analysis.score,
            createdAt: admin.firestore.FieldValue.serverTimestamp(),
            status: 'new',
            userId
        };

        const docRef = await db.collection(`users/${userId}/signals`).add(signalData);

        return { id: docRef.id, ...analysis };
    } catch (error) {
        console.error('Error ingesting signal:', error);
        throw new functions.https.HttpsError('internal', 'Failed to ingest signal');
    }
});

export const selectTopicFocus = functions.https.onCall(async (data, context) => {
    if (!context.auth) {
        throw new functions.https.HttpsError('unauthenticated', 'User must be logged in');
    }
    const userId = context.auth.uid;

    // logic to select topic from signals and memory
    // For MVP, just pick the latest unused signal
    const signalsSnapshot = await db.collection(`users/${userId}/signals`)
        .where('status', '==', 'new')
        .orderBy('createdAt', 'desc')
        .limit(1)
        .get();

    if (signalsSnapshot.empty) {
        return { topic_focus: 'General Reflection', related_signal_ids: [] };
    }

    const signal = signalsSnapshot.docs[0].data();
    return {
        topic_focus: signal.ai_summary,
        related_signal_ids: [signalsSnapshot.docs[0].id]
    };
});

export const generateInterviewQuestion = functions.https.onCall(async (data, context) => {
    if (!context.auth) {
        throw new functions.https.HttpsError('unauthenticated', 'User must be logged in');
    }
    const { topic_focus } = data;

    try {
        const questionData = await gemini.generateQuestion(topic_focus, "User context here"); // TODO: Fetch user context/memory
        return questionData;
    } catch (error) {
        console.error('Error generating question:', error);
        throw new functions.https.HttpsError('internal', 'Failed to generate question');
    }
});

export const ttsQuestion = functions.https.onCall(async (data, context) => {
    if (!context.auth) {
        throw new functions.https.HttpsError('unauthenticated', 'User must be logged in');
    }
    const { question_text } = data;
    const userId = context.auth.uid;

    try {
        const [response] = await ttsClient.synthesizeSpeech({
            input: { text: question_text },
            voice: { languageCode: 'en-US', ssmlGender: 'NEUTRAL' },
            audioConfig: { audioEncoding: 'MP3' },
        });

        const buffer = Buffer.from(response.audioContent as Uint8Array);
        const filename = `questions/${userId}/${Date.now()}.mp3`;
        const file = storage.bucket().file(filename);

        await file.save(buffer, {
            metadata: { contentType: 'audio/mp3' }
        });

        const [url] = await file.getSignedUrl({
            action: 'read',
            expires: '03-01-2500'
        });

        return { audio_path: url }; // Or return path and let client fetch URL
    } catch (error) {
        console.error('Error TTS:', error);
        throw new functions.https.HttpsError('internal', 'Failed to generate speech');
    }
});

export const transcribeAnswer = functions.https.onCall(async (data, context) => {
    if (!context.auth) {
        throw new functions.https.HttpsError('unauthenticated', 'User must be logged in');
    }
    // This assumes the client uploads the file to storage first and passes the gs:// path
    // Or we can accept base64 audio. For larger files, GCS path is better.
    const { gcs_uri } = data;

    try {
        const [response] = await speechClient.recognize({
            config: {
                encoding: 'LINEAR16', // Or MP3/OGG depending on client recording
                sampleRateHertz: 16000,
                languageCode: 'en-US',
            },
            audio: {
                uri: gcs_uri,
            },
        });

        const transcript = response.results
            ?.map(result => result.alternatives?.[0].transcript)
            .join('\n');

        return { transcript };
    } catch (error) {
        console.error('Error transcribing:', error);
        throw new functions.https.HttpsError('internal', 'Failed to transcribe');
    }
});

export const extractOutputs = functions.https.onCall(async (data, context) => {
    if (!context.auth) {
        throw new functions.https.HttpsError('unauthenticated', 'User must be logged in');
    }
    const { transcript, topic_focus } = data;

    try {
        const outputs = await gemini.generateDrafts(transcript, topic_focus);
        return outputs;
    } catch (error) {
        console.error('Error extracting outputs:', error);
        throw new functions.https.HttpsError('internal', 'Failed to extract outputs');
    }
});

export const updateMemory = functions.https.onCall(async (data, context) => {
    // Placeholder for memory update logic
    return { success: true };
});
