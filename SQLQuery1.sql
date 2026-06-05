using Microsoft.EntityFrameworkCore;

namespace CompanyProjects
{
    public class Company
    {
        public int Id { get; set; }

        public string Name { get; set; }

        public List<Employee> Employees { get; set; } = new();
    }

    public class Employee
    {
        public int Id { get; set; }

        public string Name { get; set; }

        public int CompanyId { get; set; }

        public Company Company { get; set; }

        public List<Project> Projects { get; set; } = new();
    }

    public class Project
    {
        public int Id { get; set; }

        public string Name { get; set; }

        public List<Employee> Employees { get; set; } = new();
    }

    public class ApplicationContext : DbContext
    {
        public DbSet<Company> Companies { get; set; }

        public DbSet<Employee> Employees { get; set; }

        public DbSet<Project> Projects { get; set; }

        protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        {
            optionsBuilder.UseSqlServer(
                "Server=.;Database=CompanyDB;Trusted_Connection=True;TrustServerCertificate=True");

            optionsBuilder.LogTo(Console.WriteLine);
        }
    }

    internal class Program
    {
        static void Main(string[] args)
        {
            using (ApplicationContext db = new ApplicationContext())
            {
                db.Database.EnsureCreated();

                if (!db.Companies.Any())
                {
                    Company company1 = new Company
                    {
                        Name = "Microsoft"
                    };

                    Company company2 = new Company
                    {
                        Name = "Google"
                    };

                    Employee emp1 = new Employee
                    {
                        Name = "Tom",
                        Company = company1
                    };

                    Employee emp2 = new Employee
                    {
                        Name = "Bob",
                        Company = company1
                    };

                    Employee emp3 = new Employee
                    {
                        Name = "Alice",
                        Company = company2
                    };

                    Project project1 = new Project
                    {
                        Name = "Online Shop"
                    };

                    Project project2 = new Project
                    {
                        Name = "Website"
                    };

                    Project project3 = new Project
                    {
                        Name = "Mobile App"
                    };

                    emp1.Projects.Add(project1);
                    emp1.Projects.Add(project2);

                    emp2.Projects.Add(project1);
                    emp2.Projects.Add(project3);

                    emp3.Projects.Add(project2);

                    db.Companies.Add(company1);
                    db.Companies.Add(company2);

                    db.Employees.Add(emp1);
                    db.Employees.Add(emp2);
                    db.Employees.Add(emp3);

                    db.Projects.Add(project1);
                    db.Projects.Add(project2);
                    db.Projects.Add(project3);

                    db.SaveChanges();
                }

                string companyName = "Microsoft";

                var projects = db.Projects
                    .Where(p => p.Employees
                    .Any(e => e.Company.Name == companyName))
                    .ToList();

                Console.WriteLine("Projects of company " + companyName + ":");

                foreach (var project in projects)
                {
                    Console.WriteLine(project.Name);
                }
            }
        }
    }
}