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
        private void GenerateCorner()
        {
            Bitmap top = new Bitmap(16 * scale, 16 * scale);
            using (Graphics g = Graphics.FromImage(top))
            {
                g.Clip = new Region(new Rectangle(13 * scale, 0, 3 * scale, 3 * scale));

                g.FillRectangle(hull, new Rectangle(13 * scale, 0, 3 * scale, scale));
                g.FillRectangle(armor1, new Rectangle(13 * scale, 0, 2 * scale, 2 * scale));
                g.FillRectangle(armor1, new Rectangle(14 * scale, scale, 2 * scale, 2 * scale));

                DrawArmorRivet(g, 1, 1);
                DrawArmorRivet(g, 5, 1);
                DrawArmorRivet(g, 9, 1);
                DrawArmorRivet(g, 13, 1);
            }
            (textureGroupBox.Controls.Find("_1x1_corner_top", true).First() as ImageDisplay).Image = top;

            Bitmap left = new Bitmap(16 * scale, 16 * scale);
            using (Graphics g = Graphics.FromImage(left))
            {
                int x1 = 0;
                int x2 = 3 * scale + 1;
                int x3 = 16 * scale;
                int y1 = 0;
                int y2 = 16 * scale;

                g.FillRegion(armor1, CreatePolygon(new Point[] {
                    new Point(x1, y1), new Point(x2, y1),
                    new Point(x3, y2), new Point(x1, y2)
                }));
            }
            (textureGroupBox.Controls.Find("_1x1_corner_left_hypothenus", true).First() as ImageDisplay).Image = left;

            Bitmap right = new Bitmap(16 * scale, 16 * scale);
            using (Graphics g = Graphics.FromImage(right))
            {
                int x1 = 0;
                int x2 = 13 * scale - 1;
                int x3 = 16 * scale;
                int y1 = 0;
                int y2 = 16 * scale - 1;
                int y3 = 16 * scale;

                g.FillRegion(armor1, CreatePolygon(new Point[] {
                    new Point(x1, y3),
                    new Point(x1, y2), new Point(x2, y1),
                    new Point(x3, y1), new Point(x3, y3)
                }));
            }
            (textureGroupBox.Controls.Find("_1x1_corner_right_hypothenus", true).First() as ImageDisplay).Image = right;
        }
    }
}
