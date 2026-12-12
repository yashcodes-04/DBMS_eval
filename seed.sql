-- ============================================================================
-- Kairos Seed Data (20+ Demo Records in Core Tables)
-- Run AFTER database/schema.sql
-- ============================================================================

USE kairos_db;

-- ----------------------------------------------------------------------------
-- 1. USERS (30 rows: user_id 1..20 = Students, 21..30 = Recruiters)
-- ----------------------------------------------------------------------------
INSERT INTO users (user_id, full_name, email, password_hash, role) VALUES
  (1,  'Rahul Sharma',    'rahul@example.com',      '$2b$10$demoHashStudent01', 'Student'),
  (2,  'Ananya Sharma',   'ananya@example.com',     '$2b$10$demoHashStudent02', 'Student'),
  (3,  'Rohan Mehta',     'rohan@example.com',      '$2b$10$demoHashStudent03', 'Student'),
  (4,  'Meera Kapoor',    'meera@example.com',      '$2b$10$demoHashStudent04', 'Student'),
  (5,  'Aarav Verma',     'aarav@example.com',      '$2b$10$demoHashStudent05', 'Student'),
  (6,  'Priya Nair',      'priya@example.com',      '$2b$10$demoHashStudent06', 'Student'),
  (7,  'Kabir Malhotra',  'kabir@example.com',      '$2b$10$demoHashStudent07', 'Student'),
  (8,  'Ishita Bansal',   'ishita@example.com',     '$2b$10$demoHashStudent08', 'Student'),
  (9,  'Devansh Joshi',   'devansh@example.com',    '$2b$10$demoHashStudent09', 'Student'),
  (10, 'Sanya Gill',      'sanya@example.com',      '$2b$10$demoHashStudent10', 'Student'),
  (11, 'Karan Bedi',      'karan@example.com',      '$2b$10$demoHashStudent11', 'Student'),
  (12, 'Nisha Chauhan',   'nisha@example.com',      '$2b$10$demoHashStudent12', 'Student'),
  (13, 'Vikramaditya Rao','vikram@example.com',     '$2b$10$demoHashStudent13', 'Student'),
  (14, 'Tanya Arora',     'tanya@example.com',      '$2b$10$demoHashStudent14', 'Student'),
  (15, 'Siddharth Jain',  'siddharth@example.com',  '$2b$10$demoHashStudent15', 'Student'),
  (16, 'Aditi Kulkarni',  'aditi@example.com',      '$2b$10$demoHashStudent16', 'Student'),
  (17, 'Harshdeep Kaur',  'harshdeep@example.com',  '$2b$10$demoHashStudent17', 'Student'),
  (18, 'Nikhil Gupta',    'nikhil@example.com',     '$2b$10$demoHashStudent18', 'Student'),
  (19, 'Riya Deshmukh',   'riya@example.com',       '$2b$10$demoHashStudent19', 'Student'),
  (20, 'Manav Bhatia',    'manav@example.com',      '$2b$10$demoHashStudent20', 'Student'),
  (21, 'Gurpreet Singh',  'gurpreet@tech.example',  '$2b$10$demoHashRecruit01', 'Recruiter'),
  (22, 'Neha Khanna',     'neha@pixelcraft.example','$2b$10$demoHashRecruit02', 'Recruiter'),
  (23, 'Arjun Sethi',     'arjun@cloudnest.example','$2b$10$demoHashRecruit03', 'Recruiter'),
  (24, 'Simran Sandhu',   'simran@eduflow.example', '$2b$10$demoHashRecruit04', 'Recruiter'),
  (25, 'Rajeev Menon',    'rajeev@finpulse.example','$2b$10$demoHashRecruit05', 'Recruiter'),
  (26, 'Pooja Hegde',     'pooja@greenbite.example','$2b$10$demoHashRecruit06', 'Recruiter'),
  (27, 'Vivek Oberoi',    'vivek@novalabs.example', '$2b$10$demoHashRecruit07', 'Recruiter'),
  (28, 'Komal Preet',     'komal@craftmedia.example','$2b$10$demoHashRecruit08','Recruiter'),
  (29, 'Sameer Tiwari',   'sameer@datagrid.example','$2b$10$demoHashRecruit09', 'Recruiter'),
  (30, 'Anjali Verma',    'anjali@campuskart.example','$2b$10$demoHashRecruit10','Recruiter');

