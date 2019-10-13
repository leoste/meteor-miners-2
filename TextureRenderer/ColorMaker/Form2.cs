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
    public partial class Form2 : Form
    {
        public Form2()
        {
            InitializeComponent();
            
            List<dynamic> stuff = new List<dynamic>()
            {
                new List<dynamic>()
                {
                    "Rivet 1", Color.FromArgb(112, 112, 112),
                    "Rivet 2", Color.FromArgb(143, 143, 143),
                    "Rivet 3", Color.FromArgb(80, 80, 80),
                    "Nuclear Yellow", Color.FromArgb(193, 174, 17),
                    "Nuclear Black", Color.FromArgb(70, 69, 59)
                }
            };
            GenerateDisplays(flowLayoutPanel1, stuff);

            // generate additional content for colours list

            List<dynamic> colours = new List<dynamic>();

            List<dynamic> plains = new List<dynamic>()
            {
                "Hull", Color.FromArgb(191, 191, 191),
                "Armor 1", Color.FromArgb(181, 181, 181),
                "Armor 2", Color.FromArgb(70, 70, 70),
                "Hint 1", Color.FromArgb(201, 201, 201),
                "Hint 2", Color.FromArgb(87, 87, 87),
            };
            colours.Add(plains);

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

                colours.Add(set);
            }

            // generate epic displays to show colours

            GenerateDisplays(flowLayoutPanel2, colours);
        }

        void GenerateDisplays(FlowLayoutPanel parent, List<dynamic> content)
        {
            for (int i = 0; i < content.Count; i++)
            {
                FlowLayoutPanel panel = new FlowLayoutPanel();

                panel.AutoSize = true;
                panel.Anchor = AnchorStyles.Left | AnchorStyles.Top | AnchorStyles.Right;
                panel.AutoScroll = true;
                panel.WrapContents = true;
                panel.FlowDirection = FlowDirection.LeftToRight;
                panel.Margin = new Padding(0);

                for (int k = 0; k < content[i].Count; k += 2)
                {
                    EpicColorDisplay display = new EpicColorDisplay();
                    display.Label = content[i][k];
                    display.Color = content[i][k + 1];
                    panel.Controls.Add(display);
                }
                parent.Controls.Add(panel);
            }
        }
    }
}
