using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using ColorMine;

namespace ColorMaker
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();

            // setup colours list

            List<dynamic> stuff = new List<dynamic>()
            {
                new List<dynamic>()
                {
                    "Rivet 1", Color.FromArgb(112, 112, 112),
                    "Rivet 2", Color.FromArgb(143, 143, 143),
                    "Rivet 3", Color.FromArgb(80, 80, 80),
                    "Nuclear Yellow", Color.FromArgb(0xc1, 0xae, 0x11),
                    "Nuclear Black", Color.FromArgb(0x46, 0x45, 0x3b)
                }
            };

            // generate additional content for colours list

            List<dynamic> plains = new List<dynamic>()
            {
                "Hull", Color.FromArgb(191, 191, 191),
                "Armor 1", Color.FromArgb(181, 181, 181),
                "Armor 2", Color.FromArgb(70, 70, 70),
                "Hint 1", Color.FromArgb(201, 201, 201),
                "Hint 2", Color.FromArgb(87, 87, 87),
            };
            stuff.Add(plains);

            int[] sats = new int[] { 30, 34, 16, 28, 17 };
            List<dynamic> variants = new List<dynamic>()
            {
                "Blue ", 228, 
                "Red ", 0,
                /*"Yellow ", 54,
                "Green ", 116,
                "Cyan ", 176,
                "Purple ", 260,*/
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

                stuff.Add(set);
            }

            // generate epic displays to show colours

            for (int i = 0; i < stuff.Count; i++)
            {
                FlowLayoutPanel panel = new FlowLayoutPanel();

                panel.Width = 781;
                panel.Height = 141;
                panel.Anchor = AnchorStyles.Left | AnchorStyles.Top | AnchorStyles.Right;
                panel.AutoScroll = true;
                panel.WrapContents = true;
                panel.FlowDirection = FlowDirection.LeftToRight;
                panel.Margin = new Padding(0);

                for (int k = 0; k < stuff[i].Count; k += 2)
                {
                    EpicColorDisplay display = new EpicColorDisplay();
                    display.Label = stuff[i][k];
                    display.Color = stuff[i][k + 1];
                    panel.Controls.Add(display);
                }
                flowLayoutPanel1.Controls.Add(panel);
            }
        }
    }
}
