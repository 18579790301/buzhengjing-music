from typing import List, Optional
from pydantic import BaseModel


class ComposerIn(BaseModel):
    name: str
    birth_year: Optional[str] = None
    death_year: Optional[str] = None
    country: Optional[str] = None
    period: Optional[str] = None
    bio: Optional[str] = None
    works_note: Optional[str] = None
    status: Optional[str] = "可上线"


class InstrumentIn(BaseModel):
    name: str
    family: Optional[str] = None
    timbre: Optional[str] = None
    works_intro: Optional[str] = None
    related: Optional[List[str]] = None
    status: Optional[str] = "可上线"


class TrackIn(BaseModel):
    title_cn: str
    title_original: Optional[str] = None
    aliases: Optional[List[str]] = None
    composer_id: Optional[str] = None
    country: Optional[str] = None
    region: Optional[str] = None
    period: Optional[str] = None
    genre: Optional[str] = None
    instrument: Optional[List[str]] = None
    performance_form: Optional[str] = None
    key: Optional[str] = None
    mode: Optional[str] = None
    work_number: Optional[str] = None
    collection: Optional[str] = None
    movement: Optional[str] = None
    duration_seconds: Optional[int] = None
    mood: Optional[List[str]] = None
    scene: Optional[List[str]] = None
    difficulty: Optional[str] = None
    theme: Optional[List[str]] = None
    zone: Optional[str] = None
    fusion_type: Optional[str] = None
    famous_segments: Optional[List[dict]] = None
    cover: Optional[str] = None
    summary: Optional[str] = None
    background: Optional[str] = None
    listening_points: Optional[List[str]] = None
    music_theory: Optional[str] = None
    related: Optional[List[str]] = None
    audio_url: Optional[str] = None
    audio_source: Optional[str] = None
    license_type: Optional[str] = None
    license_proof: Optional[str] = None
    allow_commercial: Optional[bool] = False
    require_attribution: Optional[bool] = False
    license_note: Optional[str] = None
    status: Optional[str] = "待版权审核"


class PlaylistIn(BaseModel):
    name: str
    desc: Optional[str] = None
    cover: Optional[str] = None
    tracks: Optional[List[str]] = None
    status: Optional[str] = "可上线"


class KnowledgeIn(BaseModel):
    title: str
    category: Optional[str] = None
    body: Optional[str] = None
    related_track_id: Optional[str] = None
    status: Optional[str] = "可上线"
