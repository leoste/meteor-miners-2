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
    public partial class ImageDisplay : UserControl
    {
        public ImageDisplay()
        {
            InitializeComponent();
            betterPicturebox1.PictureClicked += BetterPicturebox1_PictureClicked;
        }

        public event EventHandler PictureClicked;

        private void BetterPicturebox1_PictureClicked(object sender, EventArgs e)
        {
            if (PictureClicked != null) PictureClicked.Invoke(this, e);
        }

        public Color Color
        {
            get { return BackColor; }
            set { BackColor = value; }
        }

        public string LabelText
        {
            get { return label1.Text; }
            set { label1.Text = value; }
        }

        public Image Image
        {
            get { return betterPicturebox1.Image; }
            set { betterPicturebox1.Image = value; }
        }

        public Size PictureSize { get { return betterPicturebox1.Size; } }
    }
}
