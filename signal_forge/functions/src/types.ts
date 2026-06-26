export interface Signal {
    id: string;
    type: 'url' | 'text' | 'screenshot' | 'voice' | 'mixed';
    source?: string;
    url?: string;
    raw_text?: string;
    storage_paths?: string[];
    ai_summary?: string;
    ai_topics?: string[];
    ai_relevance_score?: number;
    createdAt: FirebaseFirestore.Timestamp;
    status: 'new' | 'used' | 'archived';
    userId: string;
}

export interface Session {
    id: string;
    createdAt: FirebaseFirestore.Timestamp;
    topic_focus: string;
    primary_question: string;
    followup_question?: string;
    question_audio_path?: string;
    answer_audio_path?: string;
    transcript?: string;
    linked_signal_ids: string[];
    outputs_draft_id?: string;
    userId: string;
}

export interface Draft {
    id: string;
    createdAt: FirebaseFirestore.Timestamp;
    thesis: string;
    quote: string;
    hooks: string[];
    x_draft: string;
    linkedin_draft: string;
    alt_angles: string[];
    pillar: string;
    suggested_post_time: string;
    status: 'drafted' | 'edited' | 'published';
    published_link?: string;
    userId: string;
}

export interface MemoryLong {
    id: string;
    type: 'belief' | 'rule' | 'theme' | 'quote';
    text: string;
    tags: string[];
    repetition_count: number;
    weight: number;
    lastSeenAt: FirebaseFirestore.Timestamp;
    userId: string;
}

export interface MemoryWorking {
    id: string;
    short_summary: string;
    tags: string[];
    createdAt: FirebaseFirestore.Timestamp;
    userId: string;
}

export interface VoiceProfile {
    pillars: string[];
    tone_rules: string[];
    banned_phrases: string[];
    sample_posts: string[];
    preferred_platforms: string[];
    posting_schedule: string;
}
