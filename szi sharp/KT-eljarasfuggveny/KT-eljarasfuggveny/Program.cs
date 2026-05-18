using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading.Tasks;

namespace KT_eljarasfuggveny
{
    internal class Program
    {
        // nézzük át mégegyszer
        // neked van igazad
        // csár típusú változó
        //megöllek!
        //sexrobot
        //szúszá
        static void elvalaszto1()
        {
            for (int i = 0; i < Console.WindowWidth; i++)
            {
                Console.Write("-");
            }
            Console.WriteLine("");
        }

        static void elvalaszto2(string feladat)
        {

            for (int i = 0; i < Console.WindowWidth; i++)
            {
                Console.Write("-");
            }
            Console.WriteLine(feladat);
            
        }
        static void elvalaszto3(string feladat, char kap)
        {
            Console.WriteLine();
            Console.WriteLine(feladat);
            int szeles = 0;
            if (kap == 't')
            {
                szeles = Console.WindowWidth;
            }
            else if (kap == 'f')
            {
                szeles = Console.WindowWidth / 2;
            }
            else
            {
                Console.WriteLine("retard vagy");
            }

                for (int i = 0; i < szeles; i++)
                {
                    Console.Write("-");
                }
            Console.WriteLine();

        }

        static void kep() {
            Console.Write("  ");
            int elemszam = 50;
            for (int i = 1; i <= elemszam; i++)
            {
                Console.Write($"{i / 10}");
            }
            Console.WriteLine();
            Console.Write("  ");
            for (int i = 1; i <= elemszam; i++)
            {
                Console.Write(i % 10);   
            }
            Console.WriteLine();
            Console.Write("  ");
            for (int i = 1; i <= elemszam; i++)
            {
                Console.WriteLine($"{i / 10}{i % 10}");
            }

        }

        static void kepketto(int kap)
        {
            Console.Write("  ");
            
            for (int i = 1; i <= kap; i++)
            {
                Console.Write($"{i / 10}");
            }
            Console.WriteLine();
            Console.Write("  ");
            for (int i = 1; i <= kap; i++)
            {
                Console.Write(i % 10);
            }
            Console.WriteLine();
            Console.Write("  ");
            for (int i = 1; i <= kap; i++)
            {
                Console.WriteLine($"{i / 10}{i % 10}");
            }

        }

        static void fordit(string szoveg)
        {
            for (int i = szoveg.Length - 1; i >= 0; i--)
            {
                               Console.Write(szoveg[i]);
            }
            Console.WriteLine();
        }
        static void Main(string[] args)
        {

            // KT - eljarasafuggveny
            // 2025.03.12.

            Console.WriteLine("KT - eljarasafuggveny\n2025.03.12.\n-----------");

            #region 1

            elvalaszto1();
            #endregion 

            #region 2

            elvalaszto2("3. feladat");

            #endregion

            #region 3
            Console.WriteLine("Teli vagy fél? [t vagy f]");
            char valasz = Console.ReadKey().KeyChar;
            elvalaszto3("5. Feladat",valasz);

            #endregion

            #region 4
            kep();

            #endregion

            #region 5
            Console.WriteLine("Hány elem legyen a képen?");
            int elem = Convert.ToInt32(Console.ReadLine());
            kepketto(elem);
            #endregion

            #region 6
            Console.WriteLine("Mi legyen a szöveg?");
            string szoveg = Console.ReadLine();
            fordit(szoveg);
            #endregion
        }
    }
}
