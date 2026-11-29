"""Pipeline entry point: `make run` calls this module."""

import logging

logger = logging.getLogger(__name__)


def run() -> str:
    """Run the pipeline end to end. Replace with ingest -> transform -> load steps."""
    logger.info("Pipeline started")
    return "ok"


if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(name)s %(message)s")
    run()
