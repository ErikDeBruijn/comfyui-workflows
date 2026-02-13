# text_to_image — Setup Guide

Generate images from text prompts using Flux.1-dev on ComfyUI.

## Requirements

- ComfyUI instance running and accessible via HTTP
- ~24 GB VRAM recommended (works with 12 GB at lower resolutions)

## Model Downloads

### UNET (Flux.1-dev)

Download `flux1-dev.safetensors` from Hugging Face:

```
https://huggingface.co/black-forest-labs/FLUX.1-dev
```

Place in: `ComfyUI/models/diffusion_models/flux1-dev.safetensors`

Requires a Hugging Face account and accepting the model license.

### CLIP Text Encoders (DualCLIPLoader)

This workflow uses two CLIP models simultaneously:

1. **clip_l** — `clip_l.safetensors`
   - Source: included in many Stable Diffusion checkpoints, or download from Hugging Face
   - Place in: `ComfyUI/models/clip/clip_l.safetensors`

2. **t5xxl** — `t5xxl_fp16.safetensors`
   - Source: `https://huggingface.co/comfyanonymous/flux_text_encoders`
   - Place in: `ComfyUI/models/clip/t5xxl_fp16.safetensors`
   - ~9.5 GB — use `t5xxl_fp8_e4m3fn.safetensors` (~4.9 GB) if VRAM constrained

### VAE

Download `ae.safetensors`:

```
https://huggingface.co/black-forest-labs/FLUX.1-dev
```

Place in: `ComfyUI/models/vae/ae.safetensors`

## Verify Installation

Open ComfyUI web UI and check:

1. **UNETLoader** node can find `flux1-dev.safetensors`
2. **DualCLIPLoader** node can find `clip_l.safetensors` and `t5xxl_fp16.safetensors`
3. **VAELoader** node can find `ae.safetensors`

## Test Run

```bash
COMFYUI_URL=http://your-comfyui-host:8188 comfyui-generate "a red circle on white background"
```

## Parameters

| Parameter | Default | Description |
|-----------|---------|-------------|
| `prompt`  | required | Text description of the image |
| `width`   | 512 | Image width in pixels |
| `height`  | 512 | Image height in pixels |
| `steps`   | 20 | Diffusion steps (higher = better quality, slower) |
| `seed`    | random | Deterministic seed for reproducibility |

## Workflow JSON

The workflow template is at `lib/comfyui_workflows/workflows/text_to_image.json`. It uses these ComfyUI nodes:

- **KSampler** — sampling with euler scheduler
- **EmptySD3LatentImage** — latent space initialization
- **CLIPTextEncode** — text encoding via DualCLIPLoader
- **VAEDecode** — latent to pixel conversion
- **SaveImage** — output
- **UNETLoader** — loads flux1-dev model
- **DualCLIPLoader** — loads both CLIP models
- **VAELoader** — loads the VAE

All of these are built-in ComfyUI nodes. No custom nodes required.

## Troubleshooting

- **"Model not found"** — Check file paths match exactly. ComfyUI is case-sensitive.
- **Out of memory** — Reduce resolution (256x256) or use fp8 CLIP model.
- **Slow generation** — First run loads models into VRAM. Subsequent runs are faster.
