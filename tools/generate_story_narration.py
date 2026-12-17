from __future__ import annotations

import argparse
import json
import re
import wave
from pathlib import Path
from typing import Any

from piper_tts import PiperVoice, SynthesisConfig


ASSET_ID_PATTERN = re.compile(r"^[a-z0-9_]+$")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Generate one Indonesian WAV narration file per exported story card."
    )
    parser.add_argument("--manifest", type=Path, required=True)
    parser.add_argument("--model", type=Path, required=True)
    parser.add_argument("--output-dir", type=Path, default=Path("audio/narration"))
    parser.add_argument("--overwrite", action="store_true")
    return parser.parse_args()


def load_manifest(path: Path) -> list[dict[str, str]]:
    data: Any = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(data, list):
        raise ValueError(f"Expected a list in narration manifest: {path}")

    entries: list[dict[str, str]] = []
    seen_ids: set[str] = set()
    for index, entry in enumerate(data):
        if not isinstance(entry, dict):
            raise ValueError(f"Manifest entry {index} must be an object.")
        asset_id = entry.get("id")
        text = entry.get("text")
        if not isinstance(asset_id, str) or not ASSET_ID_PATTERN.fullmatch(asset_id):
            raise ValueError(f"Manifest entry {index} has an invalid asset ID.")
        if asset_id in seen_ids:
            raise ValueError(f"Duplicate narration asset ID: {asset_id}")
        if not isinstance(text, str) or not text.strip():
            raise ValueError(f"Manifest entry {index} has no narration text.")
        seen_ids.add(asset_id)
        entries.append({"id": asset_id, "text": text})
    return entries


def generate_audio(entries: list[dict[str, str]], model_path: Path, output_dir: Path, overwrite: bool) -> int:
    voice = PiperVoice.load(str(model_path))
    synthesis = SynthesisConfig(
        volume=0.88,
        length_scale=1.08,
        sentence_silence=0.25,
    )
    output_dir.mkdir(parents=True, exist_ok=True)
    generated = 0

    for index, entry in enumerate(entries, start=1):
        output_path = output_dir / f"{entry['id']}.wav"
        if output_path.exists() and not overwrite:
            print(f"[{index}/{len(entries)}] Kept {output_path}")
            continue
        with wave.open(str(output_path), "wb") as wav_file:
            voice.synthesize_wav(entry["text"], wav_file, syn_config=synthesis)
        generated += 1
        print(f"[{index}/{len(entries)}] Wrote {output_path}")

    return generated


def main() -> None:
    args = parse_args()
    if not args.manifest.is_file():
        raise FileNotFoundError(f"Narration manifest not found: {args.manifest}")
    if not args.model.is_file():
        raise FileNotFoundError(f"Piper model not found: {args.model}")
    entries = load_manifest(args.manifest)
    generated = generate_audio(entries, args.model, args.output_dir, args.overwrite)
    print(f"Generated {generated} of {len(entries)} narration files.")


if __name__ == "__main__":
    main()
