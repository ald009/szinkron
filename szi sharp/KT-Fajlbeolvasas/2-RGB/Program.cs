using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.IO;
using System.Runtime.InteropServices;

namespace _2_RGB
{
    internal class Program
    {
        static void Main(string[] args)
        {

            //KT-Fajlbeolvasas-251204
            //2-RGB
            Console.WriteLine("KT-Fajlbeolvasas-251204\n2-RGB\n-----");
            List<string> sr = File.ReadAllLines("kep.txt", Encoding.Default).ToList();
            
            for (int i = 0; i < 50; i++)
            {

                Console.Write((i-(i%10))/10);
            }
            Console.WriteLine("");
            for (int i = 0; i < 50; i++)
            {
                Console.Write(i % 10);
            }
            Console.WriteLine("");

            int r = 0;
            int g = 0;
            int b = 0;
            int id = 0;
            foreach (string sor in sr)
            {
                string[] szinek = sor.Split(' ');
                r = Convert.ToInt32(szinek[0]);
                g = Convert.ToInt32(szinek[1]);
                b = Convert.ToInt32(szinek[2]);

                if (r == 255 & g == 255 & b == 255)
                {
                    Console.Write("F");
                }
                else if (r == 255 & g == 0 & b == 0)
                {
                    Console.Write("P");
                }
                else if (r == 255 & g == 255 & b == 0)
                {
                    Console.Write("B");
                }
                else if (r == 0 & g == 255 & b == 0)
                {
                    Console.Write("Z");
                }
                else if (r == 0 & g == 255 & b == 255)
                {
                    Console.Write("S");
                }
                else if (r == 0 & g == 0 & b == 255)
                {
                    Console.Write("K");
                }
                else if (r == 255 & g == 0 & b == 255)
                {
                    Console.Write("L");
                }

                else
                {
                    Console.Write("*");
                }


                if (id == 49)
                {
                    Console.WriteLine("");
                    id = 0;
                }
                else
                {
                    id++;
                }
                
            }
        }
    }
}
