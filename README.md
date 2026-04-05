# FluxTalk Pose Analysis Demo

Notebook demo for real-time pose, movement, and emotion analysis using MoveNet and DeepFace.

## Requirements

- **Python 3.11+** (enforced at runtime)

## Files

- `poseAnalysis.ipynb` - main notebook
- `Dockerfile` and `docker-compose.yml` - containerized Jupyter setup
- `requirements.txt` - local Python dependencies

## Run with Docker

```bash
docker compose up --build
```

## Run locally

```bash
python3.11 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Usage

- Open `poseAnalysis.ipynb` and run the cells in order.
- Use `videoAnalysis('path/to/video.mp4')` for a video file.
- Use the webcam cell for live analysis.

## Notes

- Docker does not mount a webcam by default.
- Live webcam use in Docker is practical on Linux with a device mapping like `/dev/video0:/dev/video0`.
- On macOS, use the local Python setup for webcam access.

## License

MIT. See `LICENSE`.
