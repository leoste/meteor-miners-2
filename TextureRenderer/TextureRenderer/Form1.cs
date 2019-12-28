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

            GeneratePictures();

            AddClicks(textureGroupBox);
            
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
        
        private void button1_Click(object sender, EventArgs e)
        {
            hull = new SolidBrush(hullColorDisplay.Color);
            armor1 = new SolidBrush(armor1ColorDisplay.Color);
            armor2 = new SolidBrush(armor2ColorDisplay.Color);
            hint1 = new SolidBrush(hint1ColorDisplay.Color);
            hint2 = new SolidBrush(hint2ColorDisplay.Color);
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
            GenerateCabin();
            GenerateRockets();

            if (!button3.Enabled) button3.Enabled = true;
        }

        void GeneratePictures()
        {
            GroupBox metal = new GroupBox()
            {
                Size = new Size(826, 578),
                Text = "metal"
            };
            FlowLayoutPanel panel2 = new FlowLayoutPanel()
            {
                AutoScroll = true,
                FlowDirection = FlowDirection.LeftToRight,
                Dock = DockStyle.Fill,
                BackColor = Color.WhiteSmoke
            };
            metal.Controls.Add(panel2);

            panel2.Controls.Add(new ImageDisplay() { LabelText = "1x1", Name = "_1x1" });
            panel2.Controls.Add(new ImageDisplay() { LabelText = "2x1", Name = "_2x1" });
            panel2.Controls.Add(new ImageDisplay() { LabelText = "2x2", Name = "_2x2" });

            panel2.Controls.Add(new ImageDisplay() { LabelText = "1x1 rocket", Name = "_1x1_rocket" });

            GroupBox corner1x1 = new GroupBox() { AutoSize = true, Text = "1x1 corner" };
            corner1x1.Controls.Add(new ImageDisplay() { LabelText = "top", Name = "_1x1_corner_top", Left = 6, Top = 19 });
            corner1x1.Controls.Add(new ImageDisplay() { LabelText = "left hypothenus", Name = "_1x1_corner_left_hypothenus", Left = 66, Top = 19 });
            corner1x1.Controls.Add(new ImageDisplay() { LabelText = "right hypothenus", Name = "_1x1_corner_right_hypothenus", Left = 126, Top = 19 });
            panel2.Controls.Add(corner1x1);

            GroupBox core1x2 = new GroupBox() { AutoSize = true, Text = "1x2 core" };
            core1x2.Controls.Add(new ImageDisplay() { LabelText = "exterior", Name = "_1x2_core_exterior", Left = 6, Top = 19 });
            core1x2.Controls.Add(new ImageDisplay() { LabelText = "interior", Name = "_1x2_core_interior", Left = 66, Top = 19 });
            panel2.Controls.Add(core1x2);

            GroupBox slope1x1 = new GroupBox() { AutoSize = true, Text = "1x1 slope" };
            slope1x1.Controls.Add(new ImageDisplay() { LabelText = "side", Name = "_1x1_slope_side", Left = 6, Top = 19 });
            slope1x1.Controls.Add(new ImageDisplay() { LabelText = "front", Name = "_1x1_slope_front", Left = 66, Top = 19 });
            slope1x1.Controls.Add(new ImageDisplay() { LabelText = "top", Name = "_1x1_slope_top", Left = 126, Top = 19 });
            slope1x1.Controls.Add(new ImageDisplay() { LabelText = "hypothenus", Name = "_1x1_slope_hypothenus", Left = 186, Top = 19 });
            panel2.Controls.Add(slope1x1);

            GroupBox cabin2x2 = new GroupBox() { AutoSize = true, Text = "2x2 cabin" };
            GroupBox cabin2x2exterior = new GroupBox() { AutoSize = true, Text = "exterior", Left = 6, Top = 19 };
            cabin2x2exterior.Controls.Add(new ImageDisplay() { LabelText = "bottom", Name = "_2x2_cabin_exterior_bottom", Left = 6, Top = 19 });
            cabin2x2exterior.Controls.Add(new ImageDisplay() { LabelText = "side", Name = "_2x2_cabin_exterior_side", Left = 66, Top = 19 });
            cabin2x2exterior.Controls.Add(new ImageDisplay() { LabelText = "top", Name = "_2x2_cabin_exterior_top", Left = 126, Top = 19 });
            cabin2x2.Controls.Add(cabin2x2exterior);
            GroupBox cabin2x2interior = new GroupBox() { AutoSize = true, Text = "interior", Left = 6, Top = 127 };
            cabin2x2interior.Controls.Add(new ImageDisplay() { LabelText = "bottom", Name = "_2x2_cabin_interior_bottom", Left = 6, Top = 19 });
            cabin2x2interior.Controls.Add(new ImageDisplay() { LabelText = "side", Name = "_2x2_cabin_interior_side", Left = 66, Top = 19 });
            cabin2x2.Controls.Add(cabin2x2interior);
            panel2.Controls.Add(cabin2x2);

            GroupBox rocket1x2 = new GroupBox() { AutoSize = true, Text = "1x2 rocket" };
            GroupBox rocket1x2body = new GroupBox() { AutoSize = true, Text = "body", Left = 6, Top = 19 };
            rocket1x2body.Controls.Add(new ImageDisplay() { LabelText = "side", Name = "_1x2_rocket_body_side", Left = 6, Top = 19 });
            rocket1x2body.Controls.Add(new ImageDisplay() { LabelText = "back", Name = "_1x2_rocket_body_back", Left = 66, Top = 19 });
            rocket1x2body.Controls.Add(new ImageDisplay() { LabelText = "ring", Name = "_1x2_rocket_body_ring", Left = 126, Top = 19 });
            rocket1x2body.Controls.Add(new ImageDisplay() { LabelText = "cap", Name = "_1x2_rocket_body_cap", Left = 186, Top = 19 });
            rocket1x2body.Controls.Add(new ImageDisplay() { LabelText = "inside", Name = "_1x2_rocket_body_inside", Left = 246, Top = 19 });
            rocket1x2.Controls.Add(rocket1x2body);
            GroupBox rocket1x2ring = new GroupBox() { AutoSize = true, Text = "ring", Left = 6, Top = 127 };
            rocket1x2ring.Controls.Add(new ImageDisplay() { LabelText = "top", Name = "_1x2_rocket_ring_top", Left = 6, Top = 19 });
            rocket1x2ring.Controls.Add(new ImageDisplay() { LabelText = "side", Name = "_1x2_rocket_ring_side", Left = 66, Top = 19 });
            rocket1x2ring.Controls.Add(new ImageDisplay() { LabelText = "front", Name = "_1x2_rocket_ring_front", Left = 126, Top = 19 });
            rocket1x2ring.Controls.Add(new ImageDisplay() { LabelText = "back", Name = "_1x2_rocket_ring_back", Left = 186, Top = 19 });
            rocket1x2.Controls.Add(rocket1x2ring);
            panel2.Controls.Add(rocket1x2);

            textureGroupBox.Controls.Add(metal);
        }

        void AddClicks(Control control)
        {
            foreach (Control child in control.Controls)
            {
                if (child is ImageDisplay display)
                {
                    display.PictureClicked += PictureClicked;
                }
                else if (child.Controls.Count > 0)
                {
                    AddClicks(child);
                }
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
        Brush hint1;
        Brush hint2;
        Brush rivet1;
        Brush rivet2;
        Brush rivet3;
        Brush radioYellow;
        Brush radioBlack;
        int scale;

        private void button3_Click(object sender, EventArgs e)
        {
            string path = textBox2.Text + "\\" + prefix;

            SaveRecursively(textureGroupBox, path);
        }

        void SaveRecursively(Control content, string prefix = "")
        {
            string newPrefix;

            foreach (Control control in content.Controls)
            {                
                if (control is ImageDisplay display)
                {
                    string temp = display.LabelText + ".png";
                    temp = temp.Replace(" ", "_");
                    newPrefix = prefix + temp;

                    if (display.Image != null) display.Image.Save(newPrefix);
                }
                else
                {
                    if (control is GroupBox)
                    {
                        string temp = control.Text.Replace(" ", "_");
                        newPrefix = prefix + temp + "_";
                    }
                    else newPrefix = prefix;
                    SaveRecursively(control, newPrefix);
                }
            }
        }
        
        private void DrawHint(Graphics g, int x, int y, int scale = 1, bool light = true)
        {
            g.FillRectangle(light ? hint1 : hint2, x * scale, y * scale, 2 * scale, 2 * scale);
        }

        private void DrawRivet(Graphics g, int x, int y, int scale = 1)
        {
            g.FillRectangle(rivet1, x * scale, y * scale, scale, scale);
            g.FillRectangle(rivet2, (x + 1) * scale, y * scale, scale, scale);
            g.FillRectangle(rivet3, x * scale, (y + 1) * scale, scale * 2, scale);
        }

        private void DrawHalfRivet(Graphics g, int x, int y, FlowDirection direction, int scale = 1)
        {            
            //left top right down
            int[] xs1 = new int[] { 0, 0, 1, 0 };
            int[] ys1 = new int[] { 0, 0, 0, 1 };
            int[] xs2 = new int[] { 1, 0, 0, 0 };
            int[] ys2 = new int[] { 0, 1, 0, 0 };

            int dir = (int)direction;

            g.FillRectangle(rivet3, (x + xs1[dir]) * scale, (y + ys1[dir]) * scale, scale, scale);
            g.FillRectangle(rivet1, (x + xs2[dir]) * scale, (y + ys2[dir]) * scale, scale, scale);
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
