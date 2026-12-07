-- ============================================================
-- Dr. Pramod Kumar Portfolio - Complete Supabase Schema & Seed
-- Run this entire script once in Supabase -> SQL Editor
-- ============================================================

-- 1. Site Settings (Singleton row id = 1)
CREATE TABLE IF NOT EXISTS public.site_settings (
  id INTEGER PRIMARY KEY DEFAULT 1,
  -- Brand & Hero
  site_name TEXT NOT NULL DEFAULT 'Dr. Pramod Kumar',
  site_tagline TEXT NOT NULL DEFAULT 'Educator & Mentor',
  hero_pill TEXT NOT NULL DEFAULT 'National Teachers'' Award 2025 • President of India',
  hero_title_line1 TEXT NOT NULL DEFAULT 'Unlocking Potential,',
  hero_title_highlight TEXT NOT NULL DEFAULT 'Changing Lives.',
  hero_subtitle TEXT NOT NULL DEFAULT 'Senior Master & Head of Department, Life Science at Sainik School Nalanda (Ministry of Defence, Govt. of India). With over 28+ years of inspiring scientific minds and mentoring 2.5 Lakh+ educators across India.',
  hero_image_url TEXT NOT NULL DEFAULT 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjvoFHRj29vO2fQq6KMHHDpeLlL-InpJu7i2iMAkx-VUSw9vepjpeK3FxVrVtGIORUrFB3dQ3O03goEgj5f2QkugOtA0XXT0dbxohssJsvECRdBbidEVOnX0FTIKYNwAm_Jvr-Ybiv8Ah0mZ8N63-ZvhuOMrHeFRHVAFvzttofqYOqomlVXcEHDysy0VQE/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.22.jpeg',
  hero_portrait_title TEXT NOT NULL DEFAULT 'Dr. Pramod Kumar',
  hero_portrait_subtitle TEXT NOT NULL DEFAULT 'National Teachers'' Awardee 2025 • Govt. of India',
  hero_portrait_org TEXT NOT NULL DEFAULT 'Senior Master, Sainik School Nalanda',
  hero_cred_1 TEXT NOT NULL DEFAULT 'Ph.D. & Double Gold Medalist',
  hero_cred_2 TEXT NOT NULL DEFAULT '168+ Cadets into NDA',
  hero_cred_3 TEXT NOT NULL DEFAULT 'CBSE & NCERT Master Trainer',
  hero_badge_years TEXT NOT NULL DEFAULT '28+',
  hero_badge_years_label TEXT NOT NULL DEFAULT 'Years of Dedication',
  hero_badge_nda TEXT NOT NULL DEFAULT '168+ Cadets into NDA',

  -- About Section
  about_heading TEXT NOT NULL DEFAULT 'A Legacy of Educational Excellence',
  about_summary TEXT NOT NULL DEFAULT 'For over 28 years, Dr. Pramod Kumar has been shaping India''s future — one student, one teacher, one institution at a time.',
  about_stat1_value TEXT NOT NULL DEFAULT '2.5L+',
  about_stat1_label TEXT NOT NULL DEFAULT 'Teachers Trained',
  about_stat2_value TEXT NOT NULL DEFAULT '168+',
  about_stat2_label TEXT NOT NULL DEFAULT 'NDA Cadets',
  about_paragraphs JSONB NOT NULL DEFAULT '[]'::jsonb,
  about_highlights JSONB NOT NULL DEFAULT '[]'::jsonb,

  -- Section Headings
  timeline_badge TEXT NOT NULL DEFAULT '28+ Years Journey • 1996 — 2025',
  timeline_heading TEXT NOT NULL DEFAULT 'A Chronicle of Educational Leadership',
  timeline_subtitle TEXT NOT NULL DEFAULT 'Key milestones reflecting dedication to the cadets of Sainik School Nalanda, national curriculum reform, and thousands of educators across India.',

  awards_heading TEXT NOT NULL DEFAULT 'Honours & Recognition',
  awards_subtitle TEXT NOT NULL DEFAULT 'A journey marked by national honours, institutional trust, and the quiet satisfaction of transforming lives.',

  pillars_heading TEXT NOT NULL DEFAULT 'Inspiring Change Across Indian Education',
  pillars_subtitle TEXT NOT NULL DEFAULT 'Four pillars on which Dr. Kumar''s lifelong mission stands — each one transforming lives and building a scientifically vibrant India.',

  research_heading TEXT NOT NULL DEFAULT '14 Papers. One Mission.',
  research_subtitle TEXT NOT NULL DEFAULT 'Published in peer-reviewed journals with ISSN numbers — spanning Environmental Ecology, Educational Psychology, ICT in Education, and Adolescent Behaviour.',
  research_modules JSONB NOT NULL DEFAULT '["Life Skills", "Stress Management", "Social & Emotional Learning"]'::jsonb,

  -- Video Section
  video_label TEXT NOT NULL DEFAULT 'Citation Film',
  video_heading TEXT NOT NULL DEFAULT 'Unlocking Potential & Changing Lives',
  video_subtitle TEXT NOT NULL DEFAULT 'A glimpse into the milestones, laboratory innovations, and national impact — featuring the official citation for the National Teachers'' Award 2025.',
  video_youtube_url TEXT NOT NULL DEFAULT 'https://www.youtube.com/embed/69-s2TAj-L8',
  video_badge_year TEXT NOT NULL DEFAULT '2025',
  video_badge_label TEXT NOT NULL DEFAULT 'National Award',

  -- Contact & Footer
  contact_email TEXT NOT NULL DEFAULT 'dkpramodkumar@gmail.com',
  contact_email_note TEXT NOT NULL DEFAULT 'For academic collaborations & speaking',
  contact_phone TEXT NOT NULL DEFAULT '+91 99737 15354',
  contact_phone_note TEXT NOT NULL DEFAULT 'Available 9 AM - 6 PM IST',
  contact_office TEXT NOT NULL DEFAULT 'Sainik School Nalanda',
  contact_address TEXT NOT NULL DEFAULT 'Village Nanand, PO Pawapuri, Bihar - 803115',
  contact_map_url TEXT NOT NULL DEFAULT 'https://maps.google.com/?q=Sainik+School+Nalanda',
  footer_bio TEXT NOT NULL DEFAULT 'Senior Master (Training) & HOD, Life Science at Sainik School Nalanda, Ministry of Defence, Government of India.',
  footer_badge TEXT NOT NULL DEFAULT 'National Awardee 2025',

  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Stats Strip Items
CREATE TABLE IF NOT EXISTS public.stats_items (
  id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  display_text TEXT,
  number_val NUMERIC,
  suffix TEXT DEFAULT '',
  label TEXT NOT NULL,
  sublabel TEXT NOT NULL DEFAULT '',
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. Timeline Milestones
CREATE TABLE IF NOT EXISTS public.timeline_items (
  id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  year TEXT NOT NULL,
  title TEXT NOT NULL,
  org TEXT NOT NULL,
  badge TEXT NOT NULL DEFAULT 'Milestone',
  description TEXT NOT NULL DEFAULT '',
  featured BOOLEAN NOT NULL DEFAULT FALSE,
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 4. Awards & Recognition
CREATE TABLE IF NOT EXISTS public.awards (
  id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  year TEXT NOT NULL,
  title TEXT NOT NULL,
  org TEXT NOT NULL,
  detail TEXT NOT NULL DEFAULT '',
  featured BOOLEAN NOT NULL DEFAULT FALSE,
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 5. Impact Pillars
CREATE TABLE IF NOT EXISTS public.pillars (
  id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  tag TEXT NOT NULL,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  image_url TEXT NOT NULL,
  link_url TEXT DEFAULT '#',
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 6. Research Publications
CREATE TABLE IF NOT EXISTS public.publications (
  id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  title TEXT NOT NULL,
  journal TEXT NOT NULL,
  issn TEXT NOT NULL DEFAULT 'Refereed',
  year TEXT NOT NULL DEFAULT '2024',
  category TEXT NOT NULL DEFAULT 'other',
  link_url TEXT DEFAULT '',
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 7. Gallery Photos
CREATE TABLE IF NOT EXISTS public.gallery_photos (
  id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  title TEXT NOT NULL,
  category TEXT NOT NULL DEFAULT 'Awards',
  date TEXT NOT NULL DEFAULT '2025',
  description TEXT NOT NULL DEFAULT '',
  image_url TEXT NOT NULL,
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 8. Blog Posts
CREATE TABLE IF NOT EXISTS public.blog_posts (
  id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  title TEXT NOT NULL,
  language TEXT NOT NULL DEFAULT 'Hindi',
  category TEXT NOT NULL DEFAULT 'Education',
  excerpt TEXT NOT NULL DEFAULT '',
  content TEXT NOT NULL DEFAULT '',
  published_at DATE NOT NULL DEFAULT CURRENT_DATE,
  read_time TEXT NOT NULL DEFAULT '4 min read',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 9. Contact Form Messages
CREATE TABLE IF NOT EXISTS public.contact_messages (
  id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  subject TEXT NOT NULL,
  purpose TEXT NOT NULL DEFAULT 'other',
  message TEXT NOT NULL,
  is_read BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================================
-- ROW LEVEL SECURITY (Public Read, Authenticated Admin Write)
-- ============================================================
ALTER TABLE public.site_settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.stats_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.timeline_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.awards ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pillars ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.publications ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.gallery_photos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.blog_posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.contact_messages ENABLE ROW LEVEL SECURITY;

-- Public Read Policies
CREATE POLICY "Public read site_settings" ON public.site_settings FOR SELECT USING (true);
CREATE POLICY "Public read stats_items" ON public.stats_items FOR SELECT USING (true);
CREATE POLICY "Public read timeline_items" ON public.timeline_items FOR SELECT USING (true);
CREATE POLICY "Public read awards" ON public.awards FOR SELECT USING (true);
CREATE POLICY "Public read pillars" ON public.pillars FOR SELECT USING (true);
CREATE POLICY "Public read publications" ON public.publications FOR SELECT USING (true);
CREATE POLICY "Public read gallery_photos" ON public.gallery_photos FOR SELECT USING (true);
CREATE POLICY "Public read blog_posts" ON public.blog_posts FOR SELECT USING (true);

-- Authenticated Admin Write Policies
CREATE POLICY "Admin write site_settings" ON public.site_settings FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write stats_items" ON public.stats_items FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write timeline_items" ON public.timeline_items FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write awards" ON public.awards FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write pillars" ON public.pillars FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write publications" ON public.publications FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write gallery_photos" ON public.gallery_photos FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write blog_posts" ON public.blog_posts FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');

-- Contact Messages: Anyone can submit, only authenticated Admin can read/update/delete
CREATE POLICY "Public insert contact_messages" ON public.contact_messages FOR INSERT WITH CHECK (true);
CREATE POLICY "Admin read contact_messages" ON public.contact_messages FOR SELECT USING (auth.role() = 'authenticated');
CREATE POLICY "Admin update contact_messages" ON public.contact_messages FOR UPDATE USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin delete contact_messages" ON public.contact_messages FOR DELETE USING (auth.role() = 'authenticated');

-- ============================================================
-- STORAGE BUCKET FOR IMAGE UPLOADS
-- ============================================================
INSERT INTO storage.buckets (id, name, public)
VALUES ('portfolio-media', 'portfolio-media', true)
ON CONFLICT (id) DO NOTHING;

CREATE POLICY "Public read portfolio-media" ON storage.objects FOR SELECT USING (bucket_id = 'portfolio-media');
CREATE POLICY "Admin upload portfolio-media" ON storage.objects FOR INSERT WITH CHECK (bucket_id = 'portfolio-media' AND auth.role() = 'authenticated');
CREATE POLICY "Admin delete portfolio-media" ON storage.objects FOR DELETE USING (bucket_id = 'portfolio-media' AND auth.role() = 'authenticated');

-- ============================================================
-- SEED INITIAL DATA (From existing portfolio)
-- ============================================================
INSERT INTO public.site_settings (
  id, about_paragraphs, about_highlights
) VALUES (
  1,
  '[
    "Dr. Pramod Kumar is a distinguished educator, counsellor, and administrator serving as Senior Master (Training) & Head of Department, Life Science at Sainik School Nalanda under the Ministry of Defence, Government of India.",
    "An alumnus of B.R.A. Bihar University with a Gold Medal in M.Sc. Zoology and M.A. Education, he holds a Ph.D. in both Zoology and Educational Psychology. His pioneering work bridges the gap between scientific pedagogy and student wellbeing.",
    "A recipient of the prestigious National Teachers'' Award 2025 conferred by the Hon''ble President of India, Dr. Kumar has trained over 2.5 lakh teachers nationwide through CBSE''s Capacity Building Programmes, and represents India at international education forums including UNESCO''s Global Inclusive Schools Forum in Paris (2024)."
  ]'::jsonb,
  '[
    "Senior Master (Training) & HOD, Life Science — Sainik School Nalanda",
    "Mentored 168+ Cadets into NDA & Armed Forces",
    "Ph.D. in Zoology & Educational Psychology",
    "CBSE & NCERT Certified Counsellor (MANODARPAN)",
    "Regional Mentor of Change — NITI Aayog, Atal Innovation Mission",
    "Secretary, Vigyan Bharti Bihar"
  ]'::jsonb
) ON CONFLICT (id) DO NOTHING;

INSERT INTO public.stats_items (display_text, number_val, suffix, label, sublabel, sort_order)
SELECT * FROM (VALUES
  ('National', NULL::numeric, '', 'Teachers'' Award Winner', '2025 - Govt. of India', 1),
  (NULL, 2.5, ' Lakh+', 'Educators Trained', 'Across India', 2),
  (NULL, 28, '+', 'Years of Legacy', 'Teaching & Mentoring', 3),
  (NULL, 14, '', 'Research Papers', 'In ISSN Journals', 4)
) AS v(display_text, number_val, suffix, label, sublabel, sort_order)
WHERE NOT EXISTS (SELECT 1 FROM public.stats_items);

INSERT INTO public.timeline_items (year, title, org, badge, description, featured, sort_order)
SELECT * FROM (VALUES
  ('2025', 'National Teachers'' Award 2025', 'Ministry of Education, Govt. of India', 'Presidential Honor', 'Conferred by Hon''ble President of India Smt. Droupadi Murmu at Vigyan Bhawan, New Delhi — in recognition of 28+ years of transformative pedagogy and nation building.', true, 1),
  ('2024', '2.5 Lakh+ Teachers Mentored & MANODARPAN', 'NCERT & CBSE Counsellor Initiative', 'National Impact', 'Led nationwide educator capacity building programs on NEP 2020 guidelines, student psychosocial health, and experiential science lab pedagogy.', false, 2),
  ('2022', 'Regional Mentor of Change', 'NITI Aayog, Atal Innovation Mission', 'Innovation', 'Empowering ATL tinkering labs across Bihar and eastern India to cultivate scientific inquiry, design thinking, and grassroot innovation.', false, 3),
  ('2020', 'CBSE National Teachers'' Award & GOC Commendation', 'CBSE & GOC J&B Sub Area', 'Dual Recognition', 'Celebrated for academic excellence, biology curriculum development, and outstanding contribution to military training institution standards.', true, 4),
  ('2015', 'Certificate for Innovative Teaching', 'Union HRD Minister Smt. Smriti Zubin Irani', 'Ministry Recognition', 'Commended for pioneering participatory biology teaching methods and digital classroom integration.', false, 5),
  ('2003 - Present', 'Senior Master & HOD, Life Science', 'Sainik School Nalanda (Ministry of Defence)', 'Armed Forces Legacy', 'Mentored over 168+ cadets into the National Defence Academy (NDA) and Armed Forces, while steering academic leadership as Senior Master (Training).', true, 6),
  ('1996', 'Academic Foundation & Double Gold Medalist', 'Zoological & Educational Research', 'Scholarship', 'Gold Medalist in M.Sc. & M.A., followed by Ph.D. in Environmental Ecology & Adolescent Educational Psychology.', false, 7)
) AS v(year, title, org, badge, description, featured, sort_order)
WHERE NOT EXISTS (SELECT 1 FROM public.timeline_items);

INSERT INTO public.awards (year, title, org, detail, featured, sort_order)
SELECT * FROM (VALUES
  ('2025', 'National Teachers'' Award', 'Ministry of Education, Govt. of India', 'Conferred by Hon''ble President Smt. Droupadi Murmu', true, 1),
  ('2020', 'CBSE National Teachers'' Award', 'CBSE, Ministry of Education', 'For excellence in teaching & counselling', true, 2),
  ('2020', 'GOC Commendation', 'GOC J&B Sub Area', 'For exceptional academic & counselling excellence', false, 3),
  ('2022', 'Best Teacher Award', 'Nalanda Sahodaya Cluster, CBSE RO Patna', 'Recognized for innovative teaching practices', false, 4),
  ('2015', 'Certificate for Innovative Teaching', 'Union Minister Smt. Smriti Zubin Irani', 'For pioneering classroom innovations', false, 5),
  ('Multiple', 'Appreciation from Chairman CBSE', 'Central Board of Secondary Education', 'For community work across India & abroad', false, 6)
) AS v(year, title, org, detail, featured, sort_order)
WHERE NOT EXISTS (SELECT 1 FROM public.awards);

INSERT INTO public.pillars (tag, title, description, image_url, sort_order)
SELECT * FROM (VALUES
  ('Mentorship', 'For Students', 'Driving 100% CBSE board success in Biology and nurturing student mental health through certified psychological counselling.', 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEi_oqmkBetzIqUnPhicZdo5ldPdWdUOqZMM1Eb-ZiZ6e_baa7w8AVF1GYypR00Izr9CALZiwHTgpc-7sTNZze4IZBkuHtfCTuGjGG5MK_945emy0DqYEXA7VjwKTorHuxKB8nvZT5f5dhmgKEjYfyuRL_g-0RKscv-bWzI-I3z5OOrnRY8TSwcyR3zBWcQ/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.25.jpeg', 1),
  ('Training', 'For Educators', 'Empowering over 2.5 lakh teachers and principals nationwide on NEP 2020 guidelines and modern pedagogy.', 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEh0qEStekO_-TfmtSBPaB8VpBLvT7HK9XvV2g6nrjmC6MqlQeDtvRB5lKMdUtyxSu3MdBHX1IM1sythF9NhAyv1fQQMZvi7m5H63fBbwgsmE7SSIyhi-FIKBm-FTapOsJPSYKXNUsv4E0ljUvw7UHe62WZB_ml7dAvuEZ_vNpLVu6MrmtzV6quYWpgu23w/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.32.jpeg', 2),
  ('Curriculum', 'NCERT & CBSE', 'Developing foundational laboratory manuals, biology frameworks, and key textbook guidelines for schools across India.', 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjoTLmnC0OxGmfC6oNebwjjFgQ3Gr7f4Eh2_GIDXjUZIRlDSeHMrhR1-jNsSzVSnew6dtoxeALUvndyV-P1-LaFXxnl80gtQOTrzPUA7Ptw0Xfrho7xtpN5tGassbKjjGAVRNbpoBonzWufzWyuZax7CejvykQ6VcI6TzRmDYNIk85JUU6cRw1TTyuQ-jo/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.30%20%281%29.jpeg', 3),
  ('Leadership', 'Sainik School', 'Leading academic administration and holistic excellence as Senior Master (Training) at Sainik School Nalanda.', 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhfI3d5Cj1z042ZSQiFS8hr_jSVIZrya6lIsxIK1nj1Tu_KKBs0mQKbaQAipQrPwGBILX4qQwGZh-MdEpXrye3Q8fmvrbPZgCt4ACOS_LAcPHMRxlDhcp3pXAE76V7KelD0TTdn6TrG8_dZo_DiDS8NdIWk11n5nVSPbNL8P68IttknGBTRJYF-XApwdXU/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.30.jpeg', 4)
) AS v(tag, title, description, image_url, sort_order)
WHERE NOT EXISTS (SELECT 1 FROM public.pillars);

INSERT INTO public.publications (title, journal, issn, year, category, sort_order)
SELECT * FROM (VALUES
  ('Birth order and academic performance', 'International Journal of Education for the Future', '2394-9902', '2019', 'psychology', 1),
  ('Management techniques of aquaculture and harvesting in context of carrying capacity of fresh water ponds', 'Uttar Pradesh Journal of Zoology', '0256-971X', '2018', 'ecology', 2),
  ('Studies of distribution in time and space of the periphyton on ponds of Nalanda (Bihar)', 'Uttar Pradesh Journal of Zoology', '0256-971X', '2017', 'ecology', 3),
  ('Planktonic primary productivity of fresh water ponds in Tirhut region (North Bihar)', 'Uttar Pradesh Journal of Zoology', '0256-971X', '2017', 'ecology', 4),
  ('Study of some aspects of ecology of certain fish ponds in relation to seasonal variation in Physico-chemical characters', 'Uttar Pradesh Journal of Zoology', '0256-971X', '2016', 'ecology', 5),
  ('Studies on the seasonal variation in Macrophytic Population and its impact on Fish production in the ponds of South Bihar', 'Aegaeum Journal', '0776-3808', '2020', 'ecology', 6),
  ('A study on relation between Need for Achievement and Sibling distance in Adolescent Learners', 'Aegaeum Journal', '0776-3808', '2020', 'psychology', 7),
  ('A study on significant variation in Need of Affiliation with Sibling-distance in Adolescents', 'Aegaeum Journal', '0776-3808', '2020', 'psychology', 8),
  ('A study on usefulness of ICT for Teachers and Students in teaching Science subjects at the school level', 'Aegaeum Journal', '0776-3808', '2021', 'ict', 9),
  ('Study on relation between Birth Order and Personality', 'Aegaeum Journal', '0776-3808', '2021', 'psychology', 10),
  ('Science and technology as a tool for promoting peace', 'Proceedings of Intl. Conference on Holistic Development', '978-93-9235-718-5', '2022', 'other', 11),
  ('A study of usefulness of ICT for teachers and students in teaching-learning process of science subject', 'Aegaeum Journal', '0776-3808', '2021', 'ict', 12),
  ('Use of bio-fertilizers maintains the nutritional value of crop', 'E-journal of VB University, Hazaribagh', 'Refereed', '2020', 'ecology', 13),
  ('ICT as important tool for teachers undergoing training in Training Colleges of India', 'Proceedings of Intl. Conference', '978-93-9235-718-5', '2022', 'ict', 14)
) AS v(title, journal, issn, year, category, sort_order)
WHERE NOT EXISTS (SELECT 1 FROM public.publications);

INSERT INTO public.gallery_photos (title, category, date, description, image_url, sort_order)
SELECT * FROM (VALUES
  ('National Teachers'' Award 2025 Felicitation', 'Awards', 'September 2025', 'Conferred by Hon''ble President of India Smt. Droupadi Murmu at Vigyan Bhawan, New Delhi.', 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjvoFHRj29vO2fQq6KMHHDpeLlL-InpJu7i2iMAkx-VUSw9vepjpeK3FxVrVtGIORUrFB3dQ3O03goEgj5f2QkugOtA0XXT0dbxohssJsvECRdBbidEVOnX0FTIKYNwAm_Jvr-Ybiv8Ah0mZ8N63-ZvhuOMrHeFRHVAFvzttofqYOqomlVXcEHDysy0VQE/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.22.jpeg', 1),
  ('Mentoring Cadets at Sainik School Nalanda', 'Sainik School', '2024', 'Guiding future NDA officers in biological sciences and discipline.', 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEi_oqmkBetzIqUnPhicZdo5ldPdWdUOqZMM1Eb-ZiZ6e_baa7w8AVF1GYypR00Izr9CALZiwHTgpc-7sTNZze4IZBkuHtfCTuGjGG5MK_945emy0DqYEXA7VjwKTorHuxKB8nvZT5f5dhmgKEjYfyuRL_g-0RKscv-bWzI-I3z5OOrnRY8TSwcyR3zBWcQ/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.25.jpeg', 2),
  ('National Educator Capacity Building Workshop', 'Training', '2024', 'Master training session on NEP 2020 pedagogy for principals and senior faculty.', 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEh0qEStekO_-TfmtSBPaB8VpBLvT7HK9XvV2g6nrjmC6MqlQeDtvRB5lKMdUtyxSu3MdBHX1IM1sythF9NhAyv1fQQMZvi7m5H63fBbwgsmE7SSIyhi-FIKBm-FTapOsJPSYKXNUsv4E0ljUvw7UHe62WZB_ml7dAvuEZ_vNpLVu6MrmtzV6quYWpgu23w/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.32.jpeg', 3),
  ('NCERT & CBSE Curriculum Development Committee', 'Curriculum', '2023', 'Framing laboratory manuals and innovative teaching techniques for secondary schools.', 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjoTLmnC0OxGmfC6oNebwjjFgQ3Gr7f4Eh2_GIDXjUZIRlDSeHMrhR1-jNsSzVSnew6dtoxeALUvndyV-P1-LaFXxnl80gtQOTrzPUA7Ptw0Xfrho7xtpN5tGassbKjjGAVRNbpoBonzWufzWyuZax7CejvykQ6VcI6TzRmDYNIk85JUU6cRw1TTyuQ-jo/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.30%20%281%29.jpeg', 4),
  ('Senior Master Academic Administration', 'Leadership', '2024', 'Leading administrative planning and student welfare at Sainik School Nalanda.', 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhfI3d5Cj1z042ZSQiFS8hr_jSVIZrya6lIsxIK1nj1Tu_KKBs0mQKbaQAipQrPwGBILX4qQwGZh-MdEpXrye3Q8fmvrbPZgCt4ACOS_LAcPHMRxlDhcp3pXAE76V7KelD0TTdn6TrG8_dZo_DiDS8NdIWk11n5nVSPbNL8P68IttknGBTRJYF-XApwdXU/s1600/WhatsApp%20Image%202026-09-02%20at%2015.41.30.jpeg', 5)
) AS v(title, category, date, description, image_url, sort_order)
WHERE NOT EXISTS (SELECT 1 FROM public.gallery_photos);

INSERT INTO public.blog_posts (title, language, category, excerpt, content, published_at, read_time)
SELECT * FROM (VALUES
  ('राष्ट्रीय शिक्षा नीति 2020 और वैज्ञानिक दृष्टिकोण का विकास', 'Hindi', 'NEP 2020', 'कक्षा कक्ष में केवल पाठ्यपुस्तक तक सीमित न रहकर विद्यार्थियों में जिज्ञासा और वैज्ञानिक अनुसंधान की प्रवृत्ति जगाना ही नई शिक्षा नीति का मूल उद्देश्य है।', 'शिक्षा केवल सूचनाओं का संग्रह नहीं है, बल्कि चरित्र निर्माण और बौद्धिक क्षमता का विस्तार है। राष्ट्रीय शिक्षा नीति (NEP 2020) भारत की शिक्षा व्यवस्था में एक क्रांतिकारी परिवर्तन लेकर आई है। 28 वर्षों के अध्यापन अनुभव से मैंने यह अनुभव किया है कि जब विद्यार्थी स्वयं प्रयोग करके सीखते हैं, तो उनका आत्मविश्वास बहुगुणित हो जाता है।\n\nसैनिक स्कूल नालंदा में हमने जीवन विज्ञान प्रयोगशाला में ऐसे नवाचार किए हैं जिससे छात्र प्रकृति के निकट रहकर जैविक पारिस्थितिकी को समझ सकें। यह दृष्टिकोण उन्हें न केवल बोर्ड परीक्षाओं में 100% सफलता दिलाता है, बल्कि NDA जैसी कठिन परीक्षाओं में भी तार्किक सोच विकसित करता है।', '2025-09-10'::date, '4 min read / ४ मिनट'),
  ('Nurturing Future Leaders: The Sainik School Paradigm', 'English', 'Mentorship', 'How military discipline combined with compassionate academic mentorship shapes young cadets into visionary leaders for the Armed Forces and society.', 'Over nearly three decades of mentoring young cadets at Sainik School Nalanda, one enduring truth has stood out: potential is universal, but mentorship makes it exceptional.\n\nGuiding 168+ cadets into the National Defence Academy (NDA) requires not just rigorous biological sciences coaching, but holistic psychological counseling. Understanding adolescent behavior and channelizing youthful energy towards purposeful national service is the cornerstone of our educational philosophy.', '2025-08-15'::date, '5 min read'),
  ('विद्यार्थियों में मानसिक स्वास्थ्य और परीक्षा तनाव प्रबंधन', 'Hindi', 'Counselling', 'मनोदर्पण (MANODARPAN) परामर्श पहल के तहत किशोर विद्यार्थियों के तनाव को समझना और उन्हें सकारात्मक दिशा में प्रेरित करने के व्यावहारिक उपाय।', 'परीक्षा के समय विद्यार्थियों पर अभिभावकों और समाज की अपेक्षाओं का भारी दबाव होता है। एनसीईआरटी एवं सीबीएसई के काउंसलर के रूप में, मैंने पाया है कि संवादहीनता ही तनाव की सबसे बड़ी जड़ है।\n\nशिक्षकों और माता-पिता को चाहिए कि वे अंकों से अधिक बच्चे के सीखने की प्रक्रिया और उसकी मानसिक प्रसन्नता को प्राथमिकता दें। नियमित खेल, प्राणायाम, और खुले मन से चर्चा बच्चों को मानसिक रूप से सुदृढ़ बनाती है।', '2025-06-20'::date, '6 min read / ६ मिनट')
) AS v(title, language, category, excerpt, content, published_at, read_time)
WHERE NOT EXISTS (SELECT 1 FROM public.blog_posts);
