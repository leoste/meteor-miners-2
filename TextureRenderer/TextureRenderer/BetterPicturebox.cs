using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Drawing.Drawing2D;

namespace TextureRenderer
{
    public partial class BetterPicturebox : UserControl
    {
        private Image image = null;

        public Image Image
        {
            get { return image; }
            set
            {
                image = value;
                UpdateImage();
            }
        }

        public event EventHandler PictureClicked;

        public BetterPicturebox()
        {
            InitializeComponent();
        }

        private void UpdateImage()
        {
            if (image == null) return;

            Bitmap newImage = new Bitmap(Width, Height);
            using (Graphics gr = Graphics.FromImage(newImage))
            {
                gr.SmoothingMode = SmoothingMode.HighQuality;
                gr.InterpolationMode = InterpolationMode.NearestNeighbor;
                gr.PixelOffsetMode = PixelOffsetMode.HighQuality;
                gr.DrawImage(image, new Rectangle(0, 0, Width, Height));
            }
            pictureBox1.Image = newImage;
        }

        private void BetterPicturebox_Resize(object sender, EventArgs e)
        {
            UpdateImage();
        }

        private void pictureBox1_Click(object sender, EventArgs e)
        {
            if (PictureClicked != null) PictureClicked.Invoke(this, e);
        }
    }
}
