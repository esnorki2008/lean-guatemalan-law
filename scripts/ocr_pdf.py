"""OCR de un PDF escaneado con RapidOCR. Uso: python -I scripts/ocr_pdf.py entrada.pdf salida.txt [dpi] [pag_ini pag_fin]
Ordena las líneas por posición (columna única) y separa páginas con una línea en blanco."""
import sys, fitz, numpy as np
from rapidocr_onnxruntime import RapidOCR
pdf, out = sys.argv[1], sys.argv[2]
dpi = int(sys.argv[3]) if len(sys.argv) > 3 else 200
doc = fitz.open(pdf)
a = int(sys.argv[4]) - 1 if len(sys.argv) > 5 else 0
b = int(sys.argv[5]) if len(sys.argv) > 5 else len(doc)
eng = RapidOCR()
with open(out, "w", encoding="utf-8") as f:
    for i in range(a, b):
        pix = doc[i].get_pixmap(dpi=dpi)
        img = np.frombuffer(pix.samples, dtype=np.uint8).reshape(pix.height, pix.width, pix.n)[:, :, :3]
        res, _ = eng(img)
        lines = []
        for box, txt, conf in (res or []):
            ys = [p[1] for p in box]; xs = [p[0] for p in box]
            lines.append((sum(ys) / 4, min(xs), max(ys) - min(ys), txt))
        lines.sort()
        rows, cur, cy, ch = [], [], None, 0
        for y, x, h, t in lines:
            if cy is None or abs(y - cy) > max(ch, h) * 0.6:
                if cur: rows.append(cur)
                cur, cy, ch = [(x, t)], y, h
            else:
                cur.append((x, t))
        if cur: rows.append(cur)
        for r in rows:
            f.write(" ".join(t for _, t in sorted(r)) + "\n")
        f.write("\n")
        print(f"pág {i+1}/{b}", file=sys.stderr, flush=True)
