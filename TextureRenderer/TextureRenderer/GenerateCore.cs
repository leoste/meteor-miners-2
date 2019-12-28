using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace TextureRenderer
{
    public partial class Form1 : Form
    {
        private void GenerateCore()
        {
            Bitmap outside = new Bitmap(32 * scale, 32 * scale);
            using (Graphics g = Graphics.FromImage(outside))
            {
                g.FillRectangle(hull, 0, 0, 12 * scale, 4 * scale);
                g.FillRectangle(hull, 0, 28 * scale, 12 * scale, 4 * scale);
                g.FillRectangle(hull, 0, 4 * scale, 4 * scale, 28 * scale);
                g.FillRectangle(hull, 12 * scale, 0, 4 * scale, 32 * scale);
                g.FillRectangle(hull, 16 * scale, 0, 16 * scale, 16 * scale);

                g.FillRectangle(armor2, 0, scale, 3 * scale, 30 * scale);
                g.FillRectangle(armor2, 13 * scale, scale, 3 * scale, 30 * scale);

                for (int i = 1; i <= 29; i += 4)
                {
                    DrawArmorRivet(g, 1, i, armor2);
                    DrawArmorRivet(g, 13, i, armor2);
                }

                DrawRivet(g, 5, 1, scale);
                DrawRivet(g, 9, 1, scale);
                DrawRivet(g, 5, 29, scale);
                DrawRivet(g, 9, 29, scale);

                Brush brush = armor2;

                //rivets will be drawn over so only the armor is visible
                //theoretically should split up function but im lazy
                DrawArmorRivet(g, 21, 5, brush);
                DrawArmorRivet(g, 25, 5, brush);
                DrawArmorRivet(g, 21, 9, brush);
                DrawArmorRivet(g, 25, 9, brush);

                g.FillRectangle(brush, 21 * scale, (1) * scale, 6 * scale, 14 * scale);
                g.FillRectangle(brush, 17 * scale, (5) * scale, 4 * scale, 6 * scale);
                g.FillRectangle(brush, 27 * scale, (5) * scale, 4 * scale, 6 * scale);

                for (int k = 1; k <= 13; k += 12)
                {
                    int y1 = k;
                    DrawArmorRivet(g, 21, y1, brush);
                    DrawArmorRivet(g, 25, y1, brush);

                    int x2 = k + 16;
                    int y2 = 5;
                    DrawArmorRivet(g, x2, y2, brush);
                    DrawArmorRivet(g, x2, y2 + 4, brush);
                }

                DrawRivet(g, 17, 1, scale);
                DrawRivet(g, 29, 1, scale);
                DrawRivet(g, 17, 13, scale);
                DrawRivet(g, 29, 13, scale);

                g.FillEllipse(radioYellow, 21 * scale - 0.5f, 5 * scale - 0.5f, 6 * scale, 6 * scale);
                g.FillEllipse(radioBlack, 23.5f * scale - 0.5f, 7.5f * scale - 0.5f, scale, scale);


                //IM TNT IM GRIEFING

                Region oldclip = g.Clip;
                Region newclip = new Region(oldclip.GetRegionData());
                GraphicsPath path2 = new GraphicsPath();
                path2.AddEllipse(23.25f * scale - 0.5f, 7.25f * scale - 0.5f, 1.5f * scale, 1.5f * scale);
                newclip.Exclude(path2);

                float circlex = 21.325f * scale - 0.5f;
                float circley = 5.325f * scale - 0.5f;
                float circled = 5.35f * scale;

                g.Clip = newclip;

                g.FillPie(radioBlack, circlex, circley, circled, circled, 0, 60);
                g.FillPie(radioBlack, circlex, circley, circled, circled, 120, 60);
                g.FillPie(radioBlack, circlex, circley, circled, circled, 240, 60);

                g.Clip = oldclip;
            }
            (textureGroupBox.Controls.Find("_1x2_core_exterior", true).First() as ImageDisplay).Image = outside;

            Bitmap inside = new Bitmap(32 * scale, 32 * scale);
            using (Graphics g = Graphics.FromImage(inside))
            {
                g.FillRectangle(hull, 0, 0, 4 * scale, 32 * scale);
                g.FillRectangle(hull, 16 * scale, 4 * scale, 16 * scale, 8 * scale);
                g.FillRectangle(hull, 20 * scale, 0, 8 * scale, 16 * scale);

                Brush brush = radioBlack;

                //rivets will be drawn over so only the armor is visible
                //theoretically should split up function but im lazy
                DrawArmorRivet(g, 21, 5, brush);
                DrawArmorRivet(g, 25, 5, brush);
                DrawArmorRivet(g, 21, 9, brush);
                DrawArmorRivet(g, 25, 9, brush);

                g.FillRectangle(brush, 21 * scale, (1) * scale, 6 * scale, 14 * scale);
                g.FillRectangle(brush, 17 * scale, (5) * scale, 4 * scale, 6 * scale);
                g.FillRectangle(brush, 27 * scale, (5) * scale, 4 * scale, 6 * scale);

                for (int k = 1; k <= 13; k += 12)
                {
                    int y1 = k;
                    DrawArmorRivet(g, 21, y1, brush);
                    DrawArmorRivet(g, 25, y1, brush);

                    int x2 = k + 16;
                    int y2 = 5;
                    DrawArmorRivet(g, x2, y2, brush);
                    DrawArmorRivet(g, x2, y2 + 4, brush);
                }
            }
            (textureGroupBox.Controls.Find("_1x2_core_interior", true).First() as ImageDisplay).Image = inside;
        }
    }
}
