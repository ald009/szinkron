using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Xml;

namespace KT_OOP
{
    class Tortek {
        public int szamlalo;
        public int nevezo;

        public void tortetbeker()
        {
            Console.Write("Add meg a számláló értékét: ");
            this.szamlalo = Convert.ToInt32(Console.ReadLine());
            Console.Write("Add meg a nevező értékét: ");
            this.nevezo = Convert.ToInt32(Console.ReadLine());
           
        }
        /*
        public int tortetszamol()
        {
            return this.szamlalo / this.nevezo;
        }
        */
        public int tortetszamol2(char muvelet)
        {

            switch (muvelet)
            {
                case '+':
                    return this.szamlalo += this.nevezo;
                case '-':
                    return this.szamlalo -= this.nevezo;
                case '*':
                    return this.szamlalo *= this.nevezo;
                case '/':
                    if (this.nevezo == 0)
                    {
                        Console.WriteLine("Híbás művelet! Nem lehet nullával osztani!");
                        return 0;
                        break;
                    }
                    return this.szamlalo /= this.nevezo;

                default:
                    Console.WriteLine("Híbás műveleti jel!");
                    return 0;
                    break;
            }
            
        }

        public void tortetkiir()
        {
            Console.WriteLine($"Számláló: {this.szamlalo}\nNevező: {this.nevezo}\nEredmény: {tortetszamol()}");
        }
    };
    internal class Program
    {

        static void Main(string[] args)
        {

            // Kovács Tibor
            //2026.04.16.
            Console.WriteLine("Kovács Tibor\nSexrobot mészárlás\n2026.04.16\n----------");
            /*
            Tortek tort1 = new Tortek();
            tort1.szamlalo = 12;
            tort1.nevezo = 6;
            tort1.tortetkiir();


            Tortek tort2 = new Tortek();
            tort2.tortetbeker();
            tort2.tortetkiir();

            */

            List<Tortek> tortek = new List<Tortek>();
            Random rnd = new Random();
            for (int i = 0; i < 5; i++)
            {
                Tortek tort = new Tortek();
                tort.szamlalo = rnd.Next(1, 100);
                tort.nevezo = rnd.Next(1, 100);
                tortek.Add(tort);
            }
            foreach (Tortek tort in tortek)
            {
                tort.tortetkiir();
                Console.WriteLine("--------------");
            }

            ArrayList atortek = new ArrayList();

            Tortek tort3 = new Tortek();
            tort3.tortetbeker();
            atortek.Add(tort3);

            Tortek tort4 = new Tortek();
            tort4.tortetbeker();
            atortek.Add(tort4);

            foreach (Tortek tort in atortek)
            {
                tort.tortetszamol2('+');
                Console.WriteLine("--------------");
            }
        }
    }
}
