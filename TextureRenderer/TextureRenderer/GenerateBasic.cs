using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace TextureRenderer
{
    public partial class Form1 : Form
    {
        private void GenerateBasic()
        {
            Bitmap tiny = new Bitmap(16, 16);
            using (Graphics g = Graphics.FromImage(tiny))
            {
                g.FillRectangle(hull, 0, 0, 16, 16);

                DrawRivet(g, 1, 1);
                DrawRivet(g, 5, 1);
                DrawRivet(g, 9, 1);
                DrawRivet(g, 13, 1);

                DrawRivet(g, 1, 5);
                DrawRivet(g, 13, 5);
                DrawRivet(g, 1, 9);
                DrawRivet(g, 13, 9);

                DrawRivet(g, 1, 13);
                DrawRivet(g, 5, 13);
                DrawRivet(g, 9, 13);
                DrawRivet(g, 13, 13);
            }
            (textureGroupBox.Controls.Find("_1x1", true).First() as ImageDisplay).Image = tiny;            

            Bitmap longer = new Bitmap(32, 32);
            using (Graphics g = Graphics.FromImage(longer))
            {
                g.FillRectangle(hull, 0, 0, 32, 16);

                DrawRivet(g, 1, 1);
                DrawRivet(g, 5, 1);
                DrawRivet(g, 9, 1);
                DrawRivet(g, 13, 1);
                DrawRivet(g, 17, 1);
                DrawRivet(g, 21, 1);
                DrawRivet(g, 25, 1);
                DrawRivet(g, 29, 1);

                DrawRivet(g, 1, 5);
                DrawRivet(g, 29, 5);
                DrawRivet(g, 1, 9);
                DrawRivet(g, 29, 9);

                DrawRivet(g, 1, 13);
                DrawRivet(g, 5, 13);
                DrawRivet(g, 9, 13);
                DrawRivet(g, 13, 13);
                DrawRivet(g, 17, 13);
                DrawRivet(g, 21, 13);
                DrawRivet(g, 25, 13);
                DrawRivet(g, 29, 13);

                DrawHint(g, 13, 5);
                DrawHint(g, 13, 9);
                DrawHint(g, 17, 5);
                DrawHint(g, 17, 9);
            }
            (textureGroupBox.Controls.Find("_2x1", true).First() as ImageDisplay).Image = longer;

            Bitmap medium = new Bitmap(32, 32);
            using (Graphics g = Graphics.FromImage(medium))
            {
                g.FillRectangle(hull, 0, 0, 32, 32);

                DrawRivet(g, 1, 1);
                DrawRivet(g, 5, 1);
                DrawRivet(g, 9, 1);
                DrawRivet(g, 13, 1);
                DrawRivet(g, 17, 1);
                DrawRivet(g, 21, 1);
                DrawRivet(g, 25, 1);
                DrawRivet(g, 29, 1);

                DrawRivet(g, 1, 5);
                DrawRivet(g, 29, 5);
                DrawRivet(g, 1, 9);
                DrawRivet(g, 29, 9);
                DrawRivet(g, 1, 13);
                DrawRivet(g, 29, 13);
                DrawRivet(g, 1, 17);
                DrawRivet(g, 29, 17);
                DrawRivet(g, 1, 21);
                DrawRivet(g, 29, 21);
                DrawRivet(g, 1, 25);
                DrawRivet(g, 29, 25);

                DrawRivet(g, 1, 29);
                DrawRivet(g, 5, 29);
                DrawRivet(g, 9, 29);
                DrawRivet(g, 13, 29);
                DrawRivet(g, 17, 29);
                DrawRivet(g, 21, 29);
                DrawRivet(g, 25, 29);
                DrawRivet(g, 29, 29);

                DrawHint(g, 13, 5);
                DrawHint(g, 17, 5);
                DrawHint(g, 13, 9);
                DrawHint(g, 17, 9);

                DrawHint(g, 5, 13);
                DrawHint(g, 9, 13);
                DrawHint(g, 13, 13);
                DrawHint(g, 17, 13);
                DrawHint(g, 21, 13);
                DrawHint(g, 25, 13);

                DrawHint(g, 5, 17);
                DrawHint(g, 9, 17);
                DrawHint(g, 13, 17);
                DrawHint(g, 17, 17);
                DrawHint(g, 21, 17);
                DrawHint(g, 25, 17);

                DrawHint(g, 13, 21);
                DrawHint(g, 17, 21);
                DrawHint(g, 13, 25);
                DrawHint(g, 17, 25);
            }
            (textureGroupBox.Controls.Find("_2x2", true).First() as ImageDisplay).Image = medium;
        }
    }
}
