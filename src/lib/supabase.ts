import { createClient, type SupabaseClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.PUBLIC_SUPABASE_URL || '';
const supabaseAnonKey = import.meta.env.PUBLIC_SUPABASE_ANON_KEY || '';

export const isSupabaseConfigured = Boolean(supabaseUrl && supabaseAnonKey);

export const supabase: SupabaseClient | null = isSupabaseConfigured
  ? createClient(supabaseUrl, supabaseAnonKey)
  : null;

// ============================================================
// FALLBACK DATA (Ensures site never renders blank)
// ============================================================
export const defaultSiteSettings = {
  site_name: 'Dr. Pramod Kumar',
  site_tagline: 'Educator & Mentor',
  hero_pill: "National Teachers' Award 2025 • President of India",
  hero_title_line1: 'Unlocking Potential,',
  hero_title_highlight: 'Changing Lives.',
  hero_subtitle:
    'Senior Master & Head of Department, Life Science at Sainik School Nalanda (Ministry of Defence, Govt. of India). With over 28+ years of inspiring scientific minds and mentoring 2.5 Lakh+ educators across India.',
  hero_image_url:
    'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjvoFHRj29vO2fQq6KMHHDpeLlL-InpJu7i2iMAkx-VUSw9vepjpeK3FxVrVtGIORUrFB3dQ3O03goEgj5f2QkugOtA0XXT0dbxohssJsvECRdBbidEVOnX0FTIKYNwAm_Jvr-Ybiv8Ah0mZ8N63-ZvhuOMrHeFRHVAFvzttofqYOqomlVXcEHDysy0VQE/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.22.jpeg',
  hero_portrait_title: 'Dr. Pramod Kumar',
  hero_portrait_subtitle: "National Teachers' Awardee 2025 • Govt. of India",
  hero_portrait_org: 'Senior Master, Sainik School Nalanda',
  hero_cred_1: 'Ph.D. & Double Gold Medalist',
  hero_cred_2: '168+ Cadets into NDA',
  hero_cred_3: 'CBSE & NCERT Master Trainer',
  hero_badge_years: '28+',
  hero_badge_years_label: 'Years of Dedication',
  hero_badge_nda: '168+ Cadets into NDA',

  about_heading: 'A Legacy of Educational Excellence',
  about_summary:
    "For over 28 years, Dr. Pramod Kumar has been shaping India's future — one student, one teacher, one institution at a time.",
  about_stat1_value: '2.5L+',
  about_stat1_label: 'Teachers Trained',
  about_stat2_value: '168+',
  about_stat2_label: 'NDA Cadets',
  about_paragraphs: [
    'Dr. Pramod Kumar is a distinguished educator, counsellor, and administrator serving as Senior Master (Training) & Head of Department, Life Science at Sainik School Nalanda under the Ministry of Defence, Government of India.',
    'An alumnus of B.R.A. Bihar University with a Gold Medal in M.Sc. Zoology and M.A. Education, he holds a Ph.D. in both Zoology and Educational Psychology. His pioneering work bridges the gap between scientific pedagogy and student wellbeing.',
    "A recipient of the prestigious National Teachers' Award 2025 conferred by the Hon'ble President of India, Dr. Kumar has trained over 2.5 lakh teachers nationwide through CBSE's Capacity Building Programmes, and represents India at international education forums including UNESCO's Global Inclusive Schools Forum in Paris (2024).",
  ],
  about_highlights: [
    'Senior Master (Training) & HOD, Life Science — Sainik School Nalanda',
    'Mentored 168+ Cadets into NDA & Armed Forces',
    'Ph.D. in Zoology & Educational Psychology',
    'CBSE & NCERT Certified Counsellor (MANODARPAN)',
    'Regional Mentor of Change — NITI Aayog, Atal Innovation Mission',
    'Secretary, Vigyan Bharti Bihar',
  ],

  timeline_badge: '28+ Years Journey • 1996 — 2025',
  timeline_heading: 'A Chronicle of Educational Leadership',
  timeline_subtitle:
    'Key milestones reflecting dedication to the cadets of Sainik School Nalanda, national curriculum reform, and thousands of educators across India.',

  awards_heading: 'Honours & Recognition',
  awards_subtitle:
    'A journey marked by national honours, institutional trust, and the quiet satisfaction of transforming lives.',

  pillars_heading: 'Inspiring Change Across Indian Education',
  pillars_subtitle:
    "Four pillars on which Dr. Kumar's lifelong mission stands — each one transforming lives and building a scientifically vibrant India.",

  research_heading: '14 Papers. One Mission.',
  research_subtitle:
    'Published in peer-reviewed journals with ISSN numbers — spanning Environmental Ecology, Educational Psychology, ICT in Education, and Adolescent Behaviour.',
  research_modules: ['Life Skills', 'Stress Management', 'Social & Emotional Learning'],

  video_label: 'Citation Film',
  video_heading: 'Unlocking Potential & Changing Lives',
  video_subtitle:
    "A glimpse into the milestones, laboratory innovations, and national impact — featuring the official citation for the National Teachers' Award 2025.",
  video_youtube_url: 'https://www.youtube.com/embed/69-s2TAj-L8',
  video_badge_year: '2025',
  video_badge_label: 'National Award',

  contact_email: 'dkpramodkumar@gmail.com',
  contact_email_note: 'For academic collaborations & speaking',
  contact_phone: '+91 99737 15354',
  contact_phone_note: 'Available 9 AM - 6 PM IST',
  contact_office: 'Sainik School Nalanda',
  contact_address: 'Village Nanand, PO Pawapuri, Bihar - 803115',
  contact_map_url: 'https://maps.google.com/?q=Sainik+School+Nalanda',
  footer_bio:
    'Senior Master (Training) & HOD, Life Science at Sainik School Nalanda, Ministry of Defence, Government of India.',
  footer_badge: 'National Awardee 2025',
};

export const defaultStats = [
  { id: 1, display_text: 'National', number_val: null, suffix: '', label: "Teachers' Award Winner", sublabel: '2025 - Govt. of India' },
  { id: 2, display_text: null, number_val: 2.5, suffix: ' Lakh+', label: 'Educators Trained', sublabel: 'Across India' },
  { id: 3, display_text: null, number_val: 28, suffix: '+', label: 'Years of Legacy', sublabel: 'Teaching & Mentoring' },
  { id: 4, display_text: null, number_val: 14, suffix: '', label: 'Research Papers', sublabel: 'In ISSN Journals' },
];

export const defaultTimeline = [
  { id: 1, year: '2025', title: "National Teachers' Award 2025", org: 'Ministry of Education, Govt. of India', badge: 'Presidential Honor', description: "Conferred by Hon'ble President of India Smt. Droupadi Murmu at Vigyan Bhawan, New Delhi — in recognition of 28+ years of transformative pedagogy and nation building.", featured: true },
  { id: 2, year: '2024', title: '2.5 Lakh+ Teachers Mentored & MANODARPAN', org: 'NCERT & CBSE Counsellor Initiative', badge: 'National Impact', description: 'Led nationwide educator capacity building programs on NEP 2020 guidelines, student psychosocial health, and experiential science lab pedagogy.', featured: false },
  { id: 3, year: '2022', title: 'Regional Mentor of Change', org: 'NITI Aayog, Atal Innovation Mission', badge: 'Innovation', description: 'Empowering ATL tinkering labs across Bihar and eastern India to cultivate scientific inquiry, design thinking, and grassroot innovation.', featured: false },
  { id: 4, year: '2020', title: "CBSE National Teachers' Award & GOC Commendation", org: 'CBSE & GOC J&B Sub Area', badge: 'Dual Recognition', description: 'Celebrated for academic excellence, biology curriculum development, and outstanding contribution to military training institution standards.', featured: true },
  { id: 5, year: '2015', title: 'Certificate for Innovative Teaching', org: 'Union HRD Minister Smt. Smriti Zubin Irani', badge: 'Ministry Recognition', description: 'Commended for pioneering participatory biology teaching methods and digital classroom integration.', featured: false },
  { id: 6, year: '2003 - Present', title: 'Senior Master & HOD, Life Science', org: 'Sainik School Nalanda (Ministry of Defence)', badge: 'Armed Forces Legacy', description: 'Mentored over 168+ cadets into the National Defence Academy (NDA) and Armed Forces, while steering academic leadership as Senior Master (Training).', featured: true },
  { id: 7, year: '1996', title: 'Academic Foundation & Double Gold Medalist', org: 'Zoological & Educational Research', badge: 'Scholarship', description: 'Gold Medalist in M.Sc. & M.A., followed by Ph.D. in Environmental Ecology & Adolescent Educational Psychology.', featured: false },
];

export const defaultAwards = [
  { id: 1, year: '2025', title: "National Teachers' Award", org: 'Ministry of Education, Govt. of India', detail: "Conferred by Hon'ble President Smt. Droupadi Murmu", featured: true },
  { id: 2, year: '2020', title: "CBSE National Teachers' Award", org: 'CBSE, Ministry of Education', detail: 'For excellence in teaching & counselling', featured: true },
  { id: 3, year: '2020', title: 'GOC Commendation', org: 'GOC J&B Sub Area', detail: 'For exceptional academic & counselling excellence', featured: false },
  { id: 4, year: '2022', title: 'Best Teacher Award', org: 'Nalanda Sahodaya Cluster, CBSE RO Patna', detail: 'Recognized for innovative teaching practices', featured: false },
  { id: 5, year: '2015', title: 'Certificate for Innovative Teaching', org: 'Union Minister Smt. Smriti Zubin Irani', detail: 'For pioneering classroom innovations', featured: false },
  { id: 6, year: 'Multiple', title: 'Appreciation from Chairman CBSE', org: 'Central Board of Secondary Education', detail: 'For community work across India & abroad', featured: false },
];

export const defaultPillars = [
  { id: 1, tag: 'Mentorship', title: 'For Students', description: 'Driving 100% CBSE board success in Biology and nurturing student mental health through certified psychological counselling.', image_url: 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEi_oqmkBetzIqUnPhicZdo5ldPdWdUOqZMM1Eb-ZiZ6e_baa7w8AVF1GYypR00Izr9CALZiwHTgpc-7sTNZze4IZBkuHtfCTuGjGG5MK_945emy0DqYEXA7VjwKTorHuxKB8nvZT5f5dhmgKEjYfyuRL_g-0RKscv-bWzI-I3z5OOrnRY8TSwcyR3zBWcQ/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.25.jpeg', link_url: '#' },
  { id: 2, tag: 'Training', title: 'For Educators', description: 'Empowering over 2.5 lakh teachers and principals nationwide on NEP 2020 guidelines and modern pedagogy.', image_url: 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEh0qEStekO_-TfmtSBPaB8VpBLvT7HK9XvV2g6nrjmC6MqlQeDtvRB5lKMdUtyxSu3MdBHX1IM1sythF9NhAyv1fQQMZvi7m5H63fBbwgsmE7SSIyhi-FIKBm-FTapOsJPSYKXNUsv4E0ljUvw7UHe62WZB_ml7dAvuEZ_vNpLVu6MrmtzV6quYWpgu23w/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.32.jpeg', link_url: '#' },
  { id: 3, tag: 'Curriculum', title: 'NCERT & CBSE', description: 'Developing foundational laboratory manuals, biology frameworks, and key textbook guidelines for schools across India.', image_url: 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjoTLmnC0OxGmfC6oNebwjjFgQ3Gr7f4Eh2_GIDXjUZIRlDSeHMrhR1-jNsSzVSnew6dtoxeALUvndyV-P1-LaFXxnl80gtQOTrzPUA7Ptw0Xfrho7xtpN5tGassbKjjGAVRNbpoBonzWufzWyuZax7CejvykQ6VcI6TzRmDYNIk85JUU6cRw1TTyuQ-jo/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.30%20%281%29.jpeg', link_url: '#' },
  { id: 4, tag: 'Leadership', title: 'Sainik School', description: 'Leading academic administration and holistic excellence as Senior Master (Training) at Sainik School Nalanda.', image_url: 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhfI3d5Cj1z042ZSQiFS8hr_jSVIZrya6lIsxIK1nj1Tu_KKBs0mQKbaQAipQrPwGBILX4qQwGZh-MdEpXrye3Q8fmvrbPZgCt4ACOS_LAcPHMRxlDhcp3pXAE76V7KelD0TTdn6TrG8_dZo_DiDS8NdIWk11n5nVSPbNL8P68IttknGBTRJYF-XApwdXU/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.30.jpeg', link_url: '#' },
];

export const defaultPublications = [
  { id: 1, title: 'Birth order and academic performance', journal: 'International Journal of Education for the Future', issn: '2394-9902', year: '2019', category: 'psychology', link_url: '' },
  { id: 2, title: 'Management techniques of aquaculture and harvesting in context of carrying capacity of fresh water ponds', journal: 'Uttar Pradesh Journal of Zoology', issn: '0256-971X', year: '2018', category: 'ecology', link_url: '' },
  { id: 3, title: 'Studies of distribution in time and space of the periphyton on ponds of Nalanda (Bihar)', journal: 'Uttar Pradesh Journal of Zoology', issn: '0256-971X', year: '2017', category: 'ecology', link_url: '' },
  { id: 4, title: 'Planktonic primary productivity of fresh water ponds in Tirhut region (North Bihar)', journal: 'Uttar Pradesh Journal of Zoology', issn: '0256-971X', year: '2017', category: 'ecology', link_url: '' },
  { id: 5, title: 'Study of some aspects of ecology of certain fish ponds in relation to seasonal variation in Physico-chemical characters', journal: 'Uttar Pradesh Journal of Zoology', issn: '0256-971X', year: '2016', category: 'ecology', link_url: '' },
  { id: 6, title: 'Studies on the seasonal variation in Macrophytic Population and its impact on Fish production in the ponds of South Bihar', journal: 'Aegaeum Journal', issn: '0776-3808', year: '2020', category: 'ecology', link_url: '' },
  { id: 7, title: 'A study on relation between Need for Achievement and Sibling distance in Adolescent Learners', journal: 'Aegaeum Journal', issn: '0776-3808', year: '2020', category: 'psychology', link_url: '' },
  { id: 8, title: 'A study on significant variation in Need of Affiliation with Sibling-distance in Adolescents', journal: 'Aegaeum Journal', issn: '0776-3808', year: '2020', category: 'psychology', link_url: '' },
  { id: 9, title: 'A study on usefulness of ICT for Teachers and Students in teaching Science subjects at the school level', journal: 'Aegaeum Journal', issn: '0776-3808', year: '2021', category: 'ict', link_url: '' },
  { id: 10, title: 'Study on relation between Birth Order and Personality', journal: 'Aegaeum Journal', issn: '0776-3808', year: '2021', category: 'psychology', link_url: '' },
  { id: 11, title: 'Science and technology as a tool for promoting peace', journal: 'Proceedings of Intl. Conference on Holistic Development', issn: '978-93-9235-718-5', year: '2022', category: 'other', link_url: '' },
  { id: 12, title: 'A study of usefulness of ICT for teachers and students in teaching-learning process of science subject', journal: 'Aegaeum Journal', issn: '0776-3808', year: '2021', category: 'ict', link_url: '' },
  { id: 13, title: 'Use of bio-fertilizers maintains the nutritional value of crop', journal: 'E-journal of VB University, Hazaribagh', issn: 'Refereed', year: '2020', category: 'ecology', link_url: '' },
  { id: 14, title: 'ICT as important tool for teachers undergoing training in Training Colleges of India', journal: 'Proceedings of Intl. Conference', issn: '978-93-9235-718-5', year: '2022', category: 'ict', link_url: '' },
];

export const defaultGalleryPhotos = [
  { id: 1, title: "National Teachers' Award 2025 Felicitation", category: 'Awards', date: 'September 2025', description: "Conferred by Hon'ble President of India Smt. Droupadi Murmu at Vigyan Bhawan, New Delhi.", image_url: 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjvoFHRj29vO2fQq6KMHHDpeLlL-InpJu7i2iMAkx-VUSw9vepjpeK3FxVrVtGIORUrFB3dQ3O03goEgj5f2QkugOtA0XXT0dbxohssJsvECRdBbidEVOnX0FTIKYNwAm_Jvr-Ybiv8Ah0mZ8N63-ZvhuOMrHeFRHVAFvzttofqYOqomlVXcEHDysy0VQE/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.22.jpeg' },
  { id: 2, title: 'Mentoring Cadets at Sainik School Nalanda', category: 'Sainik School', date: '2024', description: 'Guiding future NDA officers in biological sciences and discipline.', image_url: 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEi_oqmkBetzIqUnPhicZdo5ldPdWdUOqZMM1Eb-ZiZ6e_baa7w8AVF1GYypR00Izr9CALZiwHTgpc-7sTNZze4IZBkuHtfCTuGjGG5MK_945emy0DqYEXA7VjwKTorHuxKB8nvZT5f5dhmgKEjYfyuRL_g-0RKscv-bWzI-I3z5OOrnRY8TSwcyR3zBWcQ/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.25.jpeg' },
  { id: 3, title: 'National Educator Capacity Building Workshop', category: 'Training', date: '2024', description: 'Master training session on NEP 2020 pedagogy for principals and senior faculty.', image_url: 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEh0qEStekO_-TfmtSBPaB8VpBLvT7HK9XvV2g6nrjmC6MqlQeDtvRB5lKMdUtyxSu3MdBHX1IM1sythF9NhAyv1fQQMZvi7m5H63fBbwgsmE7SSIyhi-FIKBm-FTapOsJPSYKXNUsv4E0ljUvw7UHe62WZB_ml7dAvuEZ_vNpLVu6MrmtzV6quYWpgu23w/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.32.jpeg' },
  { id: 4, title: 'NCERT & CBSE Curriculum Development Committee', category: 'Curriculum', date: '2023', description: 'Framing laboratory manuals and innovative teaching techniques for secondary schools.', image_url: 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjoTLmnC0OxGmfC6oNebwjjFgQ3Gr7f4Eh2_GIDXjUZIRlDSeHMrhR1-jNsSzVSnew6dtoxeALUvndyV-P1-LaFXxnl80gtQOTrzPUA7Ptw0Xfrho7xtpN5tGassbKjjGAVRNbpoBonzWufzWyuZax7CejvykQ6VcI6TzRmDYNIk85JUU6cRw1TTyuQ-jo/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.30%20%281%29.jpeg' },
  { id: 5, title: 'Senior Master Academic Administration', category: 'Leadership', date: '2024', description: 'Leading administrative planning and student welfare at Sainik School Nalanda.', image_url: 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhfI3d5Cj1z042ZSQiFS8hr_jSVIZrya6lIsxIK1nj1Tu_KKBs0mQKbaQAipQrPwGBILX4qQwGZh-MdEpXrye3Q8fmvrbPZgCt4ACOS_LAcPHMRxlDhcp3pXAE76V7KelD0TTdn6TrG8_dZo_DiDS8NdIWk11n5nVSPbNL8P68IttknGBTRJYF-XApwdXU/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.30.jpeg' },
];

export const defaultBlogPosts = [
  { id: 1, title: 'राष्ट्रीय शिक्षा नीति 2020 और वैज्ञानिक दृष्टिकोण का विकास', language: 'Hindi', category: 'NEP 2020', excerpt: 'कक्षा कक्ष में केवल पाठ्यपुस्तक तक सीमित न रहकर विद्यार्थियों में जिज्ञासा और वैज्ञानिक अनुसंधान की प्रवृत्ति जगाना ही नई शिक्षा नीति का मूल उद्देश्य है।', content: 'शिक्षा केवल सूचनाओं का संग्रह नहीं है, बल्कि चरित्र निर्माण और बौद्धिक क्षमता का विस्तार है। राष्ट्रीय शिक्षा नीति (NEP 2020) भारत की शिक्षा व्यवस्था में एक क्रांतिकारी परिवर्तन लेकर आई है। 28 वर्षों के अध्यापन अनुभव से मैंने यह अनुभव किया है कि जब विद्यार्थी स्वयं प्रयोग करके सीखते हैं, तो उनका आत्मविश्वास बहुगुणित हो जाता है।\n\nसैनिक स्कूल नालंदा में हमने जीवन विज्ञान प्रयोगशाला में ऐसे नवाचार किए हैं जिससे छात्र प्रकृति के निकट रहकर जैविक पारिस्थितिकी को समझ सकें। यह दृष्टिकोण उन्हें न केवल बोर्ड परीक्षाओं में 100% सफलता दिलाता है, बल्कि NDA जैसी कठिन परीक्षाओं में भी तार्किक सोच विकसित करता है।', published_at: '2025-09-10', read_time: '4 min read / ४ मिनट' },
  { id: 2, title: 'Nurturing Future Leaders: The Sainik School Paradigm', language: 'English', category: 'Mentorship', excerpt: 'How military discipline combined with compassionate academic mentorship shapes young cadets into visionary leaders for the Armed Forces and society.', content: 'Over nearly three decades of mentoring young cadets at Sainik School Nalanda, one enduring truth has stood out: potential is universal, but mentorship makes it exceptional.\n\nGuiding 168+ cadets into the National Defence Academy (NDA) requires not just rigorous biological sciences coaching, but holistic psychological counseling. Understanding adolescent behavior and channelizing youthful energy towards purposeful national service is the cornerstone of our educational philosophy.', published_at: '2025-08-15', read_time: '5 min read' },
  { id: 3, title: 'विद्यार्थियों में मानसिक स्वास्थ्य और परीक्षा तनाव प्रबंधन', language: 'Hindi', category: 'Counselling', excerpt: 'मनोदर्पण (MANODARPAN) परामर्श पहल के तहत किशोर विद्यार्थियों के तनाव को समझना और उन्हें सकारात्मक दिशा में प्रेरित करने के व्यावहारिक उपाय।', content: 'परीक्षा के समय विद्यार्थियों पर अभिभावकों और समाज की अपेक्षाओं का भारी दबाव होता है। एनसीईआरटी एवं सीबीएसई के काउंसलर के रूप में, मैंने पाया है कि संवादहीनता ही तनाव की सबसे बड़ी जड़ है।\n\nशिक्षकों और माता-पिता को चाहिए कि वे अंकों से अधिक बच्चे के सीखने की प्रक्रिया और उसकी मानसिक प्रसन्नता को प्राथमिकता दें। नियमित खेल, प्राणायाम, और खुले मन से चर्चा बच्चों को मानसिक रूप से सुदृढ़ बनाती है।', published_at: '2025-06-20', read_time: '6 min read / ६ मिनट' },
];

// ============================================================
// DATA FETCHERS (Server-side with automatic fallback)
// ============================================================
async function fetchTable<T>(table: string, orderBy: string, ascending = true, fallback: T[]): Promise<T[]> {
  if (!supabase) return fallback;
  try {
    const { data, error } = await supabase
      .from(table)
      .select('*')
      .order(orderBy, { ascending });
    if (error || !data || data.length === 0) return fallback;
    return data as T[];
  } catch {
    return fallback;
  }
}

export async function getSiteSettings() {
  if (!supabase) return defaultSiteSettings;
  try {
    const { data, error } = await supabase
      .from('site_settings')
      .select('*')
      .eq('id', 1)
      .single();
    if (error || !data) return defaultSiteSettings;
    return {
      ...defaultSiteSettings,
      ...data,
      about_paragraphs: Array.isArray(data.about_paragraphs) && data.about_paragraphs.length > 0
        ? data.about_paragraphs
        : defaultSiteSettings.about_paragraphs,
      about_highlights: Array.isArray(data.about_highlights) && data.about_highlights.length > 0
        ? data.about_highlights
        : defaultSiteSettings.about_highlights,
      research_modules: Array.isArray(data.research_modules) && data.research_modules.length > 0
        ? data.research_modules
        : defaultSiteSettings.research_modules,
    };
  } catch {
    return defaultSiteSettings;
  }
}

export async function getHomePageData() {
  const [settings, stats, timeline, awards, pillars, publications] = await Promise.all([
    getSiteSettings(),
    fetchTable('stats_items', 'sort_order', true, defaultStats),
    fetchTable('timeline_items', 'sort_order', true, defaultTimeline),
    fetchTable('awards', 'sort_order', true, defaultAwards),
    fetchTable('pillars', 'sort_order', true, defaultPillars),
    fetchTable('publications', 'sort_order', true, defaultPublications),
  ]);

  return { settings, stats, timeline, awards, pillars, publications };
}

export async function getPublications() {
  return fetchTable('publications', 'sort_order', true, defaultPublications);
}

export async function getGalleryPhotos() {
  return fetchTable('gallery_photos', 'sort_order', true, defaultGalleryPhotos);
}

export async function getBlogPosts() {
  return fetchTable('blog_posts', 'published_at', false, defaultBlogPosts);
}
