const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');
const multer = require('multer');
const streamifier = require('streamifier');
const cloudinary = require('cloudinary').v2;

dotenv.config();

const app = express();
const upload = multer();

cloudinary.config({
  cloud_name: process.env.CLOUDINARY_CLOUD_NAME,
  api_key: process.env.CLOUDINARY_API_KEY,
  api_secret: process.env.CLOUDINARY_API_SECRET,
});

app.use(cors());
app.use(express.json());

app.get('/', (req, res) => {
  res.json({ message: 'Brave Cloudinary backend is running.' });
});

app.post('/upload', upload.single('file'), async (req, res) => {
  if (!req.file) {
    return res.status(400).json({ error: 'Missing file field.' });
  }

  const uploadStream = cloudinary.uploader.upload_stream(
    {
      folder: 'brave',
      resource_type: 'image',
      overwrite: false,
    },
    (error, result) => {
      if (error) {
        console.error('Cloudinary upload error:', error);
        return res.status(500).json({ error: error.message || 'Upload failed.' });
      }
      res.json(result);
    },
  );

  streamifier.createReadStream(req.file.buffer).pipe(uploadStream);
});

const port = process.env.PORT || 3000;
app.listen(port, () => {
  console.log(`Cloudinary backend listening on http://localhost:${port}`);
});
