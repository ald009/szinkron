using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.IO;

namespace KT_csapadek
{
    internal class Program
    {
        static void Main(string[] args)
        {
            //Kovács Tibor

            Console.WriteLine("Csapadék-statisztika");

            List <string> sr = File.ReadAllLines("csapadek.txt").ToList();

            Console.WriteLine($"Beolvasott adatok száma: {sr.Count()}");

            int osszes = 0;
            int leg = 0;
            foreach (var item in sr)
            {
                Console.Write($"{ item}, ");
                osszes += Convert.ToInt32(item);
                if (leg < Convert.ToInt32(item))
                {
                    leg = Convert.ToInt32(item);
                }
            }

            Console.WriteLine($"\nÁtlagos csapadékmennyiség: {Convert.ToDouble(osszes / sr.Count())}");

            Console.WriteLine($"Legnagyobb érték: {leg}");
       

        }
    }
}
