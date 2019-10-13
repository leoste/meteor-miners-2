using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.IO;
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
            _2x1.PictureClicked += PictureClicked;
            _2x2.PictureClicked += PictureClicked;

            _1x1_slope_side.PictureClicked += PictureClicked;
            _1x1_slope_front.PictureClicked += PictureClicked;
            _1x1_slope_top.PictureClicked += PictureClicked;
            _1x1_slope_hypothenus.PictureClicked += PictureClicked;

            _1x1_corner_top.PictureClicked += PictureClicked;
            _1x1_corner_left_hypothenus.PictureClicked += PictureClicked;
            _1x1_corner_right_hypothenus.PictureClicked += PictureClicked;
            _1x2_core_container_outside.PictureClicked += PictureClicked;
            _1x2_core_container_inside.PictureClicked += PictureClicked;
            
            GenerateDisplays(new ColorDisplay[]
            {
                rivet1ColorDisplay,
                rivet2ColorDisplay,
                rivet3ColorDisplay,
                nuclearYellowColorDisplay,
                nuclearBlackColorDisplay
            }, new List<dynamic>()
            {
                "Rivet 1", Color.FromArgb(112, 112, 112),
                "Rivet 2", Color.FromArgb(143, 143, 143),
                "Rivet 3", Color.FromArgb(80, 80, 80),
                "Nuclear Yellow", Color.FromArgb(193, 174, 17),
                "Nuclear Black", Color.FromArgb(70, 69, 59)
            });

            List<dynamic> colours = GenerateContent();

            for (int i = 0; i < colours.Count; i += 2)
            {
                RadioButton button = new RadioButton();
                button.Text = colours[i];
                flowLayoutPanel1.Controls.Add(button);
                button.CheckedChanged += Button_CheckedChanged;

                radios.Add(button, new List<dynamic>() { colours[i], colours[i + 1] });
            }
        }

        Dictionary<RadioButton, List<dynamic>> radios = new Dictionary<RadioButton, List<dynamic>>();

        private void Button_CheckedChanged(object sender, EventArgs e)
        {
            RadioButton button = (RadioButton)sender;
            if (!button.Checked) return;

            var value = radios.First(x => x.Key == button).Value;

            GenerateDisplays(new ColorDisplay[]
            {
                hullColorDisplay,
                armor1ColorDisplay,
                armor2ColorDisplay,
                hint1ColorDisplay,
                hint2ColorDisplay
            }, value[1]);

            string str = ((string)value[0]).ToLower().Replace(' ', '_');
            prefix = str;

            button1.PerformClick();
        }

        List<dynamic> GenerateContent()
        {
            List<dynamic> colours = new List<dynamic>();

            List<dynamic> plains = new List<dynamic>()
            {
                "Hull", Color.FromArgb(191, 191, 191),
                "Armor 1", Color.FromArgb(181, 181, 181),
                "Armor 2", Color.FromArgb(70, 70, 70),
                "Hint 1", Color.FromArgb(201, 201, 201),
                "Hint 2", Color.FromArgb(87, 87, 87),
            };
            colours.Add("");
            colours.Add(plains);

            int[] sats = new int[] { 30, 34, 16, 28, 17 };
            List<dynamic> variants = new List<dynamic>()
            {
                "Blue ", 228,
                "Red ", 0,
                "Yellow ", 54,
                "Green ", 116,
                "Cyan ", 176,
                "Purple ", 260
            };

            for (int i = 0; i < variants.Count; i += 2)
            {
                List<dynamic> set = new List<dynamic>();

                for (int k = 0; k < plains.Count; k += 2)
                {
                    set.Add((string)variants[i] + plains[k]);

                    Color og = plains[k + 1];

                    var rgb = new ColorMine.ColorSpaces.Rgb();
                    rgb.R = og.R / 256d;
                    rgb.G = og.G / 256d;
                    rgb.B = og.B / 256d;

                    var col = new ColorMine.ColorSpaces.Hsv();
                    col.Initialize(rgb);
                    col.H = variants[i + 1];
                    col.S = sats[k / 2] / 100d;

                    var rgb2 = col.ToRgb();
                    Color color = Color.FromArgb((int)(rgb2.R * 256), (int)(rgb2.G * 256), (int)(rgb2.B * 256));

                    set.Add(color);
                }

                colours.Add(variants[i]);
                colours.Add(set);
            }

            return colours;
        }

        void GenerateDisplays(ColorDisplay[] displays, List<dynamic> content)
        {
            for (int i = 0; i < content.Count; i += 2)
            {
                ColorDisplay display = displays[i / 2];
                display.LabelText = content[i];
                display.Color = content[i + 1];                
            }
        }
    
        private void PictureClicked(object sender, EventArgs e)
        {
            betterPicturebox1.Image = (sender as ImageDisplay).Image;
        }
        
        string prefix = "";

        Brush hull;
        Brush armor1;
        Brush armor2;
        Brush hint;
        Brush rivet1;
        Brush rivet2;
        Brush rivet3;
        Brush radioYellow;
        Brush radioBlack;
        int scale;

        private void button1_Click(object sender, EventArgs e)
        {
            hull = new SolidBrush(hullColorDisplay.Color);
            armor1 = new SolidBrush(armor1ColorDisplay.Color);
            armor2 = new SolidBrush(armor2ColorDisplay.Color);
            hint = new SolidBrush(hint1ColorDisplay.Color);
            rivet1 = new SolidBrush(rivet1ColorDisplay.Color);
            rivet2 = new SolidBrush(rivet2ColorDisplay.Color);
            rivet3 = new SolidBrush(rivet3ColorDisplay.Color);
            radioYellow = new SolidBrush(nuclearYellowColorDisplay.Color);
            radioBlack = new SolidBrush(nuclearBlackColorDisplay.Color);
            scale = Convert.ToInt32(textBox1.Text) / 16;

            GenerateBasic();
            GenerateSlope();
            GenerateCorner();
            GenerateCore();

            if (!button3.Enabled) button3.Enabled = true;
        }

        private void button3_Click(object sender, EventArgs e)
        {
            string path = textBox2.Text + "\\" + prefix;
            _1x1.Image.Save(path + "metal_1x1.png");
            _2x1.Image.Save(path + "metal_2x1.png");
            _2x2.Image.Save(path + "metal_2x2.png");
            _1x1_slope_side.Image.Save(path + "metal_1x1_slope_side.png");
            _1x1_slope_top.Image.Save(path + "metal_1x1_slope_top.png");
            _1x1_slope_front.Image.Save(path + "metal_1x1_slope_front.png");
            _1x1_slope_hypothenus.Image.Save(path + "metal_1x1_slope_hypothenus.png");
            _1x1_corner_top.Image.Save(path + "metal_1x1_corner_top.png");
            _1x1_corner_left_hypothenus.Image.Save(path + "metal_1x1_corner_left_hypothenus.png");
            _1x1_corner_right_hypothenus.Image.Save(path + "metal_1x1_corner_right_hypothenus.png");
        }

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
            _1x1.Image = tiny;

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
            _2x1.Image = longer;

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
            _2x2.Image = medium;
        }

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
            _1x1_slope_side.Image = side;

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
            _1x1_slope_front.Image = front;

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
            _1x1_slope_top.Image = top;

            Bitmap diagonal = new Bitmap(16, 16);
            using (Graphics g = Graphics.FromImage(diagonal))
            {
                g.FillRectangle(armor1, 0, 0, 16, 16);
            }
            _1x1_slope_hypothenus.Image = diagonal;
        }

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
            _1x1_corner_top.Image = top;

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
            _1x1_corner_left_hypothenus.Image = left;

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
            _1x1_corner_right_hypothenus.Image = right;
        }

        private void GenerateCore()
        {
            Bitmap outside = new Bitmap(32 * scale, 32 * scale);
            using (Graphics g = Graphics.FromImage(outside))
            {
                g.FillRectangle(hull, 0, 0, 12 * scale, 4 * scale);
                g.FillRectangle(hull, 0, 28 * scale, 12 * scale, 4 * scale);
                g.FillRectangle(hull, 0, 4 * scale, 4 * scale, 28 * scale);
                g.FillRectangle(hull, 12 * scale, 0, 20 * scale, 32 * scale);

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

                for (int i = 0; i <= 16; i+= 16)
                {
                    Brush brush = i == 0 ? armor2 : radioBlack;

                    //rivets will be drawn over so only the armor is visible
                    //theoretically should split up function but im lazy
                    DrawArmorRivet(g, 21, i + 5, brush);
                    DrawArmorRivet(g, 25, i + 5, brush);
                    DrawArmorRivet(g, 21, i + 9, brush);
                    DrawArmorRivet(g, 25, i + 9, brush);
                    
                    g.FillRectangle(brush, 21 * scale, (i + 1) * scale, 6 * scale, 14 * scale);
                    g.FillRectangle(brush, 17 * scale, (i + 5) * scale, 4 * scale, 6 * scale);
                    g.FillRectangle(brush, 27 * scale, (i + 5) * scale, 4 * scale, 6 * scale);

                    for (int k = 1; k <= 13; k += 12)
                    {
                        int y1 = i + k;
                        DrawArmorRivet(g, 21, y1, brush);
                        DrawArmorRivet(g, 25, y1, brush);

                        int x2 = k + 16;
                        int y2 = i + 5;
                        DrawArmorRivet(g, x2, y2, brush);
                        DrawArmorRivet(g, x2, y2 + 4, brush);
                    }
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
            _1x2_core_container_outside.Image = outside;
        }

        private void DrawHint(Graphics g, int x, int y, int scale = 1)
        {
            g.FillRectangle(hint, x * scale, y * scale, 2 * scale, 2 * scale);
        }

        private void DrawRivet(Graphics g, int x, int y, int scale = 1)
        {
            g.FillRectangle(rivet1, x * scale, y * scale, scale, scale);
            g.FillRectangle(rivet2, (x + 1) * scale, y * scale, scale, scale);
            g.FillRectangle(rivet3, x * scale, (y + 1) * scale, scale * 2, scale);
        }

        private void DrawArmorRivet(Graphics g, int x, int y)
        {
            DrawArmorRivet(g, x, y, armor1);
        }

        private void DrawArmorRivet(Graphics g, int x, int y, Brush armor)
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

        private Region CreatePolygonF(PointF[] points)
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
