# MemMachine Examples

This directory contains examples demonstrating different ways to integrate with the MemMachine system. Examples are organized by integration type to help you quickly find the approach that best fits your use case.

## Directory Structure

```
examples/
├── ai-agent/              # AI agent framework integrations
│   ├── crm/              # Customer Relationship Management agent
│   ├── financial_analyst/ # Financial analysis agent
│   ├── health_assistant/ # Healthcare assistant agent
│   ├── writing_assistant/ # Writing assistant agent
│   ├── frontend/         # Streamlit web interface
│   ├── base_query_constructor.py
│   ├── default_query_constructor.py
│   └── example_server.py
├── python-sdk/           # Python SDK examples
│   └── memmachine_client_demo.py
├── rest-api/             # Direct REST API usage examples
│   └── (curl examples and HTTP client usage)
└── mcp-server/           # Model Context Protocol integrations
    └── langgraph/        # LangGraph integration
```

## Integration Methods

### 1. AI Agent Frameworks ([ai-agent/](ai-agent/))
Build domain-specific AI agents with persistent memory capabilities:
- **Domain-specific agents**: CRM, Financial Analysis, Health, Writing
- **Query constructors**: Customize memory retrieval for your domain
- **FastAPI servers**: Production-ready API endpoints
- **Frontend demos**: Interactive testing interfaces

**Best for**: Building production AI assistants with specialized knowledge domains

### 2. Python SDK ([python-sdk/](python-sdk/))
Direct programmatic access to MemMachine:
- **Type-safe client**: Full Python SDK for all endpoints
- **Session management**: Easy session and context handling
- **Async support**: Both sync and async clients available

**Best for**: Python applications needing memory operations, backend services, data pipelines

### 3. REST API ([rest-api/](rest-api/))
HTTP-based integration for any language or platform:
- **Language agnostic**: Use curl, httpie, or any HTTP client
- **OpenAPI docs**: Interactive documentation at `/docs`
- **Standard HTTP**: Simple POST/GET/DELETE operations

**Best for**: Non-Python applications, microservices, webhook integrations

### 4. MCP Server ([mcp-server/](mcp-server/))
Model Context Protocol for Claude Desktop and LangGraph:
- **Claude Desktop**: Memory capabilities for Claude app
- **LangGraph**: Stateful agent workflows with persistent memory
- **MCP compatible**: Works with any MCP client

**Best for**: Claude Desktop extensions, LangGraph agents, MCP-compatible applications

## Quick Start

Choose your integration method and see the corresponding directory README:

- **[ai-agent/README.md](ai-agent/README.md)** - Build specialized AI agents
- **[python-sdk/README.md](python-sdk/README.md)** - Use the Python SDK
- **[rest-api/README.md](rest-api/README.md)** - Direct HTTP API calls
- **[mcp-server/README.md](mcp-server/README.md)** - MCP integrations

## Connecting to MemMachine

All examples require a running MemMachine instance. Start MemMachine using either:

**Docker Compose** (recommended):
```bash
./memmachine-compose.sh
```

**Python directly**:
```bash
memmachine-server
```

The default MemMachine URL is `http://localhost:8080`.

## Available AI Agents

For detailed information about each agent, see **[ai-agent/README.md](ai-agent/README.md)**

### Domain-Specific Agents (in [ai-agent/](ai-agent/))

1. **Default Agent** (`ai-agent/example_server.py`) - General-purpose AI assistant
2. **CRM Agent** (`ai-agent/crm/`) - Customer relationship management with Slack integration
3. **Financial Analyst** (`ai-agent/financial_analyst/`) - Financial analysis and reporting
4. **Health Assistant** (`ai-agent/health_assistant/`) - Health tracking and wellness guidance
5. **Writing Assistant** (`ai-agent/writing_assistant/`) - AI-powered writing with style matching
6. **Streamlit Frontend** (`ai-agent/frontend/`) - Interactive web interface for testing

### Configuration Note

When running MemMachine via Docker or Python, it defaults to using `profile_prompt.py`. To use specialized agents:
- Update the prompt in `configuration.yml` under the `prompt/profile` section
- For Docker: Use a local build image rather than the DockerHub image (which uses the default prompt)

## Quick Start

