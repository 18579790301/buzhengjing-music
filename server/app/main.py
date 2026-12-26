import json
import os
from typing import Optional, List

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles
from pydantic import BaseModel

from .db import db_session, rows_to_dicts
from .seed import seed_if_empty
from .models import TrackIn, ComposerIn, InstrumentIn, PlaylistIn, KnowledgeIn

app = FastAPI(title="不正经音乐 API", version="0.1.0")

app.add_middleware(
    CORSMiddleware, allow_origins=["*"], allow_methods=["*"], allow_headers=["*"]
)

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
ADMIN_DIR = os.path.join(BASE_DIR, "..", "..", "admin")


def jload(s, default=None):
    if default is None:
        default = []
    if not s:
        return default
    try:
        return json.loads(s)
    except Exception:
        return default


def log_action(conn, action, target_type, target_id, note="", operator="admin"):
    conn.execute(
        "INSERT INTO audit_log(action,target_type,target_id,operator,note) VALUES (?,?,?,?,?)",
        (action, target_type, target_id, operator, note),
    )


def serialize_track(r):
    d = dict(r)
    for f in ("instrument", "mood", "scene", "theme", "related", "famous_segments", "listening_points", "aliases"):
        if f in d:
            d[f] = jload(d[f])
    return d


@app.on_event("startup")
def startup():
    seed_if_empty()


@app.get("/api/health")
def health():
    return {"ok": True, "service": "music-player"}


# ---------- 曲目 ----------
@app.get("/api/tracks")
def list_tracks(
    zone: Optional[str] = None, country: Optional[str] = None, period: Optional[str] = None,
    genre: Optional[str] = None, instrument: Optional[str] = None, mood: Optional[str] = None,
    scene: Optional[str] = None, difficulty: Optional[str] = None, q: Optional[str] = None,
    status: Optional[str] = None,
):
    sql = "SELECT * FROM tracks WHERE 1=1"
    args = []
    if zone: sql += " AND zone=?"; args.append(zone)
    if country: sql += " AND country=?"; args.append(country)
    if period: sql += " AND period LIKE ?"; args.append(f"%{period}%")
    if genre: sql += " AND genre=?"; args.append(genre)
    if instrument: sql += " AND instrument LIKE ?"; args.append(f'%"{instrument}"%')
    if mood: sql += " AND mood LIKE ?"; args.append(f'%"{mood}"%')
    if scene: sql += " AND scene LIKE ?"; args.append(f'%"{scene}"%')
    if difficulty: sql += " AND difficulty=?"; args.append(difficulty)
    if status: sql += " AND status=?"; args.append(status)
    if q:
        sql += " AND (title_cn LIKE ? OR title_original LIKE ? OR genre LIKE ? OR period LIKE ?)"
        args += [f"%{q}%", f"%{q}%", f"%{q}%", f"%{q}%"]
    sql += " ORDER BY zone, title_cn"
    with db_session() as conn:
        rows = conn.execute(sql, args).fetchall()
        comps = {r["id"]: r["name"] for r in conn.execute("SELECT id,name FROM composers").fetchall()}
    out = [serialize_track(r) for r in rows_to_dicts(rows)]
    for d in out:
        d["composer_name"] = comps.get(d.get("composer_id"))
    return out


@app.get("/api/tracks/{tid}")
def get_track(tid: str):
    with db_session() as conn:
        r = conn.execute("SELECT * FROM tracks WHERE id=?", (tid,)).fetchone()
        c = conn.execute("SELECT name FROM composers WHERE id=(?)", (r["composer_id"],)).fetchone() if r and r["composer_id"] else None
    if not r:
        raise HTTPException(404, "曲目不存在")
    d = serialize_track(r)
    d["composer_name"] = c["name"] if c else None
    return d


@app.post("/api/tracks")
def create_track(body: TrackIn):
    import uuid
    data = body.model_dump()
    tid = "t" + uuid.uuid4().hex[:8]
    with db_session() as conn:
        conn.execute("""INSERT INTO tracks(id,title_cn,title_original,composer_id,country,period,genre,instrument,performance_form,key,duration_seconds,mood,scene,difficulty,zone,fusion_type,summary,background,listening_points,music_theory,related,audio_url,audio_source,license_type,license_proof,allow_commercial,require_attribution,license_note,status)
            VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)""",
            (tid, data["title_cn"], data["title_original"], data["composer_id"], data["country"], data["period"], data["genre"],
             json.dumps(data["instrument"], ensure_ascii=False), data["performance_form"], data["key"], data["duration_seconds"],
             json.dumps(data["mood"], ensure_ascii=False), json.dumps(data["scene"], ensure_ascii=False), data["difficulty"], data["zone"],
             data["fusion_type"], data["summary"], data["background"], json.dumps(data["listening_points"], ensure_ascii=False),
             data["music_theory"], json.dumps(data["related"], ensure_ascii=False), data["audio_url"], data["audio_source"],
             data["license_type"], data["license_proof"], int(bool(data["allow_commercial"])), int(bool(data["require_attribution"])),
             data["license_note"], data["status"]))
        log_action(conn, "create", "track", tid, data["title_cn"])
    return {"ok": True, "id": tid}


