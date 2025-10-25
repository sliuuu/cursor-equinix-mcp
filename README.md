# Equinix Fabric MCP Client for Cursor

This repository contains the configuration and scripts needed to connect Cursor IDE to the Equinix Fabric MCP server.

## Overview

This setup allows you to query and manage Equinix Fabric infrastructure directly from Cursor using the Model Context Protocol (MCP). It connects to the remote Equinix Fabric MCP server at `https://mcp.equinix.com/fabric` using OAuth2 authentication.

## Quick Start

1. **Clone this repository**:
   ```bash
   git clone <your-repo-url>
   cd cursor-equinix-mcp
   ```

2. **Set up credentials**:
   ```bash
   cp credentials.env.example credentials.env
   # Edit credentials.env with your Equinix API credentials
   ```

3. **Configure Cursor**:
   - Open Cursor Settings (`Cmd+,` on macOS)
   - Navigate to MCP settings
   - Add the server configuration from `cursor-mcp-config.json`

4. **Test the connection**:
   - Restart Cursor
   - Open a new chat
   - Try: "List my Equinix Fabric ports"

## Files

- `cursor-mcp-config.json` - Cursor MCP server configuration
- `scripts/mcp-wrapper.sh` - Script that handles OAuth2 authentication and connects to remote MCP server
- `credentials.env.example` - Template for your Equinix API credentials
- `CURSOR_MCP_SETUP.md` - Detailed setup and troubleshooting guide

## Prerequisites

- Cursor IDE
- Node.js and npm (for `mcp-remote` tool)
- Valid Equinix API credentials
- `jq` for JSON parsing

## Available Tools

Once connected, you'll have access to 20+ Equinix Fabric tools including:

### Read Operations
- List ports, connections, routers, metros
- Get detailed information about specific resources
- Search connections with filters
- View connection statistics

### Write Operations
- Create/update/delete Fabric connections
- Create/update/delete Cloud Routers
- Manage service tokens
- Validate connection configurations

## Security

- Keep your `credentials.env` file secure and never commit it to version control
- OAuth2 tokens are cached locally but expire automatically
- All API calls are made over HTTPS

## Support

For detailed setup instructions and troubleshooting, see `CURSOR_MCP_SETUP.md`.

## License

This project is provided as-is for connecting Cursor to Equinix Fabric MCP services.
