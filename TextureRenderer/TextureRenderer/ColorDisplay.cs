using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace TextureRenderer
{
    public partial class ColorDisplay : UserControl
    {
        public ColorDisplay()
        {
            InitializeComponent();
        }

        public Color Color
        {
            get { return label1.BackColor; }
            set { label1.BackColor = value; }
        }

        public string LabelText
        {
            get { return label2.Text; }
            set { label2.Text = value; }
        }        
    }
}
