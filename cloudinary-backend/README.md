# Brave Cloudinary Backend

This backend provides a simple secure image upload endpoint for the Brave Flutter app.

## Setup

1. Create a `.env` file with Cloudinary credentials:

```env
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
PORT=3000
```

2. Install dependencies:

```bash
cd cloudinary-backend
npm install
```

3. Start the server:

```bash
npm start
```

## API

POST `/upload`
- form field: `file`
- response: Cloudinary upload JSON, including `secure_url`

Use the backend URL from Flutter to upload images securely.
