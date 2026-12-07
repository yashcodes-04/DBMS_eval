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
-- 4. COMPANY PROFILES & MANAGERS (10 profiles, 12 managers)
-- ----------------------------------------------------------------------------
INSERT INTO company_profiles (company_id, recruiter_id, company_name, company_address, instagram_handle, company_email, about_text) VALUES
  (1,  21, 'Spy Tech',         'SCO 42, Sector 17, Chandigarh',       '@spytech.official',   'careers@spytech.example',    'Spy Tech builds modern web and database products with student developers.'),
  (2,  22, 'PixelCraft Studio','Plot 18, IT Park, Mohali',            '@pixelcraft.in',     'hello@pixelcraft.example',   'Boutique UI/UX studio crafting design systems for early-stage startups.'),
  (3,  23, 'CloudNest Labs',   'QuarkCity, Phase 8B, Mohali',         '@cloudnestlabs',     'jobs@cloudnest.example',     'Cloud infrastructure and DevOps automation team hiring student engineers.'),
  (4,  24, 'EduFlow Systems',  'Sector 34A, Chandigarh',              '@eduflow.in',        'talent@eduflow.example',     'Interactive learning tools built for Indian college campuses.'),
  (5,  25, 'FinPulse',         'Elante Office Suites, Chandigarh',    NULL,                 'hr@finpulse.example',        'Personal finance tracking and micro-savings platform for students.'),
  (6,  26, 'GreenBite Cafe',   'Jansla Road, Rajpura, Punjab',        '@greenbite.rajpura', 'team@greenbite.example',     'Student-friendly specialty coffee and healthy bowls near Chitkara.'),
  (7,  27, 'NovaLabs AI',      'Sector 67, Mohali',                   '@novalabs.ai',       'careers@novalabs.example',   'Applied AI workflows, data labeling, and lightweight web tooling.'),
  (8,  28, 'CraftMedia',       'Sector 22B, Chandigarh',              '@craftmedia.studio', 'work@craftmedia.example',    'Digital storytelling, reels editing, and campus brand campaigns.'),
  (9,  29, 'DataGrid Co',      'Phase 7, Industrial Area, Mohali',    NULL,                 'dbjobs@datagrid.example',    'SQL optimization, ETL pipelines, and BI reporting consultancy.'),
  (10, 30, 'CampusKart',       'Rajpura Town, Punjab',                '@campuskart.app',    'founders@campuskart.example','Hyperlocal student marketplace for books, gadgets, and rentals.');

INSERT INTO company_managers (company_id, manager_name, manager_email) VALUES
  (1,  'Gurpreet Singh', 'gurpreet@tech.example'),
  (1,  'Harman Gill',    'harman@spytech.example'),
  (2,  'Neha Khanna',    'neha@pixelcraft.example'),
  (3,  'Arjun Sethi',    'arjun@cloudnest.example'),
  (4,  'Simran Sandhu',  'simran@eduflow.example'),
  (5,  'Rajeev Menon',   'rajeev@finpulse.example'),
  (6,  'Pooja Hegde',    'pooja@greenbite.example'),
  (7,  'Vivek Oberoi',   'vivek@novalabs.example'),
  (8,  'Komal Preet',    'komal@craftmedia.example'),
  (9,  'Sameer Tiwari',  'sameer@datagrid.example'),
  (10, 'Anjali Verma',   'anjali@campuskart.example'),
  (10, 'Ritesh Sharma',  'ritesh@campuskart.example');

-- ----------------------------------------------------------------------------
-- 5. STUDENT SKILLS (25 rows) & PROJECTS (20 rows)
-- ----------------------------------------------------------------------------
INSERT INTO student_skills (student_id, skill_name) VALUES
  (1, 'React'), (1, 'JavaScript'), (1, 'CSS'), (1, 'SQL'),
  (2, 'Figma'), (2, 'UI Design'), (2, 'Canva'),
  (3, 'JavaScript'), (3, 'React'), (3, 'DSA'),
  (4, 'Communication'), (4, 'Content Strategy'),
  (5, 'Node.js'), (5, 'MySQL'), (5, 'Express'),
  (6, 'Figma'), (6, 'Tailwind'),
  (7, 'TypeScript'), (7, 'MySQL'),
  (8, 'Copywriting'), (9, 'Python'), (10, 'Excel'),
  (11, 'IoT'), (12, 'Playwright'), (13, 'SQL');

