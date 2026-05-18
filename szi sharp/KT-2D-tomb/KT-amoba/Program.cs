using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace KT_amoba
{
    internal class Program
    {
        static void Main(string[] args)
        {

            //Kovács Tibor 
            //2026.02.12
            //amőba

            Random rnd = new Random();
            int act = 0;

            Console.WriteLine("Kovács Tibor\n2026.02.12\nDimenzióváltásokba lowkey\n-------------------------\n");

            int x = 0;
            int o = 0;
            int dot = 0;

            char[,] tomb = new char[20, 20];
            for (int i = 0; i < tomb.GetLength(0); i++)
            {
                for (int j = 0; j < tomb.GetLength(1); j++)
                {
                    act = rnd.Next(1, 4);

                    if (act == 1) { 
                        tomb[i, j] = '0';
                    }
                    else if (act == 2){ 
                        tomb[i, j] = 'X';
                    }
                    else { 
                        tomb[i, j] = '.';
                    }
                }
            }
            Console.WriteLine("\nA tömb elemei (sexrobot vigyázz):");
            for (int i = 0; i < tomb.GetLength(0); i++)
            {
                for (int j = 0; j < tomb.GetLength(1); j++)
                {
                    Console.Write($"{tomb[i, j],2} ");

                    if (tomb[i, j] == '0')
                    {
                        o++;
                    }
                    else if (tomb[i, j] == 'X')
                    {
                        x++;
                    }
                    else
                    {
                        dot++;
                    }
                }
                Console.WriteLine();
            }
            Console.WriteLine($"X: {x}db");
            Console.WriteLine($"0: {o}db");
            Console.WriteLine($".: {dot}db");
        }
    }
}
