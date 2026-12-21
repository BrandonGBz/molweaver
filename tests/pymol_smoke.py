"""Opt-in integration test. Run with pytest tests/pymol_smoke.py."""

import struct
from pathlib import Path

from fastapi.testclient import TestClient


def test_pymol_api_smoke(tmp_path, monkeypatch):
    monkeypatch.setenv("PYMOL_OUTPUT_DIR", str(tmp_path / "output"))
    from app import app

    source = {"pdb_id": "1GYC"}
    with TestClient(app) as client:
        health = client.get("/health")
        assert health.status_code == 200, health.text
        assert health.json()["pymol_available"], health.text
        print(f"PyMOL backend: {health.json()['backend']}")

        inspection = client.post("/inspect", json={"source": source})
        assert inspection.status_code == 200, inspection.text
        assert inspection.json()["result"]["atom_count"] > 0

        alignment = client.post("/align", json={"reference": source, "mobile": source})
        assert alignment.status_code == 200, alignment.text
        assert alignment.json()["result"]["aligned_atoms"] > 0

        render = client.post(
            "/render",
            json={
                **source,
                "output_name": "smoke_1gyc",
                "width": 640,
                "height": 480,
                "ray": True,
                "export_session": True,
                "export_script": True,
            },
        )
        assert render.status_code == 200, render.text
        artifacts = render.json()
        image = client.get(artifacts["image_url"])
        assert image.status_code == 200
        assert image.content.startswith(b"\x89PNG\r\n\x1a\n")
        assert struct.unpack(">II", image.content[16:24]) == (640, 480)
        for kind in ("session", "script"):
            assert Path(artifacts[f"{kind}_path"]).stat().st_size > 0
            assert client.get(artifacts[f"{kind}_url"]).status_code == 200
