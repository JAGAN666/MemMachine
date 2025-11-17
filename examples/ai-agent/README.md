# AI Agent Examples

This directory contains examples demonstrating how to integrate MemMachine with various AI agent frameworks and domain-specific applications.

## Examples

### Domain-Specific Agents

- **[crm/](crm/)** - Customer Relationship Management agent with memory-enabled customer interactions
- **[financial_analyst/](financial_analyst/)** - Financial analysis agent with persistent context and data analysis
- **[health_assistant/](health_assistant/)** - Healthcare assistant with patient history and medical context
- **[writing_assistant/](writing_assistant/)** - Writing assistant with style preferences and document history
- **[frontend/](frontend/)** - Frontend integration examples with React and other UI frameworks

### Core Components

- **[base_query_constructor.py](base_query_constructor.py)** - Base class for constructing memory queries
- **[default_query_constructor.py](default_query_constructor.py)** - Default implementation of query construction
- **[example_server.py](example_server.py)** - Example FastAPI server with MemMachine integration

## Getting Started

Each domain-specific directory contains its own README with detailed setup instructions and usage examples.

## Common Patterns

All AI agent examples demonstrate:
- Session management and context retention
- Memory storage and retrieval
- Integration with LLM frameworks
- Domain-specific knowledge persistence

## Requirements

See each example's directory for specific requirements. Most examples require:
- Python 3.8+
- MemMachine server running
- Configured API keys (OpenAI, etc.)
