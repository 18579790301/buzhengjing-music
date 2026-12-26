import sqlite3
import os
from contextlib import contextmanager

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
DATA_DIR = os.path.join(BASE_DIR, "data")
DB_PATH = os.path.join(DATA_DIR, "music.db")

os.makedirs(DATA_DIR, exist_ok=True)

SCHEMA = """
CREATE TABLE IF NOT EXISTS composers (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  birth_year TEXT,
  death_year TEXT,
  country TEXT,
  period TEXT,
  bio TEXT,
  works_note TEXT,
  status TEXT DEFAULT '可上线',
  created_at TEXT DEFAULT (datetime('now','localtime')),
  updated_at TEXT DEFAULT (datetime('now','localtime'))
);

CREATE TABLE IF NOT EXISTS instruments (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  family TEXT,
  timbre TEXT,
  works_intro TEXT,
  related TEXT,
  status TEXT DEFAULT '可上线',
  created_at TEXT DEFAULT (datetime('now','localtime'))
);

CREATE TABLE IF NOT EXISTS tracks (
  id TEXT PRIMARY KEY,
  title_cn TEXT NOT NULL,
  title_original TEXT,
  aliases TEXT,
  composer_id TEXT,
  country TEXT,
  region TEXT,
  period TEXT,
  genre TEXT,
  instrument TEXT,
  performance_form TEXT,
  key TEXT,
  mode TEXT,
  work_number TEXT,
  collection TEXT,
  movement TEXT,
  duration_seconds INTEGER,
  mood TEXT,
  scene TEXT,
  difficulty TEXT,
  theme TEXT,
  zone TEXT,
  fusion_type TEXT,
  famous_segments TEXT,
  cover TEXT,
  summary TEXT,
  background TEXT,
  listening_points TEXT,
  music_theory TEXT,
  related TEXT,
  audio_url TEXT,
  audio_source TEXT,
  license_type TEXT,
  license_proof TEXT,
  allow_commercial INTEGER DEFAULT 0,
  require_attribution INTEGER DEFAULT 0,
  license_note TEXT,
  status TEXT DEFAULT '待版权审核',
  created_at TEXT DEFAULT (datetime('now','localtime')),
  updated_at TEXT DEFAULT (datetime('now','localtime'))
);

CREATE TABLE IF NOT EXISTS playlists (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  desc TEXT,
  cover TEXT,
  tracks TEXT,
  status TEXT DEFAULT '可上线',
  created_at TEXT DEFAULT (datetime('now','localtime'))
);

CREATE TABLE IF NOT EXISTS knowledge_articles (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  category TEXT,
  body TEXT,
  related_track_id TEXT,
  status TEXT DEFAULT '可上线',
  created_at TEXT DEFAULT (datetime('now','localtime'))
);

CREATE TABLE IF NOT EXISTS audit_log (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  action TEXT,
  target_type TEXT,
  target_id TEXT,
  operator TEXT,
  note TEXT,
  created_at TEXT DEFAULT (datetime('now','localtime'))
);
"""


def get_conn():
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    conn.execute("PRAGMA foreign_keys = ON")
    return conn


@contextmanager
def db_session():
    conn = get_conn()
    try:
        yield conn
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()


def init_db():
    with db_session() as conn:
        conn.executescript(SCHEMA)


def rows_to_dicts(rows):
    return [dict(r) for r in rows]
