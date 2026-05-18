using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.IO;

namespace _1_DNS
{
    internal class Program
    {
        static void Main(string[] args)
        {
            //KT-Fajlbeolvasas-251204
            //1-DNS

            Console.WriteLine("KT-Fajlbeolvasas-251204\n1-DNS\n-----");

            List<string> sr = File.ReadAllLines("bsa.txt", Encoding.Default).ToList();
            char[] bazis = new char[1000];
            int i = 0;
   
            foreach(string sor in sr)
            {
                bazis[i] = Convert.ToChar(sor);
                i++;
            }
            i--;
            for (int j = i; j >= 0; j--)
            {
                Console.Write(bazis[j]);


            }




        }
    }
}
