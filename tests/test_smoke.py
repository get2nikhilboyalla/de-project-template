from de_project.main import run


def test_pipeline_runs() -> None:
    assert run() == "ok"
