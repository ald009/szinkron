using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace KT_panelhaz
{
    internal class Program
    {
        static void Main(string[] args)
        {
            //Kovács Tibor 
            //2026.02.12
            //amőba

            Random rnd = new Random();
            

            Console.WriteLine("Kovács Tibor\n2026.02.12\nPanellakók\n--\n");


            int lakas = 0;
            int osszlako = 0;
            int szintlako = 0;
            int szintatlag = 0;
            int szintmin = 0;
            int[] szintmax = new int[];
            int[,] tomb = new int[10, 3];
            for (int i = 0; i < tomb.GetLength(0); i++)
            {
                for (int j = 0; j < tomb.GetLength(1); j++)
                {
                    tomb[i, j] = rnd.Next(0, 6);
                    lakas++;
                    Console.WriteLine($"{i+1}. emelet {lakas}. lakás - {tomb[i,j]} fő");
                }
            }
            Console.WriteLine("\nHányan laják a szinteket (sexrobot vigyázz):");
            for (int i = 0; i < tomb.GetLength(0); i++)
            {
                for (int j = 0; j < tomb.GetLength(1); j++)
                {
                    szintlako += tomb[i, j];
                    osszlako += tomb[i, j];
                }
                Console.WriteLine($"{i+1}. emelet lakók: {szintlako}");
                szintatlag += szintlako;
                if (szintmax <= szintmax)
                {
                    szintmax = i+1;
                }
                if (szintmin >= szintlako)
                {
                    szintmin = i+1;
                }


                szintlako = 0;
            }

            Console.WriteLine($"\nA panellakók száma összesen: {osszlako}");

            Console.WriteLine($"\nÁtlagosan a szinten lakók száma: {szintatlag/10}");

            Console.WriteLine($"\n");

        }
    }
}
