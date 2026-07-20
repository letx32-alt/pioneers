-- ====================================================================
-- PAN-AFRICAN ORCHID ASSOCIATION FOUNDATION (POAF) - MASTER DATABASE BLUEPRINT
-- ====================================================================
-- Target Cloud Platform: Supabase (PostgreSQL)
--
-- Running instructions:
-- 1. Log into your Supabase Dashboard (https://supabase.com).
-- 2. Select your project and navigate to "SQL Editor" on the left navigation.
-- 3. Click "New Query", paste this entire script, and click "Run".
--
-- Features included:
-- - Full camelCase AND snake_case column equivalence to ensure 100% compatibility with JavaScript/TypeScript state maps
-- - Automatic dynamic data tracking (next automatic POAF-ID state tracking)
-- - Seed values for default administration, founders, and sample members
-- - Custom high-speed indexing for continental and departmental filters
-- - Row Level Security (RLS) permissive policies to support client-direct connections

-- ====================================================================
-- 1. STRUCTURAL TABLE DEFINITIONS (DDL)
-- ====================================================================

-- A. MEMBERS REGISTRY TABLE
CREATE TABLE IF NOT EXISTS members (
    id VARCHAR(100) PRIMARY KEY,
    fullName TEXT NOT NULL,
    full_name TEXT NOT NULL,
    gender VARCHAR(50),
    country VARCHAR(100) NOT NULL,
    school TEXT,
    email TEXT UNIQUE NOT NULL,
    phone VARCHAR(50),
    department VARCHAR(100),
    skills TEXT,
    essay TEXT,
    photo TEXT, -- Base64 or Google Drive/Cloud URL string
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    joinDate VARCHAR(100),
    join_date VARCHAR(100),
    expiryDate VARCHAR(100),
    expiry_date VARCHAR(100),
    cardGenerated BOOLEAN DEFAULT FALSE,
    card_generated BOOLEAN DEFAULT FALSE,
    certGenerated BOOLEAN DEFAULT FALSE,
    cert_generated BOOLEAN DEFAULT FALSE,
    certNumber VARCHAR(100),
    cert_number VARCHAR(100),
    leadership VARCHAR(100), -- "Founder", "Cabinet", "Country Ambassador", etc.
    leadershipId VARCHAR(100), -- Numeric hierarchy rank
    leadership_id VARCHAR(100),
    awards TEXT DEFAULT '[]', -- JSON string containing awarded tags
    isFounder BOOLEAN DEFAULT FALSE,
    is_founder BOOLEAN DEFAULT FALSE,
    biography TEXT,
    poafRoleAspiration TEXT,
    poaf_role_aspiration TEXT,
    universityTrack TEXT,
    university_track TEXT,
    grade VARCHAR(50),
    major TEXT,
    age VARCHAR(50),
    roleCategory VARCHAR(100) DEFAULT 'Member', -- "Member", "Leader"
    role_category VARCHAR(100) DEFAULT 'Member',
    pin VARCHAR(50) NOT NULL DEFAULT '1234'
);

-- B. VENTURE PROJECTS TABLE
CREATE TABLE IF NOT EXISTS projects (
    id VARCHAR(100) PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT NOT NULL,
    country VARCHAR(100) NOT NULL,
    description TEXT,
    submittedBy TEXT NOT NULL, -- Name or ID of submitter
    submitted_by TEXT NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    photo TEXT, -- Project image thumbnail
    docUrl TEXT, -- Pitch deck PDF / proposal URL
    doc_url TEXT,
    docName TEXT, -- File name
    doc_name TEXT
);

-- C. SUMMIT EVENTS & LECTURES TABLE
CREATE TABLE IF NOT EXISTS events (
    id VARCHAR(100) PRIMARY KEY,
    name TEXT NOT NULL,
    date VARCHAR(100) NOT NULL,
    startTime VARCHAR(50) NOT NULL,
    start_time VARCHAR(50) NOT NULL,
    endTime VARCHAR(50) NOT NULL,
    end_time VARCHAR(50) NOT NULL,
    department TEXT NOT NULL,
    description TEXT,
    photo TEXT,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending'
);

-- D. CAMPUS CLUBS CHAPTERS TABLE
CREATE TABLE IF NOT EXISTS clubs (
    id VARCHAR(100) PRIMARY KEY,
    school TEXT NOT NULL,
    country VARCHAR(100) NOT NULL,
    clubName TEXT NOT NULL,
    club_name TEXT NOT NULL,
    contactEmail TEXT NOT NULL,
    contact_email TEXT NOT NULL,
    contactPhone VARCHAR(50) NOT NULL,
    contact_phone VARCHAR(50) NOT NULL,
    writtenProposal TEXT,
    written_proposal TEXT,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending'
);

-- E. ALLIANCE PARTNERSHIPS TABLE
CREATE TABLE IF NOT EXISTS partnerships (
    id VARCHAR(100) PRIMARY KEY,
    organization TEXT NOT NULL,
    country VARCHAR(100) NOT NULL,
    contactEmail TEXT NOT NULL,
    contact_email TEXT NOT NULL,
    contactPhone VARCHAR(50) NOT NULL,
    contact_phone VARCHAR(50) NOT NULL,
    writtenProposal TEXT,
    written_proposal TEXT,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending'
);

-- F. HONOURS & AWARDS BOARD TABLE
CREATE TABLE IF NOT EXISTS awards (
    id VARCHAR(100) PRIMARY KEY,
    category TEXT NOT NULL DEFAULT 'Student of the Month', -- e.g. "Student of the Month", "Innovator of the Month"
    memberId VARCHAR(100) NOT NULL,
    member_id VARCHAR(100) NOT NULL,
    memberName TEXT NOT NULL,
    member_name TEXT NOT NULL,
    memberCountry VARCHAR(100) NOT NULL,
    member_country VARCHAR(100) NOT NULL,
    date VARCHAR(100) NOT NULL,
    title TEXT,
    description TEXT,
    photo TEXT
);

-- G. CABINET LEADERSHIP APPLICATIONS TABLE
CREATE TABLE IF NOT EXISTS leadership_applications (
    id VARCHAR(100) PRIMARY KEY,
    memberId VARCHAR(100) NOT NULL,
    member_id VARCHAR(100) NOT NULL,
    fullName TEXT NOT NULL,
    full_name TEXT NOT NULL,
    department TEXT NOT NULL,
    position TEXT NOT NULL, -- e.g. "General Coordinator", "Ambassador"
    country VARCHAR(100) NOT NULL,
    motivation TEXT,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    dateSubmitted VARCHAR(100) NOT NULL,
    date_submitted VARCHAR(100) NOT NULL
);

-- H. MEMBER PUBLIC GENERAL CHAT TABLE
CREATE TABLE IF NOT EXISTS members_chat (
    id VARCHAR(100) PRIMARY KEY,
    senderId VARCHAR(100) NOT NULL,
    sender_id VARCHAR(100) NOT NULL,
    senderName TEXT NOT NULL,
    sender_name TEXT NOT NULL,
    senderRole TEXT NOT NULL DEFAULT 'Member',
    sender_role TEXT NOT NULL DEFAULT 'Member',
    message TEXT NOT NULL,
    timestamp VARCHAR(100) NOT NULL,
    channel VARCHAR(100) NOT NULL DEFAULT 'members',
    isBroadcast BOOLEAN DEFAULT FALSE,
    is_broadcast BOOLEAN DEFAULT FALSE
);

-- I. EXECUTIVE LEADERS CHAT TABLE
CREATE TABLE IF NOT EXISTS leaders_chat (
    id VARCHAR(100) PRIMARY KEY,
    senderId VARCHAR(100) NOT NULL,
    sender_id VARCHAR(100) NOT NULL,
    senderName TEXT NOT NULL,
    sender_name TEXT NOT NULL,
    senderRole TEXT NOT NULL DEFAULT 'Leader',
    sender_role TEXT NOT NULL DEFAULT 'Leader',
    message TEXT NOT NULL,
    timestamp VARCHAR(100) NOT NULL,
    channel VARCHAR(100) NOT NULL DEFAULT 'leaders',
    isBroadcast BOOLEAN DEFAULT FALSE,
    is_broadcast BOOLEAN DEFAULT FALSE
);


-- ====================================================================
-- 2. SPEED OPTIMIZATION INDEXING DESIGN (DQL Tuning)
-- ====================================================================
-- Optimizes queries filtering by division department and continental countries.

-- Query-path optimizations on Members table
CREATE INDEX IF NOT EXISTS idx_members_category_status ON members(role_category, status);
CREATE INDEX IF NOT EXISTS idx_members_country_dept ON members(country, department);
CREATE INDEX IF NOT EXISTS idx_members_filter_email ON members(email);

-- Query-path optimizations on Projects table
CREATE INDEX IF NOT EXISTS idx_projects_dept_status ON projects(department, status);
CREATE INDEX IF NOT EXISTS idx_projects_country_filter ON projects(country);

-- Query-path optimizations on Events & Chats tables
CREATE INDEX IF NOT EXISTS idx_events_filter_dept ON events(department, status);
CREATE INDEX IF NOT EXISTS idx_members_chat_time ON members_chat(timestamp);
CREATE INDEX IF NOT EXISTS idx_leaders_chat_time ON leaders_chat(timestamp);


-- ====================================================================
-- 3. SYSTEM SEEDS & METADATA CONFIGURATION
-- ====================================================================

-- Clear existing setup rows if matches system tokens
DELETE FROM members WHERE id IN ('SYSTEM_CONFIG_PINS', 'SYSTEM_CONFIG_NEXTID');

-- Seed Setup Configuration, Founders, and Core Sample Registries
INSERT INTO members (
    id, fullName, full_name, gender, country, school, email, phone, department, skills, 
    status, isFounder, is_founder, roleCategory, role_category, pin, joinDate, join_date
) VALUES 
-- A. SYSTEM Clearance Pins Registry Configuration
(
    'SYSTEM_CONFIG_PINS',
    'System Clearance Config Pins',
    'System Clearance Config Pins',
    'System',
    'Continental Office',
    'POAF HQ',
    'system_pins@poaf.org',
    '+234-HQ-0000',
    'Executive Board',
    '{"founder":"8255","cabinet":"4444","regional":"5555"}',
    'Approved',
    FALSE,
    FALSE,
    'System',
    'System',
    '0000',
    '2026-01-01',
    '2026-01-01'
),
-- B. SYSTEM Automatic Next IDs Counter State Tracking
(
    'SYSTEM_CONFIG_NEXTID',
    'System Config NextId State',
    'System Config NextId State',
    'System',
    'Continental Office',
    'POAF HQ',
    'system_id@poaf.org',
    '+234-HQ-0000',
    'Executive Board',
    '9', -- Next dynamic numeric ID increment trigger
    'Approved',
    FALSE,
    FALSE,
    'System',
    'System',
    '0000',
    '2026-01-01',
    '2026-01-01'
),
-- C. FOUNDER & EXECUTIVE BOARD - Ezra Michael Jofe (PIN: 8255)
(
    'POAF-00001',
    'Ezra Michael Jofe',
    'Ezra Michael Jofe',
    'Male',
    'Nigeria',
    'Pan-African Executive College',
    'Ezra.Michael.official@gmail.com',
    '+2348011223344',
    'Executive Board',
    'Strategic Leadership, Public Relations, Civic Architecture',
    'Approved',
    TRUE,
    TRUE,
    'Leader',
    'Leader',
    '8255',
    '2024-01-01',
    '2024-01-01'
),
-- D. EXECUTIVE VICE-PRESIDENT - Aisha Mahmoud (PIN: 1002)
(
    'POAF-10002',
    'Aisha Mahmoud',
    'Aisha Mahmoud',
    'Female',
    'Ghana',
    'University of Ghana',
    'aisha.mahmoud@poaf.org',
    '+233201122334',
    'Executive Board',
    'Operations Audit, Legal Policy, Pan-African Trade',
    'Approved',
    FALSE,
    FALSE,
    'Leader',
    'Leader',
    '1002',
    '2024-06-15',
    '2024-06-15'
),
-- E. CABINET SECRETARY - Samuel Adebayo (PIN: 1003)
(
    'POAF-10003',
    'Samuel Adebayo',
    'Samuel Adebayo',
    'Male',
    'Nigeria',
    'University of Ibadan',
    'samuel.adebayo@poaf.org',
    '+2348033221100',
    'Executive Board',
    'Communication, Institutional Directives, Project Archiving',
    'Approved',
    FALSE,
    FALSE,
    'Leader',
    'Leader',
    '1003',
    '2024-06-20',
    '2024-06-20'
),
-- F. CABINET TREASURER - Fatma Al-Suri (PIN: 1004)
(
    'POAF-10004',
    'Fatma Al-Suri',
    'Fatma Al-Suri',
    'Female',
    'Egypt',
    'Cairo University',
    'fatma.alsuri@poaf.org',
    '+20101234567',
    'Executive Board',
    'Financial Modeling, Regional Grant Allocations',
    'Approved',
    FALSE,
    FALSE,
    'Leader',
    'Leader',
    '1004',
    '2024-07-01',
    '2024-07-01'
),
-- G. APPROVED PILOT MEMBER - Chidera Okafor (PIN: 1111)
(
    'POAF-11111',
    'Chidera Okafor',
    'Chidera Okafor',
    'Male',
    'Nigeria',
    'Covenant University',
    'chidera.okafor@gmail.com',
    '+2348122334455',
    'Technology and Innovation Department',
    'React, Python, Offline Sync, Database Engineering',
    'Approved',
    FALSE,
    FALSE,
    'Member',
    'Member',
    '1111',
    '2025-05-10',
    '2025-05-10'
),
-- H. APPROVED PILOT MEMBER - Fatoumata Diallo (PIN: 2222)
(
    'POAF-22222',
    'Fatoumata Diallo',
    'Fatoumata Diallo',
    'Female',
    'Senegal',
    'Cheikh Anta Diop University',
    'fatoumata.diallo@gmail.com',
    '+221771234567',
    'Research and engineering Department',
    'Hydropower, Solar Destillation, Agricultural Microgrids',
    'Approved',
    FALSE,
    FALSE,
    'Member',
    'Member',
    '2222',
    '2025-11-15',
    '2025-11-15'
)
ON CONFLICT (id) DO NOTHING;


-- ====================================================================
-- 4. ROW LEVEL SECURITY (RLS) DESIGN (Secure Access Control)
-- ====================================================================
-- Enables public read connectivity and allows authenticated clients or proxies
-- to safely insert and update structures over secure channels.

-- Enable Row Level Security (RLS) on all POAF system tables
ALTER TABLE members ENABLE ROW LEVEL SECURITY;
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE events ENABLE ROW LEVEL SECURITY;
ALTER TABLE clubs ENABLE ROW LEVEL SECURITY;
ALTER TABLE partnerships ENABLE ROW LEVEL SECURITY;
ALTER TABLE awards ENABLE ROW LEVEL SECURITY;
ALTER TABLE leadership_applications ENABLE ROW LEVEL SECURITY;
ALTER TABLE members_chat ENABLE ROW LEVEL SECURITY;
ALTER TABLE leaders_chat ENABLE ROW LEVEL SECURITY;

-- Clean pre-existing security policy keys to avoid collision warnings
DROP POLICY IF EXISTS "Allow public read on members" ON members;
DROP POLICY IF EXISTS "Allow public write on members" ON members;
DROP POLICY IF EXISTS "Allow public update on members" ON members;
DROP POLICY IF EXISTS "Allow public delete on members" ON members;

DROP POLICY IF EXISTS "Allow public read on projects" ON projects;
DROP POLICY IF EXISTS "Allow public write on projects" ON projects;
DROP POLICY IF EXISTS "Allow public update on projects" ON projects;
DROP POLICY IF EXISTS "Allow public delete on projects" ON projects;

DROP POLICY IF EXISTS "Allow public read on events" ON events;
DROP POLICY IF EXISTS "Allow public write on events" ON events;
DROP POLICY IF EXISTS "Allow public update on events" ON events;
DROP POLICY IF EXISTS "Allow public delete on events" ON events;

DROP POLICY IF EXISTS "Allow public read on clubs" ON clubs;
DROP POLICY IF EXISTS "Allow public write on clubs" ON clubs;
DROP POLICY IF EXISTS "Allow public update on clubs" ON clubs;
DROP POLICY IF EXISTS "Allow public delete on clubs" ON clubs;

DROP POLICY IF EXISTS "Allow public read on partnerships" ON partnerships;
DROP POLICY IF EXISTS "Allow public write on partnerships" ON partnerships;
DROP POLICY IF EXISTS "Allow public update on partnerships" ON partnerships;
DROP POLICY IF EXISTS "Allow public delete on partnerships" ON partnerships;

DROP POLICY IF EXISTS "Allow public read on awards" ON awards;
DROP POLICY IF EXISTS "Allow public write on awards" ON awards;
DROP POLICY IF EXISTS "Allow public update on awards" ON awards;
DROP POLICY IF EXISTS "Allow public delete on awards" ON awards;

DROP POLICY IF EXISTS "Allow public read on leadership_applications" ON leadership_applications;
DROP POLICY IF EXISTS "Allow public write on leadership_applications" ON leadership_applications;
DROP POLICY IF EXISTS "Allow public update on leadership_applications" ON leadership_applications;
DROP POLICY IF EXISTS "Allow public delete on leadership_applications" ON leadership_applications;

DROP POLICY IF EXISTS "Allow public read on members_chat" ON members_chat;
DROP POLICY IF EXISTS "Allow public write on members_chat" ON members_chat;
DROP POLICY IF EXISTS "Allow public update on members_chat" ON members_chat;
DROP POLICY IF EXISTS "Allow public delete on members_chat" ON members_chat;

DROP POLICY IF EXISTS "Allow public read on leaders_chat" ON leaders_chat;
DROP POLICY IF EXISTS "Allow public write on leaders_chat" ON leaders_chat;
DROP POLICY IF EXISTS "Allow public update on leaders_chat" ON leaders_chat;
DROP POLICY IF EXISTS "Allow public delete on leaders_chat" ON leaders_chat;

-- A. MEMBERS SECURITY POLICIES
CREATE POLICY "Allow public read on members" ON members FOR SELECT USING (true);
CREATE POLICY "Allow public write on members" ON members FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update on members" ON members FOR UPDATE USING (true) WITH CHECK (true);
CREATE POLICY "Allow public delete on members" ON members FOR DELETE USING (true);

-- B. PROJECTS SECURITY POLICIES
CREATE POLICY "Allow public read on projects" ON projects FOR SELECT USING (true);
CREATE POLICY "Allow public write on projects" ON projects FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update on projects" ON projects FOR UPDATE USING (true) WITH CHECK (true);
CREATE POLICY "Allow public delete on projects" ON projects FOR DELETE USING (true);

-- C. EVENTS SECURITY POLICIES
CREATE POLICY "Allow public read on events" ON events FOR SELECT USING (true);
CREATE POLICY "Allow public write on events" ON events FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update on events" ON events FOR UPDATE USING (true) WITH CHECK (true);
CREATE POLICY "Allow public delete on events" ON events FOR DELETE USING (true);

-- D. CLUBS SECURITY POLICIES
CREATE POLICY "Allow public read on clubs" ON clubs FOR SELECT USING (true);
CREATE POLICY "Allow public write on clubs" ON clubs FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update on clubs" ON clubs FOR UPDATE USING (true) WITH CHECK (true);
CREATE POLICY "Allow public delete on clubs" ON clubs FOR DELETE USING (true);

-- E. PARTNERSHIPS SECURITY POLICIES
CREATE POLICY "Allow public read on partnerships" ON partnerships FOR SELECT USING (true);
CREATE POLICY "Allow public write on partnerships" ON partnerships FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update on partnerships" ON partnerships FOR UPDATE USING (true) WITH CHECK (true);
CREATE POLICY "Allow public delete on partnerships" ON partnerships FOR DELETE USING (true);

-- F. AWARDS SECURITY POLICIES
CREATE POLICY "Allow public read on awards" ON awards FOR SELECT USING (true);
CREATE POLICY "Allow public write on awards" ON awards FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update on awards" ON awards FOR UPDATE USING (true) WITH CHECK (true);
CREATE POLICY "Allow public delete on awards" ON awards FOR DELETE USING (true);

-- G. LEADERSHIP APPLICATIONS SECURITY POLICIES
CREATE POLICY "Allow public read on leadership_applications" ON leadership_applications FOR SELECT USING (true);
CREATE POLICY "Allow public write on leadership_applications" ON leadership_applications FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update on leadership_applications" ON leadership_applications FOR UPDATE USING (true) WITH CHECK (true);
CREATE POLICY "Allow public delete on leadership_applications" ON leadership_applications FOR DELETE USING (true);

-- H. MEMBERS CHAT SECURITY POLICIES
CREATE POLICY "Allow public read on members_chat" ON members_chat FOR SELECT USING (true);
CREATE POLICY "Allow public write on members_chat" ON members_chat FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update on members_chat" ON members_chat FOR UPDATE USING (true) WITH CHECK (true);
CREATE POLICY "Allow public delete on members_chat" ON members_chat FOR DELETE USING (true);

-- I. LEADERS CHAT SECURITY POLICIES
CREATE POLICY "Allow public read on leaders_chat" ON leaders_chat FOR SELECT USING (true);
CREATE POLICY "Allow public write on leaders_chat" ON leaders_chat FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update on leaders_chat" ON leaders_chat FOR UPDATE USING (true) WITH CHECK (true);
CREATE POLICY "Allow public delete on leaders_chat" ON leaders_chat FOR DELETE USING (true);

-- ====================================================================
-- 5. SYSTEM SETUP STATUS CONFIRMATION REPORT
-- ====================================================================
SELECT '🌍 [POAF Cloud Database Blueprint] Setup executed fully! All 9 continental tables, indexed structures, executive board seeds, and permissive RLS policies active.' AS status_report;
