# Python SDK Examples

This directory contains examples demonstrating how to use the MemMachine Python SDK for direct programmatic access to memory operations.

## Examples

- **[memmachine_client_demo.py](memmachine_client_demo.py)** - Comprehensive demo of the MemMachine Python client
  - Creating and managing sessions
  - Storing episodic and profile memories
  - Querying and retrieving memories
  - Session data management

## Getting Started

### Installation

```bash
pip install memmachine
```

### Basic Usage

```python
from memmachine import MemMachineClient

# Initialize client
client = MemMachineClient(base_url="http://localhost:8080")

# Create a session
session = {
    "group_id": "my-group",
    "agent_id": ["my-agent"],
    "user_id": ["user-123"],
    "session_id": "session-456"
}

# Store a memory
client.add_memory(
    session=session,
    producer="user",
    produced_for="assistant",
    episode_content="Remember this important information",
    episode_type="text"
)

# Query memories
results = client.query_memories(
    session=session,
    query="important information"
)
```

## SDK Features

The MemMachine Python SDK provides:
- Synchronous and asynchronous API clients
- Type-safe interfaces for all endpoints
- Session management utilities
- Memory query builders
- Profile memory operations
- Health checking and monitoring

## Requirements

- Python 3.8+
- MemMachine server running (default: http://localhost:8080)
- Network access to MemMachine API

## Documentation

For full SDK documentation, see the [MemMachine Python SDK docs](https://github.com/MemMachine/MemMachine/tree/main/docs).