INSERT INTO student_projects (student_id, title, stack, description, repo_url, live_url) VALUES
  (1,  'Campus Event Finder',    'React · REST API',         'Responsive student event discovery app with filters.', 'https://github.com/demo/events', NULL),
  (1,  'Cafe Ordering UI',       'HTML · CSS · JS',          'Mobile-first ordering flow for quick pickups.',     NULL, NULL),
  (2,  'Study Planner',          'Figma · UX Research',      'Clean weekly planner concept for college classes.', NULL, 'https://figma.com/demo1'),
  (3,  'Interview Pattern Notes','JavaScript · Markdown',    'Curated coding patterns for campus placements.',    'https://github.com/demo/patterns', NULL),
  (4,  'Campus Creator Guide',   'Canva · Content',          'Starter handbook for student personal branding.',   NULL, NULL),
  (5,  'REST Auth Boilerplate',  'Node.js · MySQL',          'JWT authentication API with role guards.',        'https://github.com/demo/auth', NULL),
  (6,  'Design Token Kit',       'Figma · CSS Variables',    'Accessible light/dark color system for web apps.',  NULL, NULL),
  (7,  'Query Profiler',         'MySQL · Node.js',          'Explain-plan visualizer for slow SQL queries.',     'https://github.com/demo/profiler', NULL),
  (8,  'Startup Newsletter',     'Notion · Substack',        'Weekly campus startup digest reaching 800 readers.',NULL, NULL),
  (9,  'Attendance Tracker',     'Python · SQLite',          'Automated CLI attendance analytics tool.',          'https://github.com/demo/att', NULL),
  (10, 'Budget Sheet Pro',       'Excel · Formulas',         'Monthly hostel expense tracker template.',          NULL, NULL),
  (11, 'Smart Lab Monitor',      'ESP32 · React',            'Live temperature and power dashboard.',             'https://github.com/demo/iot', NULL),
  (12, 'E2E Test Suite',         'Playwright · JS',          'Automated checkout regression suite.',              'https://github.com/demo/e2e', NULL),
  (13, 'Library DBMS',           'MySQL 8 · Triggers',       'Normalized library management SQL schema.',         'https://github.com/demo/libdb', NULL),
  (14, 'Micro-Animation Pack',   'Figma · Lottie',           '20 lightweight onboarding animations.',             NULL, NULL),
  (15, 'Hostel Mess Menu App',   'React Native · Vite',      'Daily menu voting and feedback app.',               'https://github.com/demo/mess', NULL),
  (16, 'Docker Compose Starter', 'Docker · Nginx',           'Multi-container dev stack for student teams.',      'https://github.com/demo/docker', NULL),
  (17, 'DSA Sheet Tracker',      'React · LocalStorage',     'Progress tracker for 150 interview problems.',    'https://github.com/demo/dsa', NULL),
  (18, 'SEO Audit Checklist',    'Google Analytics · Docs',  'On-page SEO audit framework for small stores.',     NULL, NULL),
  (19, 'A11y Component Kit',     'React · ARIA',             'Keyboard-navigable modal and tab components.',      'https://github.com/demo/a11y', NULL);

-- ----------------------------------------------------------------------------
-- 6. JOBS (20 rows)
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
-- 7. APPLICATIONS (25 rows)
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

-- ----------------------------------------------------------------------------
-- 8. SAVED JOBS & RECENTLY VIEWED JOBS
-- ----------------------------------------------------------------------------
INSERT INTO saved_jobs (student_id, job_id) VALUES
  (1, 2), (1, 3), (1, 7), (2, 4), (3, 13), (5, 17), (6, 3), (7, 17), (12, 10), (13, 2);

INSERT INTO recently_viewed_jobs (student_id, job_id) VALUES
  (1, 1), (1, 2), (1, 7), (2, 3), (3, 1), (5, 2), (7, 17), (13, 2);

