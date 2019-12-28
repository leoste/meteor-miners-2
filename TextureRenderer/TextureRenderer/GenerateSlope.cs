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
        private void GenerateSlope()
        {
            Bitmap side = new Bitmap(16 * scale, 16 * scale);
            using (Graphics g = Graphics.FromImage(side))
            {
                int x1 = 0;
                int x2 = scale;
                int x3 = 3 * scale;
                int x4 = (int)(14.5 * scale);
                int x5 = 16 * scale;
                int y1 = 0;
                int y2 = (int)(1.5 * scale) - 1;
                int y3 = 13 * scale;
                int y4 = 15 * scale;
                int y5 = 16 * scale;

                g.FillRegion(hull, CreatePolygon(new Point[] {
                    new Point(x1, y1), new Point(x3, y1),
                    new Point(x5, y3), new Point(x5, y5),
                    new Point(x1, y5)
                }));

                g.FillRegion(armor1, CreatePolygon(new Point[] {
                    new Point(x3, y1), new Point(x5, y3),
                    new Point(x5, y4),
                    new Point(x4, y4), new Point(x2, y2),
                    new Point(x2, y1)
                }));

                DrawRivet(g, 1, 5, scale);
                DrawRivet(g, 1, 9, scale);
                DrawRivet(g, 1, 13, scale);
                DrawRivet(g, 5, 13, scale);
                DrawRivet(g, 9, 13, scale);
                DrawArmorRivet(g, 1, 1);
                DrawArmorRivet(g, 4, 4);
                DrawArmorRivet(g, 7, 7);
                DrawArmorRivet(g, 10, 10);
                DrawArmorRivet(g, 13, 13);
            }
            (textureGroupBox.Controls.Find("_1x1_slope_side", true).First() as ImageDisplay).Image = side;

            Bitmap front = new Bitmap(16 * scale, 16 * scale);
            using (Graphics g = Graphics.FromImage(front))
            {
                g.Clip = new Region(new Rectangle(0, 13 * scale, 16 * scale, 3 * scale));

                g.FillRectangle(hull, new Rectangle(0, 15 * scale, 16 * scale, scale));
                g.FillRectangle(armor1, new Rectangle(0, 13 * scale, 16 * scale, 2 * scale));

                DrawArmorRivet(g, 1, 13);
                DrawArmorRivet(g, 5, 13);
                DrawArmorRivet(g, 9, 13);
                DrawArmorRivet(g, 13, 13);
            }
            (textureGroupBox.Controls.Find("_1x1_slope_front", true).First() as ImageDisplay).Image = front;

            Bitmap top = new Bitmap(16 * scale, 16 * scale);
            using (Graphics g = Graphics.FromImage(top))
            {
                g.Clip = new Region(new Rectangle(0, 0, 16 * scale, 3 * scale));

                g.FillRectangle(hull, new Rectangle(0, 0, 16 * scale, scale));
                g.FillRectangle(armor1, new Rectangle(0, scale, 16 * scale, 2 * scale));

                DrawArmorRivet(g, 1, 1);
                DrawArmorRivet(g, 5, 1);
                DrawArmorRivet(g, 9, 1);
                DrawArmorRivet(g, 13, 1);
            }
            (textureGroupBox.Controls.Find("_1x1_slope_top", true).First() as ImageDisplay).Image = top;

            Bitmap diagonal = new Bitmap(16, 16);
            using (Graphics g = Graphics.FromImage(diagonal))
            {
                g.FillRectangle(armor1, 0, 0, 16, 16);
            }
            (textureGroupBox.Controls.Find("_1x1_slope_hypothenus", true).First() as ImageDisplay).Image = diagonal;
        }
    }
}
