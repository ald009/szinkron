using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace KT_halgazdasag
{
    internal class Program
    {

        static void atlagtom(double[] halakkk)
        {
            double suly = 0;
            for (int i = 0; i < halakkk.Length; i++)
            {
                suly += halakkk[i];

            }
            Console.WriteLine($"A halak átlagos tömege: {Math.Round(suly/100 , 3) } kg");
        }

        static void meretes(double[] halakkk)
        {
            bool a = true;
            for (int i = 0; i < halakkk.Length; i++)
            {   
               
                
                if (halakkk[i] < 0.5)
                {
                    Console.WriteLine($"Van méreten aluli hal! Az első ilyen: {i}. indexű: {Math.Round(halakkk[i],2)} kg-os.");
                    a = false;
                    break;
                }
                
            }

            if (a) { Console.WriteLine("Nincs méreten aluli hal!"); }

        }

        static void legnagyobb(double[] halakkk)
        {

            double n = 0;
            for (int i = 0; i < halakkk.Length; i++)
            {
               if (halakkk[i] > n)
                {
                    n = halakkk[i];
                }
            }
            Console.WriteLine($"A legnagyobb hal tömege: {Math.Round(n, 2)} kg.");
        }

        static void meretesarany(double[] halakkk)
        {
            int meretesek = 0;
            for (int i = 0; i < halakkk.Length; i++)
            {


                if (halakkk[i] > 0.5)
                {
                    meretesek++;
                }
            }
            Console.WriteLine($"A méretes halak aránya: {meretesek}.0%");
        }

        static void Main(string[] args)
        {
            Random rnd = new Random();


            double[] halak = new double[100];

           
            for (int i = 0; i < halak.Length; i++)
            {
                halak[i] = 0;
                while (halak[i] < 0.2) {
                    halak[i] = rnd.NextDouble() * 20;
                }

               
            }

            atlagtom(halak);
            meretes(halak);
            legnagyobb(halak);
            meretesarany(halak);
        }


    }
}
