-- ClubConnect database (SQL Server / LocalDB). Run this only if you want to create the DB manually;
-- the website also creates the same tables + data automatically on first run.
IF DB_ID(N'ClubConnectDb') IS NULL CREATE DATABASE [ClubConnectDb];
GO
USE [ClubConnectDb];
GO

IF OBJECT_ID(N'[Clubs]','U') IS NULL
CREATE TABLE [Clubs] (
  [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  [Name] NVARCHAR(MAX) NOT NULL,
  [Cat] NVARCHAR(MAX) NOT NULL,
  [Members] INT NOT NULL,
  [Role] NVARCHAR(MAX) NOT NULL,
  [Next] NVARCHAR(MAX) NOT NULL
);
GO
IF OBJECT_ID(N'[Events]','U') IS NULL
CREATE TABLE [Events] (
  [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  [Date] NVARCHAR(MAX) NOT NULL,
  [Title] NVARCHAR(MAX) NOT NULL,
  [By] NVARCHAR(MAX) NOT NULL,
  [Venue] NVARCHAR(MAX) NOT NULL,
  [Iso] NVARCHAR(MAX) NOT NULL,
  [Type] NVARCHAR(MAX) NOT NULL,
  [Past] BIT NOT NULL
);
GO
IF OBJECT_ID(N'[Students]','U') IS NULL
CREATE TABLE [Students] (
  [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  [Name] NVARCHAR(MAX) NOT NULL,
  [Sid] NVARCHAR(450) NOT NULL,
  [Email] NVARCHAR(MAX) NOT NULL,
  [Phone] NVARCHAR(MAX) NOT NULL,
  [Dept] NVARCHAR(MAX) NOT NULL,
  [Year] NVARCHAR(MAX) NOT NULL,
  [Clubs] INT NOT NULL,
  [Active] BIT NOT NULL
);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Students_Sid') CREATE UNIQUE INDEX [IX_Students_Sid] ON [Students]([Sid]);
GO
IF OBJECT_ID(N'[MembershipRequests]','U') IS NULL
CREATE TABLE [MembershipRequests] (
  [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  [Name] NVARCHAR(MAX) NOT NULL,
  [Sid] NVARCHAR(450) NOT NULL,
  [Club] NVARCHAR(MAX) NOT NULL,
  [Date] NVARCHAR(MAX) NOT NULL,
  [Msg] NVARCHAR(MAX) NOT NULL,
  [Status] NVARCHAR(MAX) NOT NULL
);
GO
IF OBJECT_ID(N'[AdminUsers]','U') IS NULL
CREATE TABLE [AdminUsers] (
  [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  [Name] NVARCHAR(MAX) NOT NULL,
  [Email] NVARCHAR(MAX) NOT NULL,
  [Phone] NVARCHAR(MAX) NOT NULL,
  [Office] NVARCHAR(MAX) NOT NULL
);
GO
IF OBJECT_ID(N'[Notifications]','U') IS NULL
CREATE TABLE [Notifications] (
  [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  [Title] NVARCHAR(MAX) NOT NULL,
  [Message] NVARCHAR(MAX) NOT NULL,
  [TimeAgo] NVARCHAR(MAX) NOT NULL,
  [Unread] BIT NOT NULL,
  [Category] NVARCHAR(MAX) NOT NULL
);
GO
IF OBJECT_ID(N'[Announcements]','U') IS NULL
CREATE TABLE [Announcements] (
  [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  [Priority] NVARCHAR(MAX) NOT NULL,
  [Title] NVARCHAR(MAX) NOT NULL,
  [Body] NVARCHAR(MAX) NOT NULL,
  [Audience] NVARCHAR(MAX) NOT NULL,
  [Info] NVARCHAR(MAX) NOT NULL,
  [Status] NVARCHAR(MAX) NOT NULL
);
GO
IF OBJECT_ID(N'[AdminClubs]','U') IS NULL
CREATE TABLE [AdminClubs] (
  [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  [Name] NVARCHAR(MAX) NOT NULL,
  [Cat] NVARCHAR(MAX) NOT NULL,
  [President] NVARCHAR(MAX) NOT NULL,
  [Desc] NVARCHAR(MAX) NOT NULL,
  [Mission] NVARCHAR(MAX) NOT NULL,
  [Day] NVARCHAR(MAX) NOT NULL,
  [Time] NVARCHAR(MAX) NOT NULL,
  [Loc] NVARCHAR(MAX) NOT NULL,
  [Advisor] NVARCHAR(MAX) NOT NULL,
  [Tags] NVARCHAR(MAX) NOT NULL,
  [Status] NVARCHAR(MAX) NOT NULL,
  [Created] NVARCHAR(MAX) NOT NULL,
  [Members] INT NOT NULL,
  [Max] INT NOT NULL
);
GO
IF OBJECT_ID(N'[AdminEvents]','U') IS NULL
CREATE TABLE [AdminEvents] (
  [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  [Title] NVARCHAR(MAX) NOT NULL,
  [Type] NVARCHAR(MAX) NOT NULL,
  [Club] NVARCHAR(MAX) NOT NULL,
  [Desc] NVARCHAR(MAX) NOT NULL,
  [Date] NVARCHAR(MAX) NOT NULL,
  [Time] NVARCHAR(MAX) NOT NULL,
  [Venue] NVARCHAR(MAX) NOT NULL,
  [Fee] NVARCHAR(MAX) NOT NULL,
  [Deadline] NVARCHAR(MAX) NOT NULL,
  [Tags] NVARCHAR(MAX) NOT NULL,
  [Status] NVARCHAR(MAX) NOT NULL,
  [Max] INT NOT NULL,
  [Regs] INT NOT NULL
);
GO

IF NOT EXISTS (SELECT 1 FROM [Clubs])
INSERT INTO [Clubs] ([Name],[Cat],[Members],[Role],[Next]) VALUES
(N'Robotics & AI Club',N'Technical',142,N'President',N'Tue, Mar 10 • 5:00 PM'),
(N'Varsity Athletics',N'Sports',320,N'Member',N'Thu, Mar 12 • 7:00 AM'),
(N'Dramatics Society',N'Cultural & Arts',95,N'Member',N'Mon, Mar 16 • 3:00 PM'),
(N'Coding Syndicate',N'Technical',410,N'Member',N'Wed, Mar 11 • 6:00 PM'),
(N'Acoustics & Orchestra',N'Cultural & Arts',84,N'Member',N''),
(N'Green Earth Club',N'Social Work',118,N'Member',N'Sat, Mar 21 • 10:00 AM'),
(N'Lens & Media Guild',N'Media & Press',72,N'Member',N''),
(N'Literary Circle',N'Cultural & Arts',63,N'Member',N''),
(N'Debate & Model UN',N'Social Work',110,N'Liaison',N'Fri, Mar 13 • 4:30 PM');
GO

IF NOT EXISTS (SELECT 1 FROM [Events])
INSERT INTO [Events] ([Date],[Title],[By],[Venue],[Iso],[Type],[Past]) VALUES
(N'MAR 20',N'Annual Tech Hackathon 2026',N'Robotics & AI Club',N'Main Seminar Hall',N'2026-03-20',N'competitions',0),
(N'APR 02',N'Spring Football Championship',N'Varsity Athletics',N'Main Arena',N'2026-04-02',N'competitions',0),
(N'APR 15',N'Exhibition of Fine Arts',N'Art Guild',N'Gallery Room 3B',N'2026-04-15',N'cultural',0),
(N'MAY 01',N'Spring Classical Evening',N'Acoustics Club',N'Auditorium Annex',N'2026-05-01',N'cultural',0),
(N'MAY 10',N'Green Canopy Plantation Drive',N'Green Earth Club',N'North Campus Grounds',N'2026-05-10',N'workshops',0),
(N'MAY 24',N'Youth Mock Parliament 2026',N'Debate Society',N'Conference Suite C',N'2026-05-24',N'competitions',0),
(N'FEB 10',N'Global Climate Summit Panel',N'Green Earth Club',N'Auditorium C',N'2026-02-10',N'workshops',1),
(N'FEB 18',N'Hamlet in Spring (Play)',N'Dramatics Society',N'Main Auditorium',N'2026-02-18',N'cultural',1);
GO

IF NOT EXISTS (SELECT 1 FROM [Students])
INSERT INTO [Students] ([Name],[Sid],[Email],[Phone],[Dept],[Year],[Clubs],[Active]) VALUES
(N'Radhika Mehta',N'ST-2024-912',N'radhika.mehta@univ.ac.in',N'+91 98250 47213',N'Computer Science',N'3rd',6,1),
(N'Krish Gayakwad',N'ST-2024-118',N'krish@univ.ac.in',N'+91 98240 11876',N'Mechanical Eng.',N'4th',3,1),
(N'Neel Panchasara',N'ST-2023-741',N'npanchasara@univ.ac.in',N'+91 97270 33418',N'Electrical Eng.',N'4th',1,0),
(N'Sakshi Thakkar',N'ST-2024-002',N'sthakkar@univ.ac.in',N'+91 99090 25671',N'Performing Arts',N'3rd',5,1),
(N'Dev Shah',N'ST-2024-415',N'dshah@univ.ac.in',N'+91 98980 76543',N'Sports Science',N'3rd',2,0),
(N'Ankit Patel',N'ST-2025-118',N'apatel@univ.ac.in',N'+91 90990 12345',N'Computer Science',N'2nd',2,1),
(N'Priya Patel',N'ST-2025-052',N'ppatel@univ.ac.in',N'+91 98791 56789',N'Performing Arts',N'2nd',1,1);
GO

IF NOT EXISTS (SELECT 1 FROM [MembershipRequests])
INSERT INTO [MembershipRequests] ([Name],[Sid],[Club],[Date],[Msg],[Status]) VALUES
(N'Radhika Mehta',N'ST-2024-912',N'Robotics & AI Club',N'Oct 14, 2026',N'Interested in AI computer vision labs and projects.',N'pending'),
(N'Ankit Patel',N'ST-2025-118',N'Varsity Athletics',N'Oct 13, 2026',N'Experienced varsity level striker.',N'pending'),
(N'Priya Patel',N'ST-2025-052',N'Dramatics Society',N'Oct 12, 2026',N'Keen on acting, took part in school theatre.',N'pending'),
(N'Neel Panchasara',N'ST-2023-741',N'Green Earth Club',N'Oct 12, 2026',N'Passionate about sustainable waste management.',N'pending'),
(N'Krish Gayakwad',N'ST-2024-118',N'Coding Syndicate',N'Oct 11, 2026',N'Looking forward to learning systems architecture.',N'pending'),
(N'Sakshi Thakkar',N'ST-2024-002',N'Lens & Media Guild',N'Oct 09, 2026',N'Have my own DSLR, keen on covering events.',N'approved'),
(N'Dev Shah',N'ST-2024-415',N'Varsity Athletics',N'Oct 08, 2026',N'Midfielder looking to join Spring championship.',N'rejected');
GO

IF NOT EXISTS (SELECT 1 FROM [AdminUsers])
INSERT INTO [AdminUsers] ([Name],[Email],[Phone],[Office]) VALUES
(N'Dr. Rajesh Sharma',N'rsharma@university.ac.in',N'+91 98250 11122',N'Dean Office 302A, Student Annex Block');
GO

IF NOT EXISTS (SELECT 1 FROM [Notifications])
INSERT INTO [Notifications] ([Title],[Message],[TimeAgo],[Unread],[Category]) VALUES
(N'New event proposed: Robotics Fall Expo',N'Robotics & AI Club scheduled a venue request for Oct 12th.',N'10 mins ago',1,N'clubs'),
(N'Urgent Change: Football Championship location',N'Varsity Athletics moved the match to Arena B.',N'42 mins ago',1,N'events'),
(N'Club dues payment received',N'Your semester payment of ₹500 for Coding Syndicate was processed.',N'2 hours ago',1,N'clubs'),
(N'Presidential Announcement: Coding Syndicate',N'A mandatory meeting is scheduled for Tuesday at 6 PM.',N'4 hours ago',1,N'clubs'),
(N'Your club request for ''Astronomy Club'' is approved',N'Faculty Advisor Dr. Iyer signed your proposal.',N'Yesterday',0,N'clubs'),
(N'RSVP Deadline Approaching: Fine Arts Gala',N'Only 12 hours left to confirm your attendance.',N'Yesterday',0,N'events'),
(N'Profile security update successful',N'Your login password was updated.',N'4 days ago',0,N'system'),
(N'Green Earth Club: Weekend tree planting drive',N'Meet at the main campus parking lot by 9 AM.',N'1 week ago',0,N'events');
GO

IF NOT EXISTS (SELECT 1 FROM [Announcements])
INSERT INTO [Announcements] ([Priority],[Title],[Body],[Audience],[Info],[Status]) VALUES
(N'Urgent Priority',N'Emergency Server Maintenance Scheduled for Club Portals',N'Access to student dashboards and event registrations will be unavailable on Friday from 2:00 AM to 4:00 AM. Plan accordingly.',N'All Registered Students & Club Admins',N'Published on Oct 14 • Active until Oct 18, 2026',N'active'),
(N'High Priority',N'Annual Budget Proposals - Submission Deadline Extended',N'The Student Union has extended the deadline to upload budget statements to October 25.',N'Club Presidents & Treasurers',N'Published on Oct 12 • Active until Oct 25, 2026',N'active'),
(N'Normal Priority',N'Welcome to Winter Semester Extra-Curricular Fair',N'Meet over 50+ student clubs at the main arena lobby. Sign-ups start this Monday at 10 AM.',N'Freshmen & All Active Students',N'Scheduled to publish Oct 18',N'scheduled'),
(N'Normal Priority',N'Mid-Term Exam Week: Club Activities Paused',N'All club meetings are paused during exam week and resume the following Monday.',N'All Registered Students',N'Expired on Sep 30, 2026',N'expired');
GO

IF NOT EXISTS (SELECT 1 FROM [AdminClubs])
INSERT INTO [AdminClubs] ([Name],[Cat],[President],[Desc],[Mission],[Day],[Time],[Loc],[Advisor],[Tags],[Status],[Created],[Members],[Max]) VALUES
(N'Robotics & AI Club',N'Technical',N'Radhika Mehta',N'',N'',N'Wednesday',N'17:00',N'Lab 404, Tech Wing',N'Dr. Arvind Joshi',N'',N'Active',N'Mar 15, 2024',142,150),
(N'Varsity Athletics',N'Sports',N'Aarav Desai',N'',N'',N'Thursday',N'07:00',N'Main Arena',N'',N'',N'Active',N'Jan 10, 2024',320,150),
(N'Dramatics Society',N'Cultural & Arts',N'Priya Patel',N'',N'',N'Monday',N'15:00',N'Auditorium Annex',N'',N'',N'Active',N'Feb 18, 2024',95,150),
(N'Green Earth Club',N'Social Service',N'Meera Joshi',N'',N'',N'Saturday',N'10:00',N'North Campus Grounds',N'',N'',N'Active',N'May 20, 2024',118,150),
(N'Coding Syndicate',N'Technical',N'Rahul Verma',N'',N'',N'Wednesday',N'17:00',N'Lab 3B, Tech Block',N'',N'',N'Active',N'Jun 02, 2024',250,150),
(N'Debate & MUN',N'Cultural',N'Ishita Nair',N'',N'',N'Friday',N'16:30',N'Conference Suite C',N'',N'',N'Active',N'Aug 14, 2024',84,150),
(N'Photography Guild',N'Arts & Media',N'Kunal Shah',N'',N'',N'Wednesday',N'17:00',N'',N'',N'',N'Pending',N'Oct 01, 2024',62,150),
(N'Chess Wizards',N'Technical',N'Vikram Singh',N'',N'',N'Wednesday',N'17:00',N'',N'',N'',N'Suspended',N'Dec 11, 2024',45,150);
GO

IF NOT EXISTS (SELECT 1 FROM [AdminEvents])
INSERT INTO [AdminEvents] ([Title],[Type],[Club],[Desc],[Date],[Time],[Venue],[Fee],[Deadline],[Tags],[Status],[Max],[Regs]) VALUES
(N'Annual Tech Hackathon 2026',N'Hackathon',N'Robotics & AI Club',N'',N'2026-03-20',N'09:00',N'Main Seminar Hall, Campus Annex',N'Free',N'2026-03-18',N'coding, ai',N'Active',120,142),
(N'Spring Football Championship',N'Tournament',N'Varsity Athletics',N'',N'2026-04-02',N'16:00',N'University Main Arena',N'Free',N'2026-03-30',N'sports',N'Active',400,320),
(N'Exhibition of Fine Arts',N'Exhibition',N'Dramatics Society',N'',N'2026-04-15',N'11:00',N'Gallery Room 3B, Design Block',N'Free',N'',N'art',N'Draft',150,95),
(N'Global Climate Summit Panel',N'Seminar',N'Green Earth Club',N'',N'2026-02-10',N'10:00',N'Auditorium C',N'Free',N'',N'climate',N'Completed',200,118);
GO
