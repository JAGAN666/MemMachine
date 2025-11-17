# MCP Server Examples

This directory contains examples demonstrating how to integrate MemMachine with the Model Context Protocol (MCP) for use with Claude Desktop and other MCP-compatible clients.

## Examples

- **[langgraph/](langgraph/)** - LangGraph integration with MemMachine for stateful agent workflows
  - Graph-based conversation flows
  - Persistent memory across graph nodes
  - Integration with LangChain tools

## What is MCP?

The Model Context Protocol (MCP) is an open protocol that enables AI assistants to securely access external data sources and tools. MemMachine implements MCP to provide memory capabilities to Claude Desktop and other MCP clients.

## Getting Started

### Installation

1. Install MemMachine MCP server:
```bash
pip install memmachine
```

2. Configure Claude Desktop to use MemMachine MCP server by adding to `claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "memmachine": {
      "command": "memmachine-mcp-server",
      "env": {
        "MEMMACHINE_URL": "http://localhost:8080"
      }
    }
  }
}
```

3. Restart Claude Desktop

## MCP Capabilities

The MemMachine MCP server provides:
- **Memory Storage** - Store episodic and profile memories
- **Memory Retrieval** - Query and search across stored memories
- **Session Management** - Maintain conversation context
- **Profile Management** - Persistent user/agent profiles

## LangGraph Integration

The langgraph example demonstrates:
- Building stateful conversation agents with persistent memory
- Integrating MemMachine with LangChain's graph-based workflows
- Managing memory across different nodes in a conversation graph
- Combining retrieval and generation in agent workflows

## Requirements

- Python 3.8+
- MemMachine server running
- For Claude Desktop: Claude Desktop app installed
- For LangGraph: `langgraph` and `langchain` packages

## Configuration

Configure the MCP server via environment variables:
- `MEMMACHINE_URL` - MemMachine API URL (default: http://localhost:8080)
- `MEMMACHINE_API_KEY` - Optional API key for authentication

## Documentation

For more information:
- [MCP Protocol Specification](https://modelcontextprotocol.io/)
- [MemMachine MCP Documentation](https://github.com/MemMachine/MemMachine/tree/main/docs/mcp)
- [Claude Desktop Setup Guide](https://docs.anthropic.com/claude/docs/claude-desktop)
