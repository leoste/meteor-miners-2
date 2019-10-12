using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace ColorMaker
{
    public partial class EpicColorDisplay : UserControl
    {
        int r;
        int g;
        int b;
        string html;

        public Color Color {
            get { return label1.BackColor; }
            set {
                r = value.R;
                g = value.G;
                b = value.B;
                label2.Text = string.Format("{0};{1};{2}", r, g, b);
                label3.Text = string.Format("#{0:X2}{1:X2}{2:X2}", r, g, b);
                label1.BackColor = value;
            }
        }

        public string Label { get { return groupBox1.Text; } set { groupBox1.Text = value; } }

        public EpicColorDisplay()
        {
            InitializeComponent();
            Color = Color.Black;
        }
    }
}
