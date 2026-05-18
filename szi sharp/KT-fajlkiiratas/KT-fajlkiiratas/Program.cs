using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;


namespace KT_fajlkiiratas
{
    internal class Program
    {
        static void Main(string[] args)
        {

            //kovacs tibor 2026.01.08.
            //feladat: fajlba iras

            Console.WriteLine("Kovács Tibor\n2026.01.08\n----------\n");

            StreamWriter ki = new StreamWriter("szuletes.txt",true, Encoding.Default);

            Console.Write("Add meg a beceneved: ");
            string becenev = Console.ReadLine();

            DateTime szuldatum = new DateTime(2007,09,27);

            ki.WriteLine($"{becenev} --> {szuldatum:d}");

            ki.Flush();
            ki.Close();

        }
    }
}
