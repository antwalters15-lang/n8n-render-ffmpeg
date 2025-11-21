# n8n with FFmpeg for Render.com

This repository contains a custom Docker configuration for running n8n with FFmpeg support on Render.com.

## What's Included

- **n8n**: Latest version from official Docker image
- **FFmpeg**: Full FFmpeg installation with all major codecs
- **Optimized for Render.com**: Ready-to-deploy configuration

## Features

✅ **Video Processing**: Full FFmpeg capabilities for video editing
✅ **Audio Processing**: Extract, mix, and convert audio formats
✅ **Community Nodes Compatible**: Works with all FFmpeg community nodes
✅ **Free Tier Compatible**: Optimized for Render.com free tier

## Deployment on Render.com

### Quick Deploy

1. **Fork or clone this repository**
2. **Go to Render.com Dashboard**
3. **Create New Web Service**
   - Connect this GitHub repository
   - Render will auto-detect the Dockerfile
4. **Configure Environment Variables** (see below)
5. **Deploy!**

### Environment Variables

Set these in Render.com Dashboard → Environment:

```env
# Basic Configuration
N8N_PORT=5678
N8N_PROTOCOL=http
WEBHOOK_URL=https://your-app-name.onrender.com/

# Authentication (Required)
N8N_BASIC_AUTH_ACTIVE=true
N8N_BASIC_AUTH_USER=admin
N8N_BASIC_AUTH_PASSWORD=your_secure_password_here

# Performance
N8N_PAYLOAD_SIZE_MAX=256
EXECUTIONS_TIMEOUT=3600
EXECUTIONS_TIMEOUT_MAX=7200

# Community Nodes
N8N_COMMUNITY_PACKAGES_ENABLED=true

# Memory (Optional)
NODE_OPTIONS=--max-old-space-size=2048
```

## FFmpeg Capabilities

This build includes support for:

### Video Codecs
- H.264 (libx264)
- H.265 (libx265)
- VP8/VP9
- AV1

### Audio Codecs
- MP3 (libmp3lame)
- AAC
- Opus
- Vorbis
- FLAC

### Container Formats
- MP4
- WebM
- MKV
- AVI
- MOV

## Recommended Community Nodes

Install these in n8n after deployment:

### MediaFX (Best for Video Editing)
```
@dandacompany/n8n-nodes-mediafx
```

**Features:**
- Video merge, trim, transitions, fade
- Audio extraction & mixing
- Watermarking
- Text overlays & subtitles

### FFmpeg Basic Operations
```
n8n-nodes-ffmpeg
```

**Features:**
- Merge videos
- Overlay audio
- Get media info
- Custom commands

### FFmpeg Conversion
```
@saitrogen/n8n-nodes-ffmpeg
```

**Features:**
- Format conversion
- Audio extraction
- Video resizing

## Testing FFmpeg

After deployment, test FFmpeg with this workflow:

1. Create new workflow in n8n
2. Add **Execute Command** node
3. Set command to: `ffmpeg -version`
4. Execute workflow
5. You should see FFmpeg version info

## Usage Examples

### Example 1: Video Trimming
```bash
ffmpeg -i input.mp4 -ss 00:00:10 -t 00:00:30 -c copy output.mp4
```

### Example 2: Format Conversion
```bash
ffmpeg -i input.mp4 -c:v libx264 -crf 23 output.mp4
```

### Example 3: Extract Audio
```bash
ffmpeg -i video.mp4 -vn -acodec libmp3lame audio.mp3
```

### Example 4: Add Watermark
```bash
ffmpeg -i video.mp4 -i logo.png -filter_complex "overlay=10:10" output.mp4
```

## Resource Requirements

### Minimum (Free Tier)
- **RAM**: 512 MB
- **CPU**: Shared
- **Storage**: Ephemeral (use external storage for videos)

### Recommended (Paid Tier)
- **RAM**: 2 GB or more
- **CPU**: Dedicated
- **Storage**: Persistent disk for temp files

## Troubleshooting

### FFmpeg Not Found
- Check build logs for "Installing ffmpeg"
- Verify Dockerfile is in repository root
- Redeploy service

### Out of Memory
- Increase RAM in Render.com plan
- Process smaller videos
- Set `NODE_OPTIONS=--max-old-space-size=4096`

### Execution Timeout
- Increase `EXECUTIONS_TIMEOUT` environment variable
- Process videos in smaller chunks
- Use lower resolution/quality settings

## File Structure

```
n8n-render-ffmpeg/
├── Dockerfile          # Main Docker configuration
├── .dockerignore      # Files to exclude from build
└── README.md          # This file
```

## Support & Resources

- **n8n Documentation**: https://docs.n8n.io
- **n8n Community**: https://community.n8n.io
- **Render Documentation**: https://render.com/docs
- **FFmpeg Documentation**: https://ffmpeg.org/documentation.html

## License

This project uses:
- n8n: Fair-code licensed (Apache 2.0 with Commons Clause)
- FFmpeg: LGPL/GPL licensed
- Configuration files: MIT License

## Contributing

Feel free to submit issues or pull requests for improvements!

## Author

Created for viral video automation workflows on Render.com free tier.

---

**Ready to create viral content with n8n + FFmpeg!** 🎬🚀
