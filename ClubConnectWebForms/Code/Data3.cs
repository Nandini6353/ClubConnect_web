using System;
using System.Collections.Generic;
using System.Linq;
namespace ClubConnect {
public class Ann { public int Id{get;set;} public string Priority{get;set;}="Normal Priority"; public string Title{get;set;}=""; public string Body{get;set;}=""; public string Audience{get;set;}="All Registered Students"; public string Info{get;set;}=""; public string Status{get;set;}="active"; }
public class AClub { public int Id{get;set;} public string Name{get;set;}=""; public string Cat{get;set;}="Technical"; public string President{get;set;}=""; public string Desc{get;set;}=""; public string Mission{get;set;}=""; public string Day{get;set;}="Wednesday"; public string Time{get;set;}="17:00"; public string Loc{get;set;}=""; public string Advisor{get;set;}=""; public string Tags{get;set;}=""; public string Status{get;set;}="Active"; public string Created{get;set;}=""; public int Members{get;set;} public int Max{get;set;}=150; }
public static partial class Db {
  static List<Ann> SeedAnns() => new List<Ann> {
    new Ann{Id=1,Priority="Urgent Priority",Title="Emergency Server Maintenance Scheduled for Club Portals",Body="Access to student dashboards and event registrations will be unavailable on Friday from 2:00 AM to 4:00 AM. Plan accordingly.",Audience="All Registered Students & Club Admins",Info="Published on Oct 14 • Active until Oct 18, 2026"},
    new Ann{Id=2,Priority="High Priority",Title="Annual Budget Proposals - Submission Deadline Extended",Body="The Student Union has extended the deadline to upload budget statements to October 25.",Audience="Club Presidents & Treasurers",Info="Published on Oct 12 • Active until Oct 25, 2026"},
    new Ann{Id=3,Priority="Normal Priority",Title="Welcome to Winter Semester Extra-Curricular Fair",Body="Meet over 50+ student clubs at the main arena lobby. Sign-ups start this Monday at 10 AM.",Audience="Freshmen & All Active Students",Info="Scheduled to publish Oct 18",Status="scheduled"},
    new Ann{Id=4,Priority="Normal Priority",Title="Mid-Term Exam Week: Club Activities Paused",Body="All club meetings are paused during exam week and resume the following Monday.",Audience="All Registered Students",Info="Expired on Sep 30, 2026",Status="expired"} };
  static List<AClub> SeedAClubs() => new List<AClub> {
    new AClub{Id=1,Name="Robotics & AI Club",Cat="Technical",President="Radhika Mehta",Members=142,Created="Mar 15, 2024",Advisor="Dr. Arvind Joshi",Loc="Lab 404, Tech Wing"},
    new AClub{Id=2,Name="Varsity Athletics",Cat="Sports",President="Aarav Desai",Members=320,Created="Jan 10, 2024",Day="Thursday",Time="07:00",Loc="Main Arena"},
    new AClub{Id=3,Name="Dramatics Society",Cat="Cultural & Arts",President="Priya Patel",Members=95,Created="Feb 18, 2024",Day="Monday",Time="15:00",Loc="Auditorium Annex"},
    new AClub{Id=4,Name="Green Earth Club",Cat="Social Service",President="Meera Joshi",Members=118,Created="May 20, 2024",Day="Saturday",Time="10:00",Loc="North Campus Grounds"},
    new AClub{Id=5,Name="Coding Syndicate",Cat="Technical",President="Rahul Verma",Members=250,Created="Jun 02, 2024",Loc="Lab 3B, Tech Block"},
    new AClub{Id=6,Name="Debate & MUN",Cat="Cultural",President="Ishita Nair",Members=84,Created="Aug 14, 2024",Day="Friday",Time="16:30",Loc="Conference Suite C"},
    new AClub{Id=7,Name="Photography Guild",Cat="Arts & Media",President="Kunal Shah",Members=62,Created="Oct 01, 2024",Status="Pending"},
    new AClub{Id=8,Name="Chess Wizards",Cat="Technical",President="Vikram Singh",Members=45,Created="Dec 11, 2024",Status="Suspended"} };
}
}
