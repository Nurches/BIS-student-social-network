"""GET /search: one query over communities and events (final defence)."""

from datetime import UTC, datetime, timedelta

from .conftest import Data

SEARCH = "/api/v1/search"


def _describe(data: Data, event_id: int, *, description: str = "", location: str = "") -> None:
    data.conn.execute(
        "UPDATE event SET description = %s, location = %s WHERE event_id = %s",
        (description or None, location or None, event_id),
    )


def _search(data: Data, student_id: int, q: str) -> dict:
    response = data.client.get(SEARCH, params={"q": q}, headers=data.headers(student_id))
    assert response.status_code == 200, response.text
    return response.json()


def test_one_query_finds_communities_and_events(data: Data) -> None:
    me = data.student()
    owner = data.student()
    it_club = data.community(owner, name="IT Club")
    career = data.community(owner, name="Career Center")
    data.conn.execute(
        "UPDATE community SET description = 'Hackathons and IT talks' WHERE community_id = %s",
        (career,),
    )
    hackathon = data.event(career, title="Spring Hackathon")
    data.event(it_club, title="Chess night")

    body = _search(data, me, "hackathon")

    assert [c["community_id"] for c in body["communities"]] == [career]
    assert [e["event_id"] for e in body["events"]] == [hackathon]
    # The same objects as GET /communities and GET /feed.
    assert body["communities"][0]["is_subscribed"] is False
    assert body["events"][0]["community_name"] == "Career Center"
    assert body["events"][0]["free_places"] == 30


def test_event_matches_on_title_description_location_or_community_name(data: Data) -> None:
    me = data.student()
    club = data.community(data.student(), name="Debate Society")
    by_title = data.event(club, title="Python workshop")
    by_description = data.event(club, title="Evening A")
    _describe(data, by_description, description="We write Python together")
    by_location = data.event(club, title="Evening B")
    _describe(data, by_location, location="Python room 401")
    unrelated = data.event(club, title="Unrelated")

    found = {e["event_id"] for e in _search(data, me, "python")["events"]}
    assert found == {by_title, by_description, by_location}

    # Every event of the community is found by the community's name.
    by_community = {e["event_id"] for e in _search(data, me, "debate")["events"]}
    assert by_community == {by_title, by_description, by_location, unrelated}


def test_every_word_must_match_somewhere(data: Data) -> None:
    me = data.student()
    owner = data.student()
    club = data.community(owner, name="Career Center")
    day = data.event(club, title="Career Day")
    data.event(data.community(owner, name="IT Club"), title="Open Day")

    assert [e["event_id"] for e in _search(data, me, "  career   day ")["events"]] == [day]
    # "center" is in the community name, "day" in the title: still one match.
    assert [e["event_id"] for e in _search(data, me, "day center")["events"]] == [day]
    assert _search(data, me, "career xyz")["events"] == []


def test_any_letter_case_also_in_russian_and_kazakh(data: Data) -> None:
    me = data.student()
    club = data.community(data.student(), name="Киноклуб")
    film = data.event(club, title="Қазақ киносы кеші")

    assert [c["community_id"] for c in _search(data, me, "КИНОКЛУБ")["communities"]] == [club]
    assert [e["event_id"] for e in _search(data, me, "ҚАЗАҚ")["events"]] == [film]


def test_like_wildcards_are_plain_characters(data: Data) -> None:
    me = data.student()
    club = data.community(data.student(), name="Club")
    sale = data.event(club, title="100% free pizza")
    data.event(club, title="1000 free coffee")
    underscore = data.event(club, title="snake_case talk")
    data.event(club, title="snakeXcase talk")

    assert [e["event_id"] for e in _search(data, me, "100%")["events"]] == [sale]
    assert [e["event_id"] for e in _search(data, me, "snake_case")["events"]] == [underscore]


def test_only_what_a_student_may_open_is_found(data: Data) -> None:
    me = data.student()
    owner = data.student()
    now = datetime.now(UTC)
    club = data.community(owner, name="Robotics Club")
    data.community(owner, name="Robotics Pending", confirmed=False)
    data.community(owner, name="Robotics Rejected", status="rejected")
    deleted = data.community(owner, name="Robotics Deleted")
    data.conn.execute("UPDATE community SET deleted_at = NOW() WHERE community_id = %s", (deleted,))
    pending = data.community(data.student(), name="Other pending", confirmed=False)

    visible = data.event(club, title="Robotics demo")
    data.event(club, title="Robotics draft", status="draft")
    data.event(club, title="Robotics cancelled", status="cancelled")
    data.event(
        club,
        title="Robotics ended",
        deadline=now - timedelta(days=2),
        starts_at=now - timedelta(hours=3),
    )
    removed = data.event(club, title="Robotics removed")
    data.conn.execute("UPDATE event SET deleted_at = NOW() WHERE event_id = %s", (removed,))
    data.event(pending, title="Robotics of a pending community")
    data.event(deleted, title="Robotics of a deleted community")

    body = _search(data, me, "robotics")

    assert [c["community_id"] for c in body["communities"]] == [club]
    assert [e["event_id"] for e in body["events"]] == [visible]


def test_open_events_come_before_closed_ones(data: Data) -> None:
    me = data.student()
    club = data.community(data.student(), name="Sports Club")
    now = datetime.now(UTC)
    closed = data.event(
        club,
        title="Futsal final",
        deadline=now - timedelta(hours=1),
        starts_at=now + timedelta(hours=5),
    )
    later = data.event(club, title="Futsal cup", deadline=now + timedelta(days=3))
    sooner = data.event(club, title="Futsal training", deadline=now + timedelta(days=1))

    assert [e["event_id"] for e in _search(data, me, "futsal")["events"]] == [
        sooner,
        later,
        closed,
    ]


def test_community_whose_name_starts_with_the_word_comes_first(data: Data) -> None:
    me = data.student()
    owner = data.student()
    inside = data.community(owner, name="Art and Chess")
    first = data.community(owner, name="Chess Club")

    ids = [c["community_id"] for c in _search(data, me, "chess")["communities"]]
    assert ids == [first, inside]


def test_caller_state_is_shown(data: Data) -> None:
    me = data.student()
    club = data.community(data.student(), name="Music Club")
    data.subscribe(me, club)
    concert = data.event(club, title="Winter concert")
    data.registration(me, concert)

    body = _search(data, me, "concert")
    assert body["events"][0]["my_status"] == "confirmed"
    assert body["events"][0]["free_places"] == 29
    assert _search(data, me, "music")["communities"][0]["is_subscribed"] is True


def test_at_most_twenty_of_each(data: Data) -> None:
    me = data.student()
    owner = data.student()
    for i in range(25):
        club = data.community(owner, name=f"Quiz team {i:02d}")
        data.event(club, title=f"Quiz {i:02d}")

    body = _search(data, me, "quiz")
    assert len(body["communities"]) == 20
    assert len(body["events"]) == 20


def test_query_length_and_token_are_checked(data: Data) -> None:
    me = data.student()
    headers = data.headers(me)

    assert data.client.get(SEARCH, params={"q": "a"}, headers=headers).status_code == 422
    assert data.client.get(SEARCH, params={"q": "x" * 81}, headers=headers).status_code == 422
    assert data.client.get(SEARCH, headers=headers).status_code == 422
    assert data.client.get(SEARCH, params={"q": "club"}).status_code == 401
    # Only spaces: nothing to look for, an empty answer rather than everything.
    assert _search(data, me, "   ") == {"communities": [], "events": []}