### Prerequisites
- Python 3.12+
- FastAPI and Uvicorn
- Requests library
- Streamlit (for frontend)
- MemMachine backend running
- Environment variables configured
- OpenAI API key (or other LLM provider API key)

### Running an AI Agent

1. **Set up environment variables**:
   ```bash
   export MEMORY_BACKEND_URL="http://localhost:8080"
   export OPENAI_API_KEY="your-openai-api-key"
   export LOG_LEVEL="INFO"
   ```

2. **Run a specific agent**:
   ```bash
   # Default agent
   cd examples/ai-agent
   python example_server.py

   # CRM agent
   cd examples/ai-agent/crm
   python crm_server.py

   # Financial analyst agent
   cd examples/ai-agent/financial_analyst
   python financial_server.py

   # Health assistant agent
   cd examples/ai-agent/health_assistant
   python health_server.py

   # Writing assistant agent
   cd examples/ai-agent/writing_assistant
   python writing_assistant_server.py

   # Streamlit frontend (in separate terminal)
   cd examples/ai-agent/frontend
   streamlit run app.py
   ```

3. **Access the services**:
   - Agent APIs: `http://localhost:8000`
   - Streamlit Frontend: `http://localhost:8502`
   - API Documentation: `http://localhost:8000/docs`

## Using the Streamlit Frontend for Testing

The Streamlit frontend provides an interactive web interface for testing all agents and their memory capabilities.

### Starting the Frontend

1. **Prerequisites**:
   - MemMachine backend running (see main README)
   - At least one agent server running (CRM, Financial, or Default)
   - Required environment variables set

2. **Run the frontend**:
   ```bash
   cd examples/ai-agent/frontend
   streamlit run app.py
   ```

3. **Access the interface**:
   - Open your browser to `http://localhost:8502`

### Frontend Features

#### Model Configuration
- **Model Selection**: Choose from various LLM providers (OpenAI, Anthropic, DeepSeek, Meta, Mistral)
- **API Key Management**: Configure API keys for different providers
- **Model Parameters**: Adjust temperature, max tokens, and other settings

#### Memory Testing
- **Persona Management**: Create and manage different user personas
- **Memory Storage**: Test memory storage and retrieval
- **Context Search**: Search through stored memories
- **Profile Management**: View and manage user profiles

#### Agent Testing
- **Real-time Chat**: Test conversations with different agents
- **Memory Integration**: See how agents use stored memories
- **Response Analysis**: Compare responses with and without memory context
- **Rationale Display**: View how personas influence responses

### Testing Workflow

1. **Start Services**:
   ```bash
   # Terminal 1: Start MemMachine backend
   memmachine-server
   # Or via Docker: ./memmachine-compose.sh

   # Terminal 2: Start an agent (e.g., CRM)
   cd examples/ai-agent/crm
   python crm_server.py

   # Terminal 3: Start the frontend
   cd examples/ai-agent/frontend
   streamlit run app.py
   ```

2. **Configure the Frontend**:
   - Set the CRM Server URL (default: `http://localhost:8000`)
   - Select your preferred model and provider
   - Enter your API key

3. **Test Memory Operations**:
   - Create a new persona or use existing ones
   - Send messages to test memory storage
   - Use search functionality to retrieve memories
   - Test different conversation patterns

4. **Analyze Results**:
   - View memory storage logs
   - Compare responses with/without memory context
   - Check persona influence on responses

### Environment Variables for Frontend

```bash
# Required for frontend functionality
CRM_SERVER_URL=http://localhost:8000
MODEL_API_KEY=your-openai-api-key
OPENAI_API_KEY=your-openai-api-key

# Optional: For other LLM providers on AWS Bedrock
ANTHROPIC_API_KEY=your-anthropic-key
AWS_ACCESS_KEY_ID=your-aws-key
AWS_SECRET_ACCESS_KEY=your-aws-secret
```

### Troubleshooting Frontend Issues

#### Common Issues:
1. **Connection Refused**: Ensure the agent server is running
2. **API Key Errors**: Verify your API keys are correct
3. **Memory Not Storing**: Check MemMachine backend is running
4. **Model Not Responding**: Verify model selection and API key

#### Debug Mode:
```bash
# Run with debug logging
LOG_LEVEL=DEBUG streamlit run app.py
```

### Frontend Architecture

