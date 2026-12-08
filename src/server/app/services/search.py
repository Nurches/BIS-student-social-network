"""One search over communities and events (final defence, 8 December 2026).

A query is split into words; a row matches when every word occurs, in any
letter case, in at least one of its text fields:

* a community: name or description;
* an event: title, description, location or the community's name.

Only what a student may already open is searched: confirmed communities and
published events of confirmed communities that have not ended yet (one whose
deadline passed is still found, after the open ones: the app shows it as
closed, FR-02). Both lists use the same objects as GET /communities and
GET /feed, so the app renders them with the widgets it already has.
"""

from ..db import Conn
from .events import _EVENT_SELECT, _PAGE_COLUMNS, EVENT_END_SQL
from .social import COMMUNITY_COLUMNS

SEARCH_LIMIT = 20  # per list; a search narrows, it does not page
MAX_TERMS = 5  # words after the fifth are ignored: they only narrow further


def like_patterns(query: str) -> list[str]:
    """`%word%` per word, with the LIKE wildcards of the query escaped, so a
    student who types `100%` or `C_lub` searches for those characters."""
    words = query.split()[:MAX_TERMS]
    escaped = (w.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_") for w in words)
    return [f"%{w}%" for w in escaped]


def search(conn: Conn, student_id: int, query: str) -> dict:
    patterns = like_patterns(query)
    if not patterns:
        return {"communities": [], "events": []}
    params = {
        "me": student_id,
        "student_id": student_id,
        "patterns": patterns,
        # A name that starts with the first word comes first.
        "prefix": patterns[0][1:],
    }

    communities = conn.execute(
        f"""
        SELECT {COMMUNITY_COLUMNS}
        FROM community c
        WHERE c.deleted_at IS NULL AND c.status = 'confirmed'
          AND NOT EXISTS (
              SELECT 1 FROM unnest(%(patterns)s::text[]) AS t(p)
              WHERE NOT (c.name ILIKE t.p OR COALESCE(c.description, '') ILIKE t.p)
          )
        ORDER BY c.name ILIKE %(prefix)s DESC, c.name, c.community_id
        LIMIT {SEARCH_LIMIT}
        """,  # noqa: S608 — only constants are interpolated, values are bound
        params,
    ).fetchall()

    events = conn.execute(
        f"""
        SELECT * FROM (
        WITH page AS (
            SELECT {_PAGE_COLUMNS}
            FROM event e
            JOIN community c ON c.community_id = e.community_id
            WHERE e.status = 'published'
              AND e.deleted_at IS NULL
              AND c.deleted_at IS NULL AND c.status = 'confirmed'
              AND {EVENT_END_SQL} > NOW()
              AND NOT EXISTS (
                  SELECT 1 FROM unnest(%(patterns)s::text[]) AS t(p)
                  WHERE NOT (e.title ILIKE t.p
                             OR COALESCE(e.description, '') ILIKE t.p
                             OR COALESCE(e.location, '') ILIKE t.p
                             OR c.name ILIKE t.p)
              )
            ORDER BY e.registration_deadline <= NOW(), e.registration_deadline, e.event_id
            LIMIT {SEARCH_LIMIT}
        )
        {_EVENT_SELECT}
        ) found
        -- Open for registration first, then the closed ones; soonest deadline first.
        ORDER BY found.registration_deadline <= NOW(), found.registration_deadline,
                 found.event_id
        """,  # noqa: S608 — only constants are interpolated, values are bound
        params,
    ).fetchall()

    return {"communities": communities, "events": events}
