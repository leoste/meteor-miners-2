namespace TextureRenderer
{
    partial class Form1
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            this.groupBox1 = new System.Windows.Forms.GroupBox();
            this.flowLayoutPanel1 = new System.Windows.Forms.FlowLayoutPanel();
            this.button1 = new System.Windows.Forms.Button();
            this.groupBox4 = new System.Windows.Forms.GroupBox();
            this.textBox1 = new System.Windows.Forms.TextBox();
            this.button2 = new System.Windows.Forms.Button();
            this.textBox2 = new System.Windows.Forms.TextBox();
            this.button3 = new System.Windows.Forms.Button();
            this.button4 = new System.Windows.Forms.Button();
            this.textureGroupBox = new System.Windows.Forms.GroupBox();
            this.betterPicturebox1 = new TextureRenderer.BetterPicturebox();
            this.hint2ColorDisplay = new TextureRenderer.ColorDisplay();
            this.armor2ColorDisplay = new TextureRenderer.ColorDisplay();
            this.nuclearBlackColorDisplay = new TextureRenderer.ColorDisplay();
            this.nuclearYellowColorDisplay = new TextureRenderer.ColorDisplay();
            this.rivet3ColorDisplay = new TextureRenderer.ColorDisplay();
            this.rivet2ColorDisplay = new TextureRenderer.ColorDisplay();
            this.rivet1ColorDisplay = new TextureRenderer.ColorDisplay();
            this.hint1ColorDisplay = new TextureRenderer.ColorDisplay();
            this.armor1ColorDisplay = new TextureRenderer.ColorDisplay();
            this.hullColorDisplay = new TextureRenderer.ColorDisplay();
            this.flowLayoutPanel3 = new System.Windows.Forms.FlowLayoutPanel();
            this.groupBox1.SuspendLayout();
            this.groupBox4.SuspendLayout();
            this.SuspendLayout();
            // 
            // groupBox1
            // 
            this.groupBox1.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
            | System.Windows.Forms.AnchorStyles.Left)));
            this.groupBox1.Controls.Add(this.hint2ColorDisplay);
            this.groupBox1.Controls.Add(this.flowLayoutPanel1);
            this.groupBox1.Controls.Add(this.armor2ColorDisplay);
            this.groupBox1.Controls.Add(this.nuclearBlackColorDisplay);
            this.groupBox1.Controls.Add(this.nuclearYellowColorDisplay);
            this.groupBox1.Controls.Add(this.rivet3ColorDisplay);
            this.groupBox1.Controls.Add(this.rivet2ColorDisplay);
            this.groupBox1.Controls.Add(this.rivet1ColorDisplay);
            this.groupBox1.Controls.Add(this.hint1ColorDisplay);
            this.groupBox1.Controls.Add(this.armor1ColorDisplay);
            this.groupBox1.Controls.Add(this.hullColorDisplay);
            this.groupBox1.Location = new System.Drawing.Point(12, 70);
            this.groupBox1.Name = "groupBox1";
            this.groupBox1.Size = new System.Drawing.Size(370, 347);
            this.groupBox1.TabIndex = 0;
            this.groupBox1.TabStop = false;
            this.groupBox1.Text = "Colorset";
            // 
            // flowLayoutPanel1
            // 
            this.flowLayoutPanel1.Location = new System.Drawing.Point(6, 19);
            this.flowLayoutPanel1.Name = "flowLayoutPanel1";
            this.flowLayoutPanel1.Size = new System.Drawing.Size(75, 259);
            this.flowLayoutPanel1.TabIndex = 11;
            // 
            // button1
            // 
            this.button1.Location = new System.Drawing.Point(12, 41);
            this.button1.Name = "button1";
            this.button1.Size = new System.Drawing.Size(77, 23);
            this.button1.TabIndex = 1;
            this.button1.Text = "Generate";
            this.button1.UseVisualStyleBackColor = true;
            this.button1.Click += new System.EventHandler(this.button1_Click);
            // 
            // groupBox4
            // 
            this.groupBox4.Controls.Add(this.textBox1);
            this.groupBox4.Location = new System.Drawing.Point(12, 361);
            this.groupBox4.Name = "groupBox4";
            this.groupBox4.Size = new System.Drawing.Size(160, 100);
            this.groupBox4.TabIndex = 5;
            this.groupBox4.TabStop = false;
            this.groupBox4.Text = "Resolution";
            // 
            // textBox1
            // 
            this.textBox1.Location = new System.Drawing.Point(6, 19);
            this.textBox1.Name = "textBox1";
            this.textBox1.Size = new System.Drawing.Size(34, 20);
            this.textBox1.TabIndex = 0;
            this.textBox1.Text = "64";
            // 
            // button2
            // 
            this.button2.Enabled = false;
            this.button2.Location = new System.Drawing.Point(178, 41);
            this.button2.Name = "button2";
            this.button2.Size = new System.Drawing.Size(77, 23);
            this.button2.TabIndex = 6;
            this.button2.Text = "Change path";
            this.button2.UseVisualStyleBackColor = true;
            // 
            // textBox2
            // 
            this.textBox2.Location = new System.Drawing.Point(427, 43);
            this.textBox2.Name = "textBox2";
            this.textBox2.ReadOnly = true;
            this.textBox2.Size = new System.Drawing.Size(311, 20);
            this.textBox2.TabIndex = 7;
            this.textBox2.Text = "..\\..\\..\\..\\mm2 resourcepack\\assets\\minecraft\\textures\\mm2\\blocks";
            // 
            // button3
            // 
            this.button3.Enabled = false;
            this.button3.Location = new System.Drawing.Point(95, 41);
            this.button3.Name = "button3";
            this.button3.Size = new System.Drawing.Size(77, 23);
            this.button3.TabIndex = 8;
            this.button3.Text = "Save";
            this.button3.UseVisualStyleBackColor = true;
            this.button3.Click += new System.EventHandler(this.button3_Click);
            // 
            // button4
            // 
            this.button4.Enabled = false;
            this.button4.Location = new System.Drawing.Point(12, 12);
            this.button4.Name = "button4";
            this.button4.Size = new System.Drawing.Size(77, 23);
            this.button4.TabIndex = 9;
            this.button4.Text = "nuclear rod";
            this.button4.UseVisualStyleBackColor = true;
            // 
            // textureGroupBox
            // 
            this.textureGroupBox.Location = new System.Drawing.Point(388, 70);
            this.textureGroupBox.Name = "textureGroupBox";
            this.textureGroupBox.Size = new System.Drawing.Size(384, 604);
            this.textureGroupBox.TabIndex = 10;
            this.textureGroupBox.TabStop = false;
            this.textureGroupBox.Text = "Textures";
            // 
            // betterPicturebox1
            // 
            this.betterPicturebox1.BackColor = System.Drawing.SystemColors.ControlLight;
            this.betterPicturebox1.Image = null;
            this.betterPicturebox1.Location = new System.Drawing.Point(778, 70);
            this.betterPicturebox1.Name = "betterPicturebox1";
            this.betterPicturebox1.Size = new System.Drawing.Size(512, 512);
            this.betterPicturebox1.TabIndex = 4;
            // 
            // hint2ColorDisplay
            // 
            this.hint2ColorDisplay.Color = System.Drawing.Color.White;
            this.hint2ColorDisplay.LabelText = "Hint 2";
            this.hint2ColorDisplay.Location = new System.Drawing.Point(87, 111);
            this.hint2ColorDisplay.Name = "hint2ColorDisplay";
            this.hint2ColorDisplay.Size = new System.Drawing.Size(145, 17);
            this.hint2ColorDisplay.TabIndex = 12;
            // 
            // armor2ColorDisplay
            // 
            this.armor2ColorDisplay.Color = System.Drawing.Color.White;
            this.armor2ColorDisplay.LabelText = "Armor 2";
            this.armor2ColorDisplay.Location = new System.Drawing.Point(87, 65);
            this.armor2ColorDisplay.Name = "armor2ColorDisplay";
            this.armor2ColorDisplay.Size = new System.Drawing.Size(145, 17);
            this.armor2ColorDisplay.TabIndex = 10;
            // 
            // nuclearBlackColorDisplay
            // 
            this.nuclearBlackColorDisplay.Color = System.Drawing.Color.White;
            this.nuclearBlackColorDisplay.LabelText = "N. Bla";
            this.nuclearBlackColorDisplay.Location = new System.Drawing.Point(238, 111);
            this.nuclearBlackColorDisplay.Name = "nuclearBlackColorDisplay";
            this.nuclearBlackColorDisplay.Size = new System.Drawing.Size(139, 17);
            this.nuclearBlackColorDisplay.TabIndex = 9;
            // 
            // nuclearYellowColorDisplay
            // 
            this.nuclearYellowColorDisplay.Color = System.Drawing.Color.White;
            this.nuclearYellowColorDisplay.LabelText = "N. Yel";
            this.nuclearYellowColorDisplay.Location = new System.Drawing.Point(238, 88);
            this.nuclearYellowColorDisplay.Name = "nuclearYellowColorDisplay";
            this.nuclearYellowColorDisplay.Size = new System.Drawing.Size(139, 17);
            this.nuclearYellowColorDisplay.TabIndex = 8;
            // 
            // rivet3ColorDisplay
            // 
            this.rivet3ColorDisplay.Color = System.Drawing.Color.White;
            this.rivet3ColorDisplay.LabelText = "Rivet 3";
            this.rivet3ColorDisplay.Location = new System.Drawing.Point(238, 65);
            this.rivet3ColorDisplay.Name = "rivet3ColorDisplay";
            this.rivet3ColorDisplay.Size = new System.Drawing.Size(139, 17);
            this.rivet3ColorDisplay.TabIndex = 7;
            // 
            // rivet2ColorDisplay
            // 
            this.rivet2ColorDisplay.Color = System.Drawing.Color.White;
            this.rivet2ColorDisplay.LabelText = "Rivet 2";
            this.rivet2ColorDisplay.Location = new System.Drawing.Point(238, 42);
            this.rivet2ColorDisplay.Name = "rivet2ColorDisplay";
            this.rivet2ColorDisplay.Size = new System.Drawing.Size(139, 17);
            this.rivet2ColorDisplay.TabIndex = 6;
            // 
            // rivet1ColorDisplay
            // 
            this.rivet1ColorDisplay.Color = System.Drawing.Color.White;
            this.rivet1ColorDisplay.LabelText = "Rivet 1";
            this.rivet1ColorDisplay.Location = new System.Drawing.Point(238, 19);
            this.rivet1ColorDisplay.Name = "rivet1ColorDisplay";
            this.rivet1ColorDisplay.Size = new System.Drawing.Size(139, 17);
            this.rivet1ColorDisplay.TabIndex = 5;
            // 
            // hint1ColorDisplay
            // 
            this.hint1ColorDisplay.Color = System.Drawing.Color.White;
            this.hint1ColorDisplay.LabelText = "Hint 1";
            this.hint1ColorDisplay.Location = new System.Drawing.Point(87, 88);
            this.hint1ColorDisplay.Name = "hint1ColorDisplay";
            this.hint1ColorDisplay.Size = new System.Drawing.Size(145, 17);
            this.hint1ColorDisplay.TabIndex = 4;
            // 
            // armor1ColorDisplay
            // 
            this.armor1ColorDisplay.Color = System.Drawing.Color.White;
            this.armor1ColorDisplay.LabelText = "Armor 1";
            this.armor1ColorDisplay.Location = new System.Drawing.Point(87, 42);
            this.armor1ColorDisplay.Name = "armor1ColorDisplay";
            this.armor1ColorDisplay.Size = new System.Drawing.Size(145, 17);
            this.armor1ColorDisplay.TabIndex = 3;
            // 
            // hullColorDisplay
            // 
            this.hullColorDisplay.Color = System.Drawing.Color.White;
            this.hullColorDisplay.LabelText = "Hull";
            this.hullColorDisplay.Location = new System.Drawing.Point(87, 19);
            this.hullColorDisplay.Name = "hullColorDisplay";
            this.hullColorDisplay.Size = new System.Drawing.Size(151, 17);
            this.hullColorDisplay.TabIndex = 2;
            // 
            // flowLayoutPanel3
            // 
            this.flowLayoutPanel3.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
            | System.Windows.Forms.AnchorStyles.Left) 
            | System.Windows.Forms.AnchorStyles.Right)));
            this.flowLayoutPanel3.FlowDirection = System.Windows.Forms.FlowDirection.TopDown;
            this.flowLayoutPanel3.Location = new System.Drawing.Point(18, 474);
            this.flowLayoutPanel3.Margin = new System.Windows.Forms.Padding(1);
            this.flowLayoutPanel3.Name = "flowLayoutPanel3";
            this.flowLayoutPanel3.Size = new System.Drawing.Size(376, 583);
            this.flowLayoutPanel3.TabIndex = 0;
            // 
            // Form1
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(1302, 686);
            this.Controls.Add(this.flowLayoutPanel3);
            this.Controls.Add(this.textureGroupBox);
            this.Controls.Add(this.button4);
            this.Controls.Add(this.button3);
            this.Controls.Add(this.textBox2);
            this.Controls.Add(this.button2);
            this.Controls.Add(this.groupBox4);
            this.Controls.Add(this.betterPicturebox1);
            this.Controls.Add(this.button1);
            this.Controls.Add(this.groupBox1);
            this.Name = "Form1";
            this.Text = " ";
            this.groupBox1.ResumeLayout(false);
            this.groupBox4.ResumeLayout(false);
            this.groupBox4.PerformLayout();
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.GroupBox groupBox1;
        private System.Windows.Forms.Button button1;
        private BetterPicturebox betterPicturebox1;
        private System.Windows.Forms.GroupBox groupBox4;
        private System.Windows.Forms.TextBox textBox1;
        private System.Windows.Forms.Button button2;
        private System.Windows.Forms.TextBox textBox2;
        private System.Windows.Forms.Button button3;
        private System.Windows.Forms.Button button4;
        private ColorDisplay armor2ColorDisplay;
        private ColorDisplay nuclearBlackColorDisplay;
        private ColorDisplay nuclearYellowColorDisplay;
        private ColorDisplay rivet3ColorDisplay;
        private ColorDisplay rivet2ColorDisplay;
        private ColorDisplay rivet1ColorDisplay;
        private ColorDisplay hint1ColorDisplay;
        private ColorDisplay armor1ColorDisplay;
        private ColorDisplay hullColorDisplay;
        private System.Windows.Forms.FlowLayoutPanel flowLayoutPanel1;
        private ColorDisplay hint2ColorDisplay;
        private System.Windows.Forms.GroupBox textureGroupBox;
        private System.Windows.Forms.FlowLayoutPanel flowLayoutPanel3;
    }
}

