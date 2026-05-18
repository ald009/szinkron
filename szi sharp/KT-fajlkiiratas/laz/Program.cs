using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.IO;

namespace laz
{
    internal class Program
    {
        static void Main(string[] args)
        {

            //kovacs tibor 2026.01.08.
            //feladat: laz

            Console.WriteLine("Kovács Tibor\n2026.01.08\n----------\n");

            List<string> meresek = File.ReadAllLines(@"K:\\Kovács Dénes\\Tantárgyak\\Asztali alkalmazások fejlesztése-11.D-S1\\Láz\\meresek.csv").ToList();
            int hoem = 0;
            double legmagasabb = 0;
            double ingas = 0;
            bool volt   = false;
            double osszes = 0;
            List<double> ertekek = new List<double>();
            foreach (var meres in meresek)
            {
                string[] adatok = meres.Split('\t');

                if (ingas < (meresek.Max() - meresek.Min()))
                {

                    ingas = (meresek.Max() - meresek.Min());
                }
                
                foreach (var nig in adatok)
                {
                    ertekek.Add(Convert.ToDouble(nig));
       
                }
                
                foreach (var ertek in ertekek)
                {
                    if (ertek > 37.5)
                    {
                        hoem++;
                    }
                    if (ertek > legmagasabb)
                    {
                        legmagasabb = Convert.ToDouble(ertek);
                    }

                    
                    if (ertek > 40)
                    {
                        volt = true;
                    }


                    osszes = osszes + Convert.ToDouble(ertek);

                    Console.WriteLine(ertek);
                }
            }

            Console.WriteLine($"{hoem} alkalommal volt láza vagy hőemelkedése");
            Console.WriteLine($"A legmagasabb hőmérséklet: {legmagasabb}");

            if (volt)
            {
                Console.WriteLine("Volt 40 fok feletti láz");
            }
            else
            {
                Console.WriteLine("Nem volt 40 fok feletti láz");
            }

            Console.WriteLine($"A mérések átlaga = {osszes/meresek.Count()} fok");

            Console.WriteLine($"A legnagyonbb eltérés: {ingas}");






        }
    }
}
