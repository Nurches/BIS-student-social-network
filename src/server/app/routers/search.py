from fastapi import APIRouter, Depends, Query

from ..db import Pool, get_pool
from ..errors import error_responses
from ..schemas import SearchResponse
from ..security import CurrentStudent, current_student
from ..services import search as search_service

router = APIRouter(tags=["search"])


@router.get(
    "/search",
    response_model=SearchResponse,
    summary="Search communities and events at once",
    responses=error_responses("unauthorized", "validation_failed"),
)
def search(
    q: str = Query(
        min_length=2,
        max_length=80,
        description="Words to find, any letter case; every word must match",
    ),
    me: CurrentStudent = Depends(current_student),
    pool: Pool = Depends(get_pool),
) -> dict:
    """Confirmed communities (name, description) and published events that have
    not ended (title, description, location, community name), at most 20 of
    each. `%` and `_` are searched as plain characters."""
    with pool.connection() as conn:
        return search_service.search(conn, me.student_id, q)
