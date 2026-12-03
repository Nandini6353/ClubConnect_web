using System;
using System.Collections.Generic;
using System.Linq;
namespace ClubConnect {
public class AEvent { public int Id{get;set;} public string Title{get;set;}=""; public string Type{get;set;}="Hackathon"; public string Club{get;set;}=""; public string Desc{get;set;}=""; public string Date{get;set;}=""; public string Time{get;set;}="09:00"; public string Venue{get;set;}=""; public string Fee{get;set;}="Free"; public string Deadline{get;set;}=""; public string Tags{get;set;}=""; public string Status{get;set;}="Active"; public int Max{get;set;}=100; public int Regs{get;set;} }
public static partial class Db {
  static List<AEvent> SeedAEvents() => new List<AEvent> {
    new AEvent{Id=1,Title="Annual Tech Hackathon 2026",Type="Hackathon",Club="Robotics & AI Club",Date="2026-03-20",Time="09:00",Venue="Main Seminar Hall, Campus Annex",Max=120,Regs=142,Deadline="2026-03-18",Tags="coding, ai"},
    new AEvent{Id=2,Title="Spring Football Championship",Type="Tournament",Club="Varsity Athletics",Date="2026-04-02",Time="16:00",Venue="University Main Arena",Max=400,Regs=320,Deadline="2026-03-30",Tags="sports"},
    new AEvent{Id=3,Title="Exhibition of Fine Arts",Type="Exhibition",Club="Dramatics Society",Date="2026-04-15",Time="11:00",Venue="Gallery Room 3B, Design Block",Max=150,Regs=95,Status="Draft",Tags="art"},
    new AEvent{Id=4,Title="Global Climate Summit Panel",Type="Seminar",Club="Green Earth Club",Date="2026-02-10",Time="10:00",Venue="Auditorium C",Max=200,Regs=118,Status="Completed",Tags="climate"} };
}
}
