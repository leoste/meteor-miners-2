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
        private void GenerateCabin()
        {
            Bitmap extBottom = new Bitmap(scale * 32, scale * 32);
            using (Graphics g = Graphics.FromImage(extBottom))
            {
                g.FillRectangle(hull, 0, 0, scale * 32, scale * 32);

                //this is to get nice curves cause im lazy
                DrawArmorRivet(g, 5, 5, armor2);
                DrawArmorRivet(g, 25, 5, armor2);
                DrawArmorRivet(g, 5, 25, armor2);
                DrawArmorRivet(g, 25, 25, armor2);

                g.FillRectangle(armor2, 5 * scale, 1 * scale, 22 * scale, 30 * scale);
                g.FillRectangle(armor2, 1 * scale, 5 * scale, 30 * scale, 22 * scale);

                //corner rivets
                DrawRivet(g, 1, 1, scale);
                DrawRivet(g, 29, 1, scale);
                DrawRivet(g, 1, 29, scale);
                DrawRivet(g, 29, 29, scale);

                for (int i = 5; i < 29; i += 4)
                {
                    //rivets
                    DrawArmorRivet(g, i, 1, armor2);
                    DrawArmorRivet(g, 1, i, armor2);
                    DrawArmorRivet(g, i, 29, armor2);
                    DrawArmorRivet(g, 29, i, armor2);

                    //hints
                    DrawHint(g, i, 13, scale, false);
                    DrawHint(g, 13, i, scale, false);
                    DrawHint(g, i, 17, scale, false);
                    DrawHint(g, 17, i, scale, false);
                }
            }
            (textureGroupBox.Controls.Find("_2x2_cabin_exterior_bottom", true).First() as ImageDisplay).Image = extBottom;

            Bitmap extSide = new Bitmap(scale * 32, scale * 32);
            using (Graphics g = Graphics.FromImage(extSide))
            {
                g.FillRectangle(hull, 0, scale * 16, scale * 32, scale * 32);

                g.FillRectangle(armor2, 0, 17 * scale, 3 * scale, 14 * scale);
                g.FillRectangle(armor2, 29 * scale, 17 * scale, 3 * scale, 14 * scale);
                g.FillRectangle(armor2, 13 * scale, 17 * scale, 6 * scale, 14 * scale);

                g.FillRectangle(rivet2, 0, 0, 32 * scale, 1 * scale);
                g.FillRectangle(rivet2, 0, 0, 1 * scale, 16 * scale);
                g.FillRectangle(rivet2, 0, 15 * scale, 32 * scale, 1 * scale);
                g.FillRectangle(rivet2, 31 * scale, 0, 1 * scale, 16 * scale);

                int[] posses = new int[] { 1, 13, 17, 29 };
                int[] bossbab = new int[] { 5, 9, 21, 25 };

                for (int i = 0; i < 4; i++)
                {
                    for (int k = 17; k < 31; k += 4)
                    {
                        DrawArmorRivet(g, posses[i], k, armor2);
                    }
                    DrawRivet(g, bossbab[i], 17, scale);
                    DrawRivet(g, bossbab[i], 29, scale);
                    DrawHalfRivet(g, bossbab[i], 0, FlowDirection.RightToLeft, scale);
                    DrawHalfRivet(g, bossbab[i], 15, FlowDirection.LeftToRight, scale);
                }

                for (int i = 5; i < 13; i += 4)
                {
                    DrawHalfRivet(g, 0, i, FlowDirection.TopDown, scale);
                    DrawHalfRivet(g, 31, i, FlowDirection.BottomUp, scale);
                }
            }
            (textureGroupBox.Controls.Find("_2x2_cabin_exterior_side", true).First() as ImageDisplay).Image = extSide;

            Bitmap extTop = new Bitmap(32, 32);
            using (Graphics g = Graphics.FromImage(extTop))
            {
                g.FillRectangle(rivet2, 0, 0, 32, 1);
                g.FillRectangle(rivet2, 0, 0, 1, 32);
                g.FillRectangle(rivet2, 0, 31, 32, 1);
                g.FillRectangle(rivet2, 31, 0, 1, 32);

                int[] bossbab = new int[] { 5, 9, 21, 25 };

                for (int i = 0; i < 4; i++)
                {
                    DrawHalfRivet(g, bossbab[i], 0, FlowDirection.RightToLeft);
                    DrawHalfRivet(g, bossbab[i], 31, FlowDirection.LeftToRight);
                    DrawHalfRivet(g, 0, bossbab[i], FlowDirection.TopDown);
                    DrawHalfRivet(g, 31, bossbab[i], FlowDirection.BottomUp);
                }
            }
            (textureGroupBox.Controls.Find("_2x2_cabin_exterior_top", true).First() as ImageDisplay).Image = extTop;

            Bitmap intBot = new Bitmap(32, 32);
            using (Graphics g = Graphics.FromImage(intBot))
            {
                g.FillRectangle(hull, 0, 0, 30, 30);
                for (int i = 0; i < 28; i+= 4)
                {
                    DrawRivet(g, i, 0);
                    DrawRivet(g, i + 4, 28);
                    DrawRivet(g, 0, i + 4);
                    DrawRivet(g, 28, i);
                }
            }
            (textureGroupBox.Controls.Find("_2x2_cabin_interior_bottom", true).First() as ImageDisplay).Image = intBot;

            Bitmap intSide = new Bitmap(32, 32);
            using (Graphics g = Graphics.FromImage(intSide))
            {
                g.FillRectangle(hull, 0, 16, 30, 15);
                g.FillRectangle(rivet2, 0, 0, 30, 1);
                g.FillRectangle(rivet2, 0, 15, 30, 1);

                for (int i = 4; i <= 8; i += 4)
                {
                    DrawHalfRivet(g, i, 0, FlowDirection.RightToLeft);
                    DrawHalfRivet(g, i + 16, 0, FlowDirection.RightToLeft);
                    DrawHalfRivet(g, i, 15, FlowDirection.LeftToRight);
                    DrawHalfRivet(g, i + 16, 15, FlowDirection.LeftToRight);
                }

                for (int i = 0; i <= 16; i += 4)
                {
                    DrawRivet(g, 0, i + 17);
                    DrawRivet(g, 28, i + 17);
                    DrawRivet(g, i, 29);
                    DrawRivet(g, i + 16, 29);
                }
            }
            (textureGroupBox.Controls.Find("_2x2_cabin_interior_side", true).First() as ImageDisplay).Image = intSide;
        }
    }
}
