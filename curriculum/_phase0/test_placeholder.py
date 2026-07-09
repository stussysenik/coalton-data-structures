"""Phase 0 toolchain smoke test — proves pytest is wired up.

Delete this once U01 has real tests; it exists only to make task 0.1's
`uv run pytest` gate green on an empty curriculum.
"""


def test_toolchain_is_alive() -> None:
    assert 2 + 2 == 4