-- ----------------------------------------------------------------------------
-- 2. STUDENTS (20 rows)
-- ----------------------------------------------------------------------------
INSERT INTO students (student_id, college, course, availability, bio, resume_label) VALUES
  (1,  'Chitkara University, Punjab Campus', 'BCA',       'Weekdays', 'Frontend-focused BCA student who enjoys turning ideas into useful, accessible interfaces.', 'Rahul_Sharma_Resume.pdf'),
  (2,  'Chitkara University, Punjab Campus', 'B.Des',     'Weekends', 'Design student exploring thoughtful product interfaces and visual systems.', 'Ananya_Sharma_Resume.pdf'),
  (3,  'Chitkara University, Punjab Campus', 'B.Tech CSE', 'Weekends', 'Computer science student interested in clear explanations and strong JavaScript foundations.', 'Rohan_Mehta_Resume.pdf'),
  (4,  'Chitkara University, Punjab Campus', 'BBA',       'Weekdays', 'Business student building a practical personal brand through campus projects.', 'Meera_Kapoor_Resume.pdf'),
  (5,  'Chitkara University, Punjab Campus', 'B.Tech CSE', 'Flexible', 'Backend enthusiast working with Node.js, SQL, and REST APIs.', 'Aarav_Verma_Resume.pdf'),
  (6,  'Punjab Engineering College',         'B.Tech IT', 'Weekends', 'UI/UX designer and frontend developer passionate about micro-interactions.', 'Priya_Nair_Resume.pdf'),
  (7,  'Thapar Institute, Patiala',          'B.Tech CSE', 'Evenings', 'Full-stack learner exploring React, TypeScript, and MySQL indexing.', 'Kabir_Malhotra_Resume.pdf'),
  (8,  'Chitkara University, Punjab Campus', 'BCA',       'Weekdays', 'Content writer and social media strategist for campus startups.', 'Ishita_Bansal_Resume.pdf'),
  (9,  'Chandigarh University',              'MCA',       'Flexible', 'Database and Python developer interested in analytics dashboards.', 'Devansh_Joshi_Resume.pdf'),
  (10, 'Chitkara University, Punjab Campus', 'B.Com',     'Weekends', 'Finance & operations student experienced in Excel and bookkeeping.', 'Sanya_Gill_Resume.pdf'),
  (11, 'NIT Jalandhar',                      'B.Tech ECE', 'Weekends', 'Embedded & web hobbyist building IoT telemetry dashboards.', 'Karan_Bedi_Resume.pdf'),
  (12, 'Chitkara University, Punjab Campus', 'B.Tech CSE', 'Weekdays', 'QA & automation testing learner familiar with Playwright and Jest.', 'Nisha_Chauhan_Resume.pdf'),
  (13, 'Panjab University, Chandigarh',      'B.Sc CS',   'Evenings', 'SQL and data modeling student seeking part-time database roles.', 'Vikram_Rao_Resume.pdf'),
  (14, 'Chitkara University, Punjab Campus', 'B.Des',     'Flexible', 'Motion graphics and Figma prototyping student.', 'Tanya_Arora_Resume.pdf'),
  (15, 'Lovely Professional University',     'B.Tech CSE', 'Weekends', 'React Native and Vite developer building campus utility apps.', 'Siddharth_Jain_Resume.pdf'),
  (16, 'Chitkara University, Punjab Campus', 'BCA',       'Weekdays', 'Cloud & Linux enthusiast learning Docker and CI/CD pipelines.', 'Aditi_Kulkarni_Resume.pdf'),
  (17, 'GNDU Amritsar',                      'B.Tech CSE', 'Evenings', 'Competitive programmer and DSA mentor for first-year students.', 'Harshdeep_Kaur_Resume.pdf'),
  (18, 'Chitkara University, Punjab Campus', 'BBA',       'Weekends', 'Growth marketing and SEO intern with local e-commerce experience.', 'Nikhil_Gupta_Resume.pdf'),
  (19, 'Chandigarh Engineering College',     'B.Tech IT', 'Flexible', 'Accessibility-first frontend developer and CSS specialist.', 'Riya_Deshmukh_Resume.pdf'),
  (20, 'Chitkara University, Punjab Campus', 'B.Tech CSE', 'Weekdays', 'AI tooling and prompt engineering student developer.', 'Manav_Bhatia_Resume.pdf');

