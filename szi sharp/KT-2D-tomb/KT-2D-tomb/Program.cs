using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace KT_2D_tomb
{
    internal class Program
    {
        static void Main(string[] args)
        {
            //Kovács Tibor 
            //2026.02.12
            //dimenzióváltás

            Random rnd = new Random();

            Console.WriteLine("Kovács Tibor\n2026.02.12\nDimenzióváltásokba lowkey\n-------------------------\n");

            int[,] tomb = new int[5, 5];
            for (int i = 0; i < tomb.GetLength(0); i++)
            {
                for (int j = 0; j < tomb.GetLength(1); j++)
                {
                    tomb[i, j] = rnd.Next(1, 100);
                }
            }
            Console.WriteLine("\nA tömb elemei:");
            for (int i = 0; i < tomb.GetLength(0); i++)
            {
                for (int j = 0; j < tomb.GetLength(1); j++)
                {
                    Console.Write($"{tomb[i, j],2} ");
                }
                Console.WriteLine();
            }
        }
    }
}
