# image_to_svg — Setup Guide

Vectorize raster images (PNG/JPG) to SVG using VTracer on ComfyUI.

## Requirements

- ComfyUI instance running and accessible via HTTP
- Minimal VRAM — this workflow does not use GPU models

## Custom Node Installation

### ComfyUI-ToSVG (VTracer)

This workflow requires the **ComfyUI-ToSVG** custom node, which wraps the VTracer raster-to-vector engine.

Install via ComfyUI Manager (recommended):

1. Open ComfyUI web UI
2. Click **Manager** button
3. Search for "ToSVG" or "VTracer"
4. Install **ComfyUI-ToSVG**
5. Restart ComfyUI

Or install manually:

```bash
cd ComfyUI/custom_nodes
git clone https://github.com/Yanick112/ComfyUI-ToSVG.git
cd ComfyUI-ToSVG
pip install -r requirements.txt
```

Restart ComfyUI after installation.

## Verify Installation

Open ComfyUI web UI and check that these nodes are available (right-click → Add Node):

1. **LoadImage** — built-in
2. **TS_ImageToSVGStringColor_Vtracer** — from ComfyUI-ToSVG
3. **TS_SaveSVGString** — from ComfyUI-ToSVG

If the TS_ nodes don't appear, check ComfyUI startup logs for import errors.

## Test Run

```bash
COMFYUI_URL=http://your-comfyui-host:8188 comfyui-vectorize input.png
```

The image is first uploaded to ComfyUI's input directory, then processed through VTracer.

## Parameters

| Parameter | Default | Description |
|-----------|---------|-------------|
| `image`   | required | Filename of an image already uploaded to ComfyUI (use `ComfyUI.upload_image` first) |

## Workflow JSON

The workflow template is at `lib/comfyui_workflows/workflows/image_to_svg.json`. It uses:

- **LoadImage** — loads the uploaded raster image (built-in)
- **TS_ImageToSVGStringColor_Vtracer** — converts raster to SVG string (custom node)
- **TS_SaveSVGString** — saves SVG to output directory (custom node)

## VTracer Tuning

The VTracer node has parameters for controlling vectorization quality. These are set in the workflow JSON template. Key parameters:

- **color_precision** — How many colors to use (higher = more detail, larger file)
- **filter_speckle** — Minimum area for shapes (filters noise)
- **corner_threshold** — Angle threshold for corner detection
- **path_precision** — Decimal precision for path coordinates

To customize, export a workflow from ComfyUI web UI with your preferred settings, then register it as a custom workflow.

## Troubleshooting

- **"Node type not found: TS_ImageToSVGStringColor_Vtracer"** — Custom node not installed. Follow installation steps above.
- **Empty SVG output** — Check the input image has clear outlines. Very photographic images produce large, complex SVGs.
- **"Image not found"** — The image must be uploaded first. Use `ComfyUI.upload_image(data, filename: "name.png")` before running the workflow.