@app.put("/api/tracks/{tid}")
def update_track(tid: str, body: TrackIn):
    data = body.model_dump()
    with db_session() as conn:
        exists = conn.execute("SELECT id FROM tracks WHERE id=?", (tid,)).fetchone()
        if not exists:
            raise HTTPException(404, "曲目不存在")
        conn.execute("""UPDATE tracks SET title_cn=?,title_original=?,composer_id=?,country=?,period=?,genre=?,instrument=?,performance_form=?,key=?,duration_seconds=?,mood=?,scene=?,difficulty=?,zone=?,fusion_type=?,summary=?,background=?,listening_points=?,music_theory=?,related=?,audio_url=?,audio_source=?,license_type=?,license_proof=?,allow_commercial=?,require_attribution=?,license_note=?,status=? WHERE id=?""",
            (data["title_cn"], data["title_original"], data["composer_id"], data["country"], data["period"], data["genre"],
             json.dumps(data["instrument"], ensure_ascii=False), data["performance_form"], data["key"], data["duration_seconds"],
             json.dumps(data["mood"], ensure_ascii=False), json.dumps(data["scene"], ensure_ascii=False), data["difficulty"], data["zone"],
             data["fusion_type"], data["summary"], data["background"], json.dumps(data["listening_points"], ensure_ascii=False),
             data["music_theory"], json.dumps(data["related"], ensure_ascii=False), data["audio_url"], data["audio_source"],
             data["license_type"], data["license_proof"], int(bool(data["allow_commercial"])), int(bool(data["require_attribution"])),
             data["license_note"], data["status"], tid))
        log_action(conn, "update", "track", tid, data["title_cn"])
    return {"ok": True}


@app.patch("/api/tracks/{tid}/status")
def track_status(tid: str, status: str, note: Optional[str] = None):
    with db_session() as conn:
        exists = conn.execute("SELECT id FROM tracks WHERE id=?", (tid,)).fetchone()
        if not exists:
            raise HTTPException(404, "曲目不存在")
        conn.execute("UPDATE tracks SET status=?, updated_at=datetime('now','localtime') WHERE id=?", (status, tid))
        log_action(conn, "status", "track", tid, note or status)
    return {"ok": True}


@app.delete("/api/tracks/{tid}")
def delete_track(tid: str):
    with db_session() as conn:
        conn.execute("DELETE FROM tracks WHERE id=?", (tid,))
        log_action(conn, "delete", "track", tid)
    return {"ok": True}


# ---------- 作曲家 ----------
@app.get("/api/composers")
def list_composers():
    with db_session() as conn:
        rows = conn.execute("SELECT * FROM composers ORDER BY name").fetchall()
    return rows_to_dicts(rows)


@app.get("/api/composers/{cid}")
def get_composer(cid: str):
    with db_session() as conn:
        r = conn.execute("SELECT * FROM composers WHERE id=?", (cid,)).fetchone()
    if not r:
        raise HTTPException(404, "作曲家不存在")
    return dict(r)


@app.post("/api/composers")
def create_composer(body: ComposerIn):
    d = body.model_dump()
    with db_session() as conn:
        cur = conn.execute("INSERT INTO composers(name,birth_year,death_year,country,period,bio,works_note,status) VALUES (?,?,?,?,?,?,?,?)",
            (d["name"], d["birth_year"], d["death_year"], d["country"], d["period"], d["bio"], None, d["status"]))
        log_action(conn, "create", "composer", str(cur.lastrowid), d["name"])
    return {"ok": True}


@app.put("/api/composers/{cid}")
def update_composer(cid: str, body: ComposerIn):
    d = body.model_dump()
    with db_session() as conn:
        conn.execute("UPDATE composers SET name=?,birth_year=?,death_year=?,country=?,period=?,bio=?,status=? WHERE id=?",
            (d["name"], d["birth_year"], d["death_year"], d["country"], d["period"], d["bio"], d["status"], cid))
        log_action(conn, "update", "composer", cid, d["name"])
    return {"ok": True}


