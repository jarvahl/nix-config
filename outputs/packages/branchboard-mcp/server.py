import json
import os
from pathlib import Path
from typing import Any
from urllib.request import Request, urlopen

from fastmcp import FastMCP


mcp = FastMCP("branchboard")


def _base_url() -> str:
    return os.environ.get("BRANCHBOARD_URL", "http://127.0.0.1:8123").rstrip("/")


def _token() -> str:
    raw_path = os.environ.get("BRANCHBOARD_ACCESS_TOKEN_FILE")
    if not raw_path:
        return ""
    return Path(raw_path).read_text().strip()


def _request(method: str, path: str, body: Any = None) -> Any:
    url = f"{_base_url()}/{path.lstrip('/')}"
    headers = {
        "Accept": "application/json",
        "Cookie": f"branchboard_access_{os.environ.get('BRANCHBOARD_PORT', '8123')}={_token()}",
        "Origin": _base_url(),
    }
    data = None
    if body is not None:
        headers["Content-Type"] = "application/json"
        data = json.dumps(body).encode()
    request = Request(url, data=data, headers=headers, method=method)
    with urlopen(request) as response:
        payload = response.read()
    if not payload:
        return None
    return json.loads(payload)


@mcp.tool()
def branchboard_request(method: str, path: str, body: Any = None) -> Any:
    """Call any BranchBoard HTTP API endpoint."""
    return _request(method.upper(), path, body)


@mcp.tool()
def branchboard_command(command: dict[str, Any]) -> Any:
    """Execute any BranchBoard command, including all canvas operations."""
    return _request("POST", "/api/commands", command)


@mcp.tool()
def branchboard_list_boards() -> Any:
    """List all active BranchBoard boards."""
    return _request("GET", "/api/boards")


@mcp.tool()
def branchboard_read_board(board_id: str) -> Any:
    """Read the complete graph and current board state."""
    return _request("GET", f"/api/boards/{board_id}/graph")


if __name__ == "__main__":
    mcp.run()