The frontend consists of:
- **app.py**: Main Streamlit application
- **llm.py**: LLM integration and chat functionality
- **gateway_client.py**: API client for agent communication
- **model_config.py**: Model configuration and provider mapping
- **styles.css**: Custom styling for the interface

## Configuration

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `MEMORY_BACKEND_URL` | URL of the MemMachine backend service | `http://localhost:8080` |
| `OPENAI_API_KEY` | OpenAI API key for LLM access | Required |
| `EXAMPLE_SERVER_PORT` | Port for example server | `8000` |
| `CRM_PORT` | Port for CRM server | `8000` |
| `FINANCIAL_PORT` | Port for financial analyst server | `8000` |
| `HEALTH_PORT` | Port for health assistant server | `8000` |
| `WRITING_ASSISTANT_PORT` | Port for writing assistant server | `8000` |
| `LOG_LEVEL` | Logging level (DEBUG, INFO, WARNING, ERROR) | `INFO` |

### MemMachine Integration

All agents integrate with the MemMachine backend by:
1. Storing conversation episodes as memories
2. Retrieving relevant context for queries
3. Using profile information for personalized responses
4. Maintaining conversation history and context

## Query Constructor System

### Base Query Constructor
The `BaseQueryConstructor` class provides the foundation for all query constructors:

```python
class BaseQueryConstructor:
    def create_query(self, **kwargs) -> str:
        # Must be implemented by subclasses
        raise NotImplementedError
```

### Specialized Constructors

Each agent implements its own query constructor with domain-specific logic:

- **CRMQueryConstructor**: Optimized for customer relationship management
- **FinancialAnalystQueryConstructor**: Specialized for financial analysis
- **HealthAssistantQueryConstructor**: Specialized for health tracking and wellness guidance
- **DefaultQueryConstructor**: General-purpose query handling for any domain

## Slack Integration

The CRM agent includes Slack integration for real-time communication:

### Features
- Real-time message processing
- Webhook handling
- Interactive responses
- Thread management

### Setup
1. Configure Slack app with webhook URL
2. Set up environment variables for Slack
3. Deploy the slack_server.py endpoint

## Development

### Adding a New Agent

1. **Create agent directory**:
   ```bash
   mkdir examples/ai-agent/new_agent
   cd examples/ai-agent/new_agent
   ```

2. **Implement query constructor**:
   ```python
   from base_query_constructor import BaseQueryConstructor

   class NewAgentQueryConstructor(BaseQueryConstructor):
       def create_query(self, **kwargs) -> str:
           # Implement domain-specific logic
           pass
   ```

3. **Create FastAPI server**:
   ```python
   from fastapi import FastAPI
   from query_constructor import NewAgentQueryConstructor

   app = FastAPI(title="New Agent Server")
   constructor = NewAgentQueryConstructor()

   # Implement endpoints
   ```

4. **Add configuration**:
   - Environment variables
   - Port configuration
   - MemMachine backend integration

## Troubleshooting

### Common Issues

1. **MemMachine Backend Connection Error**:
   - Ensure the MemMachine backend is running on the correct port (default: 8080)
   - Check `MEMORY_BACKEND_URL` environment variable is set correctly
   - Verify network connectivity between agent and backend

2. **OpenAI API Errors**:
   - Verify `OPENAI_API_KEY` is set correctly and has sufficient credits
   - Check API key permissions and quotas

3. **Port Conflicts**:
   - Ensure only one agent runs on each port
   - Use different ports for multiple agents

4. **Import Errors**:
   - Check Python path configuration
   - Ensure all dependencies are installed

### Logging

All agents support configurable logging:

```bash
LOG_LEVEL=DEBUG  # For detailed debugging
LOG_LEVEL=INFO   # For normal operation
LOG_LEVEL=ERROR  # For error-only logging
```

## Contributing

When adding new agents or features:

1. **Follow existing architecture patterns**: Use the base query constructor and FastAPI server structure
2. **Implement proper error handling**: Include try-catch blocks and meaningful error messages
3. **Add comprehensive logging**: Use structured logging with appropriate log levels
4. **Include API documentation**: Document endpoints, request/response schemas, and examples
5. **Test with MemMachine backend integration**: Ensure memory storage and retrieval work correctly
6. **Add unit tests**: Create tests for your query constructor and API endpoints
7. **Update documentation**: Keep this README and any agent-specific documentation current