-- ----------------------------------------------------------------------------
-- 3. RECRUITERS (10 rows)
-- ----------------------------------------------------------------------------
INSERT INTO recruiters (recruiter_id, company_name, job_title, industry) VALUES
  (21, 'Spy Tech',        'Manager',            'Tech'),
  (22, 'PixelCraft Studio','Design Lead',       'Design'),
  (23, 'CloudNest Labs',  'Engineering Manager','Cloud'),
  (24, 'EduFlow Systems', 'Talent Partner',     'EdTech'),
  (25, 'FinPulse',        'Operations Head',    'FinTech'),
  (26, 'GreenBite Cafe',  'Store Manager',      'Hospitality'),
  (27, 'NovaLabs AI',     'Tech Lead',          'AI & Data'),
  (28, 'CraftMedia',      'Creative Director',  'Media'),
  (29, 'DataGrid Co',     'Database Architect', 'Analytics'),
  (30, 'CampusKart',      'Founder',            'E-Commerce');

-- ----------------------------------------------------------------------------
-- 4. JOBS (20 rows)
-- ----------------------------------------------------------------------------
INSERT INTO jobs (job_id, recruiter_id, title, work_type, location, hours_per_week, pay_rate, vacancies, description, status) VALUES
  (1,  21, 'Frontend Developer',        'Hybrid',  'Village Jansla, near Chitkara University', '15-20 hours', 250.00, 1, 'Develop frontend UI using React and AI tools with clean design sense.', 'Active'),
  (2,  21, 'Database Manager',          'Hybrid',  'Village Jansla, near Chitkara University', '6-10 hours',  220.00, 1, 'Assist in SQL query optimization and debugging relational schemas.',      'Active'),
  (3,  22, 'UI/UX Design Intern',       'Remote',  'Chandigarh / Remote',                      '10-15 hours', 200.00, 2, 'Create Figma wireframes and clickable prototypes for client apps.',     'Active'),
  (4,  22, 'Brand Visual Assistant',    'Hybrid',  'IT Park, Mohali',                          '10-15 hours', 180.00, 1, 'Prepare social creatives and presentation decks.',                      'Active'),
  (5,  23, 'Junior Cloud Support',      'Remote',  'Mohali / Remote',                          '15-20 hours', 280.00, 2, 'Monitor staging servers and assist with Linux deployment scripts.',     'Active'),
  (6,  23, 'DevOps Documentation Aid',  'Remote',  'Remote',                                   '5-10 hours',  190.00, 1, 'Write clear runbooks and API onboarding guides.',                       'Active'),
  (7,  24, 'React Curriculum Assistant','Hybrid',  'Sector 34A, Chandigarh',                   '10-15 hours', 240.00, 2, 'Review student React assignments and build starter code.',              'Active'),
  (8,  24, 'Campus Ambassador Lead',    'On-site', 'Chitkara University Campus',               '5-10 hours',  160.00, 3, 'Coordinate peer workshops and student feedback sessions.',              'Active'),
  (9,  25, 'Data Entry & Excel Analyst','On-site', 'Elante Suites, Chandigarh',                '10-15 hours', 175.00, 1, 'Reconcile weekly transaction sheets and generate pivot summaries.',     'Active'),
  (10, 25, 'FinTech QA Tester',         'Hybrid',  'Chandigarh',                               '15-20 hours', 230.00, 2, 'Test payment flows and document edge-case bug reports.',                'Active'),
  (11, 26, 'Cafe Counter & POS Staff',  'On-site', 'Jansla Road, Rajpura',                     '15-20 hours', 150.00, 2, 'Manage evening counter orders and customer hospitality.',               'Active'),
  (12, 26, 'Social Media Reel Creator', 'Hybrid',  'Rajpura / Campus',                         '5-10 hours',  185.00, 1, 'Shoot and edit short-form cafe promo reels twice a week.',              'Active'),
  (13, 27, 'AI Prompt Engineer Intern', 'Remote',  'Remote',                                   '10-15 hours', 300.00, 2, 'Design and evaluate structured prompts for SaaS workflows.',            'Active'),
  (14, 27, 'Python Data Annotator',     'Remote',  'Mohali / Remote',                          '10-15 hours', 210.00, 0, 'Clean JSON datasets and verify evaluation outputs.',                    'Paused'),
  (15, 28, 'Video Editing Assistant',   'Hybrid',  'Sector 22B, Chandigarh',                   '10-15 hours', 220.00, 1, 'Edit podcast clips and add clean captions.',                            'Active'),
  (16, 28, 'Content Copywriter',        'Remote',  'Remote',                                   '5-10 hours',  170.00, 2, 'Write crisp landing page copy and blog articles.',                      'Active'),
  (17, 29, 'SQL Query Analyst',         'Hybrid',  'Phase 7, Mohali',                          '15-20 hours', 260.00, 1, 'Write joins, views, and stored procedures for reporting.',              'Active'),
  (18, 29, 'BI Dashboard Intern',       'Remote',  'Mohali / Remote',                          '10-15 hours', 240.00, 1, 'Connect SQL views to clean weekly KPI charts.',                         'Active'),
  (19, 30, 'Campus Operations Intern',  'On-site', 'Rajpura Town',                             '10-15 hours', 165.00, 2, 'Coordinate textbook pickups and student seller onboarding.',            'Active'),
  (20, 30, 'Marketplace Support Rep',   'Remote',  'Remote',                                   '5-10 hours',  155.00, 0, 'Resolve student order queries via chat.',                               'Paused');