-- ----------------------------------------------------------------------------
-- 9. SKILL SESSIONS (20 rows)
-- ----------------------------------------------------------------------------
INSERT INTO skill_sessions (session_id, host_student_id, title, topic, level, schedule_time, duration_minutes, seats, fee_inr, color_tag, description, meeting_link) VALUES
  (101, 1,  'React hooks, made practical',      'Development', 'Intermediate', 'Wednesday · 5:00 PM', 60,  3, 99,  'teal',  'Build a counter and learn useState, useEffect, and custom hooks.', ''),
  (102, 2,  'Figma for first portfolios',       'Design',      'Beginner',     'Saturday · 11:00 AM', 75,  4, 99,  'gold',  'Design your first clean portfolio screen step-by-step in Figma.', 'https://meet.google.com/kairos-figma-102'),
  (103, 3,  'JavaScript interview patterns',    'Development', 'Intermediate', 'Sunday · 4:00 PM',    60,  2, 199, 'blue',  'Practice array, string, and object problems for student interviews.', ''),
  (104, 4,  'Build your personal brand',        'Career',      'All levels',   'Monday · 6:30 PM',    45,  7, 199, 'coral', 'Turn your projects into a recruiter-ready personal brand.', ''),
  (105, 5,  'REST APIs with Node & Express',    'Development', 'Beginner',     'Tuesday · 7:00 PM',   90,  5, 149, 'teal',  'Create clean CRUD routes with validation and error handling.', ''),
  (106, 6,  'Design Systems & Tokens',          'Design',      'Intermediate', 'Thursday · 5:30 PM',  60,  6, 129, 'gold',  'Structure reusable color, spacing, and typography tokens.', ''),
  (107, 7,  'SQL Joins & Query Tuning',         'Development', 'Intermediate', 'Friday · 6:00 PM',    75,  4, 149, 'blue',  'Master INNER/LEFT JOINs, indexes, and EXPLAIN plans.', 'https://meet.google.com/kairos-sql-107'),
  (108, 8,  'Technical Writing for Devs',       'Career',      'All levels',   'Saturday · 3:00 PM',  45,  8, 49,  'coral', 'Write clear READMEs, architecture docs, and case studies.', ''),
  (109, 9,  'Python Data Cleaning Basics',      'Development', 'Beginner',     'Sunday · 11:00 AM',   60,  5, 99,  'teal',  'Clean CSV datasets quickly with pandas and Python.', ''),
  (110, 10, 'Excel Formulas for Analysts',      'Career',      'Beginner',     'Monday · 5:00 PM',    60,  6, 79,  'gold',  'Learn XLOOKUP, pivot tables, and conditional formatting.', ''),
  (111, 11, 'IoT Dashboards with WebSockets',   'Development', 'Intermediate', 'Tuesday · 6:00 PM',   90,  3, 199, 'blue',  'Stream live sensor data from ESP32 to a React chart.', ''),
  (112, 12, 'Playwright E2E Testing',           'Development', 'Beginner',     'Wednesday · 7:30 PM', 60,  4, 119, 'teal',  'Write reliable browser tests for login and checkout flows.', ''),
  (113, 13, 'Database Normalization (1NF-3NF)',   'Development', 'Beginner',     'Thursday · 4:30 PM',  60,  6, 89,  'blue',  'Convert raw tables into clean 3NF relational schemas.', ''),
  (114, 14, 'Prototyping Micro-Interactions',   'Design',      'Intermediate', 'Friday · 5:00 PM',    60,  5, 139, 'gold',  'Animate cards, drawers, and transitions in Figma.', ''),
  (115, 15, 'Mobile UI with React Native',      'Development', 'Beginner',     'Saturday · 5:00 PM',  90,  4, 179, 'teal',  'Build your first cross-platform mobile screen.', ''),
  (116, 16, 'Docker for Student Projects',      'Development', 'Beginner',     'Sunday · 6:00 PM',    60,  5, 129, 'blue',  'Containerize a React frontend and SQL database.', ''),
  (117, 17, 'Sliding Window & Two Pointers',    'Development', 'Intermediate', 'Monday · 8:00 PM',    75,  6, 149, 'teal',  'Solve top array interview questions systematically.', ''),
  (118, 18, 'SEO & Growth for Startups',        'Career',      'All levels',   'Tuesday · 5:00 PM',   45,  8, 69,  'coral', 'Practical keyword research and landing page optimization.', ''),
  (119, 19, 'Accessible CSS & ARIA Patterns',   'Design',      'Intermediate', 'Wednesday · 6:00 PM', 60,  5, 99,  'gold',  'Build keyboard-friendly modals, tabs, and forms.', ''),
  (120, 20, 'AI Workflows for Productivity',    'Career',      'All levels',   'Saturday · 7:00 PM',  45,  10, 59, 'coral', 'Use AI assistants effectively for research and code reviews.', '');

