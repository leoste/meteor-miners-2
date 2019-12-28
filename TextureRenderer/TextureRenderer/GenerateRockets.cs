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
        private void GenerateRockets()
        {
            Bitmap bodySide = new Bitmap(32, 32);
            using (Graphics g = Graphics.FromImage(bodySide))
            {
                for (int i = 0; i < 17; i += 16)
                {
                    g.FillRectangle(armor2, 12, i, 2, 12);

                    for (int k = 0; k < 17; k += 16)
                    {
                        g.FillRectangle(armor2, k, i, 10, 12);
                    }
                }

                byte[][] text = new byte[][]
                {
                    new byte[] {0,1,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1},
                    new byte[] {1,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,1,0,0,1},
                    new byte[] {0,1,0,0,1,0,0,1,0,0,0,0,0,0,0,0,0,1,0,1,0,1},
                    new byte[] {0,1,0,0,0,1,0,1,0,1,0,0,0,0,0,0,0,1,0,0,1,1},
                    new byte[] {0,1,0,0,0,1,0,1,1,0,0,0,0,0,0,0,0,1,0,0,0,1},
                    new byte[] {0,1,0,1,1,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,1},
                    //lol this is easier than dealing with shapes
                    new byte[0],new byte[0],new byte[0],new byte[0],new byte[0],new byte[0],new byte[0],new byte[0],new byte[0],
                    new byte[] {0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
                    new byte[] {0,0,0,0,0,1,1,1,0,0,0,0,0,0,0,0,0,0,1,1,1,1},
                    new byte[] {0,0,0,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,1,1,1,1},
                    new byte[] {0,0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,1,1,1,1},
                    new byte[] {0,0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,1,1,1,1},
                    new byte[] {0,0,0,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,1,1,1,1},
                    new byte[] {0,0,0,0,0,1,1,1,0,0,0,0,0,0,0,0,0,0,1,1,1,1},
                    new byte[] {0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
                };
                for (int i = 0; i < text.Length; i++)
                {
                    for (int k = 0; k < text[i].Length; k++)
                    {
                        if (text[i][k] == 1) g.FillRectangle(hint2, k, i + 3, 1, 1);
                    }
                }
            }
            (textureGroupBox.Controls.Find("_1x2_rocket_body_side", true).First() as ImageDisplay).Image = bodySide;

            Bitmap bodyBack = new Bitmap(16, 16);
            using (Graphics g = Graphics.FromImage(bodyBack))
            {
                g.FillRectangle(armor2, 0, 0, 16, 3);
                g.FillRectangle(armor2, 0, 13, 16, 3);
                g.FillRectangle(armor2, 0, 3, 3, 10);
                g.FillRectangle(armor2, 13, 3, 3, 10);

                g.FillRectangle(hint2, 1, 1, 14, 1);
                g.FillRectangle(hint2, 1, 14, 14, 1);
                g.FillRectangle(hint2, 1, 2, 1, 12);
                g.FillRectangle(hint2, 14, 2, 1, 12);
            }
            (textureGroupBox.Controls.Find("_1x2_rocket_body_back", true).First() as ImageDisplay).Image = bodyBack;

            Bitmap bodyRing = new Bitmap(16, 16);
            using (Graphics g = Graphics.FromImage(bodyRing))
            {
                g.FillRectangle(armor2, 0, 0, 16, 1);
                g.FillRectangle(armor2, 0, 13, 16, 1);
                g.FillRectangle(armor2, 0, 1, 1, 12);
                g.FillRectangle(armor2, 13, 1, 3, 12);
            }
            (textureGroupBox.Controls.Find("_1x2_rocket_body_ring", true).First() as ImageDisplay).Image = bodyRing;

            Bitmap bodyCap = new Bitmap(16, 16);
            using (Graphics g = Graphics.FromImage(bodyCap))
            {
                g.FillRectangle(armor2, 0, 0, 16, 16);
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
            (textureGroupBox.Controls.Find("_1x2_rocket_body_cap", true).First() as ImageDisplay).Image = bodyCap;

            Bitmap bodyInside = new Bitmap(32, 32);
            using (Graphics g = Graphics.FromImage(bodyInside))
            {
                g.FillRectangle(armor2, 0, 0, 31, 10);
                g.FillRectangle(armor2, 0, 12, 10, 10);
            }
            (textureGroupBox.Controls.Find("_1x2_rocket_body_inside", true).First() as ImageDisplay).Image = bodyInside;

            Bitmap ringTop = new Bitmap(16, 16);
            using (Graphics g = Graphics.FromImage(ringTop))
            {
                g.FillRectangle(armor1, 0, 0, 16, 16);
                DrawRivet(g, 1, 1);
                DrawRivet(g, 5, 1);
                DrawRivet(g, 9, 1);
                DrawRivet(g, 13, 1);

                DrawRivet(g, 1, 5);
                DrawRivet(g, 1, 9);
                DrawRivet(g, 1, 13);
            }
            (textureGroupBox.Controls.Find("_1x2_rocket_ring_top", true).First() as ImageDisplay).Image = ringTop;

            Bitmap ringSide = new Bitmap(16, 16);
            using (Graphics g = Graphics.FromImage(ringSide))
            {
                g.FillRectangle(armor1, 0, 0, 16, 2);
                g.FillRectangle(armor1, 0, 14, 16, 2);
                g.FillRectangle(armor1, 0, 2, 2, 12);
                g.FillRectangle(armor1, 14, 2, 2, 12);
            }
            (textureGroupBox.Controls.Find("_1x2_rocket_ring_side", true).First() as ImageDisplay).Image = ringSide;

            Bitmap ringFront = new Bitmap(16, 16);
            using (Graphics g = Graphics.FromImage(ringFront))
            {
                g.FillRectangle(armor1, 0, 0, 16, 1);
                g.FillRectangle(armor1, 0, 15, 16, 1);
                g.FillRectangle(armor1, 0, 1, 1, 14);
                g.FillRectangle(armor1, 15, 1, 1, 14);
            }
            (textureGroupBox.Controls.Find("_1x2_rocket_ring_front", true).First() as ImageDisplay).Image = ringFront;

            Bitmap ringBack = new Bitmap(16, 16);
            using (Graphics g = Graphics.FromImage(ringBack))
            {
                g.FillRectangle(armor2, 0, 0, 16, 1);
                g.FillRectangle(armor2, 0, 15, 16, 1);
                g.FillRectangle(armor2, 0, 1, 1, 14);
                g.FillRectangle(armor2, 15, 1, 1, 14);
            }
            (textureGroupBox.Controls.Find("_1x2_rocket_ring_back", true).First() as ImageDisplay).Image = ringBack;

            Bitmap tinyRocket = new Bitmap(32, 32);
            using (Graphics g = Graphics.FromImage(tinyRocket))
            {
                for (int i = 0; i < 2; i++)
                {
                    for (int k = 0; k < 2; k++)
                    {
                        g.FillRectangle(armor1, 5 + i * 16, k * 11, 2, 5);
                        g.FillRectangle(armor1, 9 + i * 16, k * 11, 2, 5);
                        g.FillRectangle(armor1, k * 11 + i * 16, 5, 5, 2);
                        g.FillRectangle(armor1, k * 11 + i * 16, 9, 5, 2);
                        if (i == 0)
                        {
                            DrawRivet(g, 1 + k * 12, 5);
                            DrawRivet(g, 1 + k * 12, 9);
                        }
                        else
                        {
                            DrawRivet(g, 21, 1 + k * 12);
                            DrawRivet(g, 25, 1 + k * 12);
                        }
                        g.FillRectangle(armor1, i * 16 + k * 14, 7, 2, 2);
                        g.FillRectangle(armor1, 7 + i * 16, k * 14, 2, 2);
                    }
                }                
            }
            (textureGroupBox.Controls.Find("_1x1_rocket", true).First() as ImageDisplay).Image = tinyRocket;
        }
    }
}