-- ----------------------------------------------------------------------------
-- 5. APPLICATIONS (25 rows)
-- ----------------------------------------------------------------------------
INSERT INTO applications (application_id, job_id, student_id, status, auto_rejected, rejected_reason, decision_email_sent) VALUES
  (1,  1,  1,  'Applied',  FALSE, NULL, FALSE),
  (2,  1,  3,  'Accepted', FALSE, NULL, TRUE),
  (3,  2,  5,  'Applied',  FALSE, NULL, FALSE),
  (4,  2,  13, 'Applied',  FALSE, NULL, FALSE),
  (5,  3,  2,  'Accepted', FALSE, NULL, TRUE),
  (6,  3,  6,  'Applied',  FALSE, NULL, FALSE),
  (7,  3,  14, 'Rejected', FALSE, 'Portfolio needs more mobile screens', TRUE),
  (8,  4,  2,  'Applied',  FALSE, NULL, FALSE),
  (9,  5,  16, 'Accepted', FALSE, NULL, TRUE),
  (10, 5,  7,  'Applied',  FALSE, NULL, FALSE),
  (11, 6,  8,  'Applied',  FALSE, NULL, FALSE),
  (12, 7,  1,  'Applied',  FALSE, NULL, FALSE),
  (13, 7,  17, 'Accepted', FALSE, NULL, TRUE),
  (14, 8,  4,  'Accepted', FALSE, NULL, TRUE),
  (15, 9,  10, 'Applied',  FALSE, NULL, FALSE),
  (16, 10, 12, 'Accepted', FALSE, NULL, TRUE),
  (17, 11, 18, 'Applied',  FALSE, NULL, FALSE),
  (18, 12, 8,  'Accepted', FALSE, NULL, TRUE),
  (19, 13, 20, 'Applied',  FALSE, NULL, FALSE),
  (20, 14, 9,  'Accepted', FALSE, NULL, TRUE),
  (21, 14, 15, 'Rejected', TRUE,  'All vacancies filled', TRUE),
  (22, 17, 7,  'Applied',  FALSE, NULL, FALSE),
  (23, 17, 13, 'Applied',  FALSE, NULL, FALSE),
  (24, 20, 19, 'Accepted', FALSE, NULL, TRUE),
  (25, 20, 11, 'Rejected', TRUE,  'All vacancies filled', TRUE);
