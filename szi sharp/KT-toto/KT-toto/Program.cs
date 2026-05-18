using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace KT_toto
{
    internal class Program
    {
        static void Main(string[] args)
        {

            //Kovács Tibor
            //2026.02.19.
            //Toto játék

            Console.WriteLine("Kovács Tibor\n2026.02.19.\nTotó 'játék' :)\n------------\n");

            Random rnd = new Random();
            string[] rand = new string[] { "1", "2", "x" };

            string[,] toto = new string[14, 4];

            string[] names = new string[] { "Chelsea - Arsenal", "Újpest - Kecskemét", "MTK - Puskás Akadémia", "DVSC - Fehérvár", "Diósgyőr - FTC", "Darmstadt - RB Leipzig", "Union Berlin - VfB Stuttgart", "Wolfsburg - Leverkusen", "Wolfsburg - Leverkusen", "Mainz - Bayern München", "Torino - Internazionale", "Sassuolo - Lazio", "Roma - Monza", "Milan - Juventus" };

            string[] tipp = new string[14];

            Console.WriteLine("\nTippeld meg a következő mérkőzéseket! (1, 2, x)\n");
            for (int i = 0; i < names.Length; i++)
            {
                Console.Write($"{i+1}. {names[i]}: ");
                tipp[i] = Console.ReadLine();
            }


            for (int i = 0; i < toto.GetLength(0); i++)
            {

                toto[i, 0] = $"{i + 1.ToString()}.";
                toto[i, 1] = names[i];
                toto[i, 2] = rand[rnd.Next(0, 3)];
            }

            Console.WriteLine("Sorszám         Meccs       Végeredmény       Tipp");

            for (int i = 0; i < toto.GetLength(0); i++)
            {
                for (int j = 0; j < toto.GetLength(1); j++)
                {
                    Console.Write($"{toto[i, j]} ");
                }
                Console.WriteLine("");

            }
        }
    }
}
