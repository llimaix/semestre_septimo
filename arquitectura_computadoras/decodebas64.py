import argparse
import base64
from pathlib import Path

#!/usr/bin/env python3

def decode_base64_file(input_path: Path, output_path: Path) -> None:
    data = input_path.read_text(encoding="utf-8").strip()
    raw = base64.b64decode(data, validate=True)
    output_path.write_bytes(raw)

def main() -> None:
    parser = argparse.ArgumentParser(description="Decodifica Base64 y guarda un archivo binario (PDF/PNG).")
    parser.add_argument("input", help="Ruta del archivo con texto Base64")
    parser.add_argument("output", help="Ruta de salida (ej: salida.pdf o salida.png)")
    args = parser.parse_args()

    decode_base64_file(Path(args.input), Path(args.output))
    print(f"Archivo guardado en: {args.output}")

if __name__ == "__main__":
    main()