@app.delete("/api/composers/{cid}")
def delete_composer(cid: str):
    with db_session() as conn:
        conn.execute("DELETE FROM composers WHERE id=?", (cid,))
        log_action(conn, "delete", "composer", cid)
    return {"ok": True}


# ---------- 乐器 ----------
@app.get("/api/instruments")
def list_instruments():
    with db_session() as conn:
        rows = conn.execute("SELECT * FROM instruments ORDER BY name").fetchall()
    out = rows_to_dicts(rows)
    for r in out:
        r["related"] = jload(r.get("related"))
    return out


@app.post("/api/instruments")
def create_instrument(body: InstrumentIn):
    d = body.model_dump()
    with db_session() as conn:
        conn.execute("INSERT INTO instruments(name,family,timbre,works_intro,related,status) VALUES (?,?,?,?,?,?)",
            (d["name"], d["family"], d["timbre"], d["works_intro"], json.dumps(d["related"], ensure_ascii=False), d["status"]))
        log_action(conn, "create", "instrument", d["name"])
    return {"ok": True}


@app.put("/api/instruments/{iid}")
def update_instrument(iid: str, body: InstrumentIn):
    d = body.model_dump()
    with db_session() as conn:
        conn.execute("UPDATE instruments SET name=?,family=?,timbre=?,works_intro=?,related=?,status=? WHERE id=?",
            (d["name"], d["family"], d["timbre"], d["works_intro"], json.dumps(d["related"], ensure_ascii=False), d["status"], iid))
    return {"ok": True}


@app.delete("/api/instruments/{iid}")
def delete_instrument(iid: str):
    with db_session() as conn:
        conn.execute("DELETE FROM instruments WHERE id=?", (iid,))
    return {"ok": True}


# ---------- 歌单 ----------
@app.get("/api/playlists")
def list_playlists():
    with db_session() as conn:
        rows = conn.execute("SELECT * FROM playlists ORDER BY name").fetchall()
    out = rows_to_dicts(rows)
    for r in out:
        r["tracks"] = jload(r.get("tracks"))
    return out


@app.post("/api/playlists")
def create_playlist(body: PlaylistIn):
    d = body.model_dump()
    with db_session() as conn:
        conn.execute("INSERT INTO playlists(name,desc,cover,tracks,status) VALUES (?,?,?,?,?)",
            (d["name"], d["desc"], d["cover"], json.dumps(d["tracks"], ensure_ascii=False), d["status"]))
        log_action(conn, "create", "playlist", d["name"])
    return {"ok": True}


@app.put("/api/playlists/{pid}")
def update_playlist(pid: str, body: PlaylistIn):
    d = body.model_dump()
    with db_session() as conn:
        conn.execute("UPDATE playlists SET name=?,desc=?,cover=?,tracks=?,status=? WHERE id=?",
            (d["name"], d["desc"], d["cover"], json.dumps(d["tracks"], ensure_ascii=False), d["status"], pid))
    return {"ok": True}


@app.delete("/api/playlists/{pid}")
def delete_playlist(pid: str):
    with db_session() as conn:
        conn.execute("DELETE FROM playlists WHERE id=?", (pid,))
    return {"ok": True}


# ---------- 知识文章 / 审计 ----------
@app.get("/api/knowledge")
def list_knowledge():
    with db_session() as conn:
        rows = conn.execute("SELECT * FROM knowledge_articles ORDER BY created_at DESC").fetchall()
    return rows_to_dicts(rows)


@app.post("/api/knowledge")
def create_knowledge(body: KnowledgeIn):
    d = body.model_dump()
    with db_session() as conn:
        conn.execute("INSERT INTO knowledge_articles(title,category,body,related_track_id,status) VALUES (?,?,?,?,?)",
            (d["title"], d["category"], d["body"], d["related_track_id"], d["status"]))
    return {"ok": True}


@app.get("/api/audit-logs")
def audit_logs(limit: int = 50):
    with db_session() as conn:
        rows = conn.execute("SELECT * FROM audit_log ORDER BY id DESC LIMIT ?", (limit,)).fetchall()
    return rows_to_dicts(rows)


# 后台静态页
if os.path.isdir(ADMIN_DIR):
    app.mount("/admin", StaticFiles(directory=ADMIN_DIR, html=True), name="admin")
