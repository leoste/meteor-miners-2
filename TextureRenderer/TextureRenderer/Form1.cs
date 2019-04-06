using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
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
        public Form1()
        {
            InitializeComponent();

            _1x1.PictureClicked += PictureClicked;
            _1x1_slope_side.PictureClicked += PictureClicked;
            _1x1_slope_front.PictureClicked += PictureClicked;
            _1x1_slope_top.PictureClicked += PictureClicked;
            _1x1_slope_diagonal.PictureClicked += PictureClicked;

            rivet1ColorDisplay.Color = Color.FromArgb(112, 112, 112);
            rivet2ColorDisplay.Color = Color.FromArgb(143, 143, 143);
            rivet3ColorDisplay.Color = Color.FromArgb(80, 80, 80);
        }

        private void PictureClicked(object sender, EventArgs e)
        {
            betterPicturebox1.Image = (sender as ImageDisplay).Image;
        }

        private void radioButton1_CheckedChanged(object sender, EventArgs e)
        {
            if (!radioButton1.Checked) return;

            hullColorDisplay.Color = Color.FromArgb(134, 145, 191);
            armorColorDisplay.Color = Color.FromArgb(120, 131, 181);
            hintColorDisplay.Color = Color.FromArgb(145, 158, 201);
        }

        Brush hull;
        Brush armor;
        Brush hint;
        Brush rivet1;
        Brush rivet2;
        Brush rivet3;
        int scale;

        private void button1_Click(object sender, EventArgs e)
        {
            hull = new SolidBrush(hullColorDisplay.Color);
            armor = new SolidBrush(armorColorDisplay.Color);
            hint = new SolidBrush(hintColorDisplay.Color);
            rivet1 = new SolidBrush(rivet1ColorDisplay.Color);
            rivet2 = new SolidBrush(rivet2ColorDisplay.Color);
            rivet3 = new SolidBrush(rivet3ColorDisplay.Color);
            scale = Convert.ToInt32(textBox1.Text) / 16;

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
            _1x1.Image = tiny;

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

                g.FillRegion(armor, CreatePolygon(new Point[] {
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
            _1x1_slope_side.Image = side;
        }

        private void DrawRivet(Graphics g, int x, int y, int scale = 1)
        {
            g.FillRectangle(rivet1, x * scale, y * scale, scale, scale);
            g.FillRectangle(rivet2, (x + 1) * scale, y * scale, scale, scale);
            g.FillRectangle(rivet3, x * scale, (y + 1) * scale, scale * 2, scale);
        }

        private void DrawArmorRivet(Graphics g, int x, int y)
        {
            int sx = x * scale;
            int sy = y * scale;
            int shalf = (int)(0.5 * scale);
            int stwo = 2 * scale;

            int x1 = sx - shalf;
            int x2 = sx - 1;
            int x3 = sx + stwo + 1;
            int x3b = x3 - 1;
            int x4 = sx + stwo + shalf;
            int y1 = sy - shalf;
            int y2 = sy - 1;
            int y3 = sy + stwo;
            int y3b = y3 - 1;
            int y4 = sy + stwo + shalf;

            g.FillRegion(armor, CreatePolygon(new Point[] {
                new Point(x2, y1), new Point(x3, y1),
                new Point(x4, y2), new Point(x4, y3b),
                new Point(x3b, y4), new Point(x2, y4),
                new Point(x1, y3), new Point(x1, y2)
            }));

            DrawRivet(g, x, y, scale);
        }

        private Region CreatePolygon(Point[] points)
        {
            Region region;

            using (GraphicsPath gp = new GraphicsPath())
            {
                gp.AddPolygon(points);
                region = new Region(gp);
            }

            return region;
        }
    }
}