-- ----------------------------------------------------------------------------
-- 10. SESSION BOOKINGS (22 rows) & REFUNDS (4 rows)
-- ----------------------------------------------------------------------------
INSERT INTO session_bookings (booking_id, session_id, student_id, booking_status, razorpay_payment_id, amount_paid) VALUES
  (501, 101, 2,  'Booked',    'pay_demo_501', 99.00),
  (502, 102, 1,  'Booked',    'pay_demo_502', 99.00),
  (503, 103, 1,  'Booked',    'pay_demo_503', 199.00),
  (504, 104, 5,  'Booked',    'pay_demo_504', 199.00),
  (505, 105, 1,  'Booked',    'pay_demo_505', 149.00),
  (506, 106, 2,  'Booked',    'pay_demo_506', 129.00),
  (507, 107, 1,  'Booked',    'pay_demo_507', 149.00),
  (508, 107, 5,  'Booked',    'pay_demo_508', 149.00),
  (509, 108, 3,  'Booked',    'pay_demo_509', 49.00),
  (510, 109, 13, 'Booked',    'pay_demo_510', 99.00),
  (511, 110, 4,  'Booked',    'pay_demo_511', 79.00),
  (512, 111, 7,  'Booked',    'pay_demo_512', 199.00),
  (513, 112, 19, 'Booked',    'pay_demo_513', 119.00),
  (514, 113, 9,  'Booked',    'pay_demo_514', 89.00),
  (515, 114, 6,  'Booked',    'pay_demo_515', 139.00),
  (516, 115, 12, 'Booked',    'pay_demo_516', 179.00),
  (517, 116, 5,  'Booked',    'pay_demo_517', 129.00),
  (518, 117, 3,  'Booked',    'pay_demo_518', 149.00),
  (519, 101, 6,  'Cancelled', 'pay_demo_519', 99.00),
  (520, 103, 7,  'Cancelled', 'pay_demo_520', 199.00),
  (521, 105, 12, 'Cancelled', 'pay_demo_521', 149.00),
  (522, 113, 18, 'Cancelled', 'pay_demo_522', 89.00);

INSERT INTO session_refunds (refund_id, booking_id, amount, status, expected_arrival) VALUES
  ('rfnd_demo_001', 519, 99.00,  'Completed',  '2-3 working days'),
  ('rfnd_demo_002', 520, 199.00, 'Processing', '2-3 working days'),
  ('rfnd_demo_003', 521, 149.00, 'Processing', '2-3 working days'),
  ('rfnd_demo_004', 522, 89.00,  'Completed',  '2-3 working days');

-- ----------------------------------------------------------------------------
-- 11. NOTIFICATIONS (20 rows)
-- ----------------------------------------------------------------------------
INSERT INTO notifications (recipient_user_id, title, body, type, is_read) VALUES
  (1,  'Welcome to Kairos',       'Complete your portfolio to stand out to local recruiters.', 'portfolio', TRUE),
  (1,  'Meeting link published',  'Meeting link is ready for Figma for first portfolios.',      'session',   FALSE),
  (2,  'Application accepted',    'Your application for UI/UX Design Intern was accepted.',     'application', FALSE),
  (3,  'Application accepted',    'Your application for Frontend Developer was accepted.',      'application', TRUE),
  (4,  'Application accepted',    'Your application for Campus Ambassador Lead was accepted.',  'application', FALSE),
  (5,  'Session booked',          'Payment successful — ₹149 paid for SQL Joins & Query Tuning.', 'session', FALSE),
  (6,  'Refund initiated',        'Your ₹99 refund (rfnd_demo_001) has been completed.',        'session',   TRUE),
  (7,  'Refund processing',       'Your ₹199 refund will arrive in 2-3 working hours.',         'session',   FALSE),
  (8,  'Application accepted',    'Your application for Social Media Reel Creator was accepted.', 'application', FALSE),
  (9,  'Application accepted',    'Your application for Python Data Annotator was accepted.',   'application', TRUE),
  (11, 'Application update',      'All vacancies for Marketplace Support Rep have been filled.', 'application', FALSE),
  (12, 'Application accepted',    'Your application for FinTech QA Tester was accepted.',       'application', FALSE),
  (14, 'Application update',      'Your application for UI/UX Design Intern was not accepted.', 'application', TRUE),
  (15, 'Application update',      'All vacancies for Python Data Annotator have been filled.',  'application', FALSE),
  (16, 'Application accepted',    'Your application for Junior Cloud Support was accepted.',    'application', FALSE),
  (17, 'Application accepted',    'Your application for React Curriculum Assistant was accepted.','application', FALSE),
  (19, 'Application accepted',    'Your application for Marketplace Support Rep was accepted.', 'application', TRUE),
  (21, 'New application received','Rahul Sharma applied for Frontend Developer.',               'application', FALSE),
  (22, 'New application received','Priya Nair applied for UI/UX Design Intern.',                'application', FALSE),
  (27, 'All Vacancies Filled',    'Python Data Annotator reached 0 vacancies and auto-paused.', 'application', TRUE);
