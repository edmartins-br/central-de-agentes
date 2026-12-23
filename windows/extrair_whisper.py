"""Extrai do pacote do Whisper so os tres arquivos usados. Uso: extrair_whisper.py PACOTE PASTA"""
import os, sys, tarfile

package, folder = sys.argv[1:]
wanted = {"small-encoder.int8.onnx", "small-decoder.int8.onnx", "small-tokens.txt"}
os.makedirs(folder, exist_ok=True)
with tarfile.open(package, "r:bz2") as t:
    for m in t:
        m.name = os.path.basename(m.name)
        if m.isfile() and m.name in wanted:
            t.extract(m, folder, filter="data")
os.remove(package)
