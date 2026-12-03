ClubConnect - ASP.NET Web Forms (.aspx) version
================================================
Saare .cshtml pages .aspx me convert ho gaye hain (Site.master / App.master = purane _Layout / _AppLayout).
URLs same hain (/Login, /Admin/Students, /ClubDetails?id=1 ...), HTML/CSS/JS same.

Run karne ke liye:
1. Visual Studio 2019/2022 (ASP.NET workload, .NET Framework 4.8) me ClubConnect.sln kholo.
2. F5 dabao (NuGet package auto-restore hota hai).
3. Database: first run pe (localdb)\MSSQLLocalDB me "ClubConnectDb" + saari tables + sample data
   apne aap ban jaati hai. Manual chahiye to ClubConnectWebForms\ClubConnectDb.sql SSMS me run karo.
   Full SQL Server use karna ho to Web.config me connection string badlo.
