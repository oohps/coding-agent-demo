from __future__ import annotations

"""
MEMORY.md 记忆系统。

加载 workspace/.xingclaw/MEMORY.md 作为全局长期记忆，
拼入 system prompt，让编程 Agent 具备长期记忆。
"""

import logging
from pathlib import Path

logger = logging.getLogger("xingclaw.coding_agent.memory")


def load_global_memory(workspace_dir: str | Path) -> str:
    """加载全局 MEMORY.md。"""
    path = Path(workspace_dir) / ".xingclaw" / "MEMORY.md"
    return _read_memory_file(path)


def save_global_memory(workspace_dir: str | Path, content: str) -> None:
    """保存全局 MEMORY.md。"""
    path = Path(workspace_dir) / ".xingclaw" / "MEMORY.md"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8")
    logger.info("global memory saved chars=%d", len(content))


def _read_memory_file(path: Path) -> str:
    if not path.exists():
        return ""
    try:
        text = path.read_text(encoding="utf-8").strip()
        if text:
            logger.debug("loaded memory file=%s chars=%d", path, len(text))
        return text
    except Exception as exc:
        logger.warning("failed to read memory file=%s: %s", path, exc)
        return ""
