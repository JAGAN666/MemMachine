# REST API Examples

This directory contains examples demonstrating how to interact with MemMachine using the REST API directly via HTTP requests.

## Overview

The MemMachine REST API provides HTTP endpoints for all memory operations. These examples show how to use curl, httpie, or any HTTP client to interact with MemMachine.

## Quick Start

### Store a Memory

```bash
curl -X POST "http://localhost:8080/v1/memories" \
  -H "Content-Type: application/json" \
  -d '{
    "session": {
      "group_id": "test-group",
      "agent_id": ["test-agent"],
      "user_id": ["test-user"],
      "session_id": "test-session-123"
    },
    "producer": "user",
    "produced_for": "assistant",
    "episode_content": "This is a test message",
    "episode_type": "text",
    "metadata": {"category": "test"}
  }'
```

### Query Memories

```bash
curl -X POST "http://localhost:8080/v1/memories/search" \
  -H "Content-Type: application/json" \
  -H "x-memmachine-group-id: test-group" \
  -H "x-memmachine-agent-id: test-agent" \
  -H "x-memmachine-user-id: test-user" \
  -H "x-memmachine-session-id: test-session-123" \
  -d '{
    "query": "test message",
    "top_k": 5
  }'
```

### Get Session Messages

```bash
curl -X GET "http://localhost:8080/v1/sessions/messages" \
  -H "x-memmachine-group-id: test-group" \
  -H "x-memmachine-agent-id: test-agent" \
  -H "x-memmachine-user-id: test-user" \
  -H "x-memmachine-session-id: test-session-123"
```

### Delete Session Data

```bash
curl -X DELETE "http://localhost:8080/v1/sessions" \
  -H "Content-Type: application/json" \
  -d '{
    "session": {
      "group_id": "test-group",
      "agent_id": ["test-agent"],
      "user_id": ["test-user"],
      "session_id": "test-session-123"
    }
  }'
```

## Available Endpoints

### Memory Operations
- `POST /v1/memories` - Add a new memory
- `POST /v1/memories/episodic` - Add episodic memory
- `POST /v1/memories/profile` - Add profile memory
- `POST /v1/memories/search` - Search memories

### Session Management
- `GET /v1/sessions/messages` - Get session messages
- `DELETE /v1/sessions` - Delete session data

### Health & Monitoring
- `GET /health` - Health check
- `GET /metrics` - Prometheus metrics

## Session Headers

MemMachine uses custom headers for session identification:
- `x-memmachine-group-id` - Group identifier
- `x-memmachine-agent-id` - Agent identifier (comma-separated for multiple)
- `x-memmachine-user-id` - User identifier (comma-separated for multiple)
- `x-memmachine-session-id` - Session identifier

## Requirements

- MemMachine server running (default: http://localhost:8080)
- HTTP client (curl, httpie, Postman, etc.)

## API Documentation

For full API documentation, visit:
- Interactive docs: http://localhost:8080/docs
- OpenAPI spec: http://localhost:8080/openapi.json
