# Cursor MCP Client Setup for Equinix Fabric

This guide explains how to set up Cursor as an MCP client to access the remote Equinix Fabric MCP server.

## Overview

The setup connects Cursor to the remote Equinix Fabric MCP server at `https://mcp.equinix.com/fabric` using OAuth2 authentication. This allows you to query and manage Equinix Fabric infrastructure directly from Cursor.

## Prerequisites

- Cursor IDE installed
- Node.js and npm installed (for `mcp-remote` tool)
- Valid Equinix API credentials (`EQUINIX_CLIENT_ID` and `EQUINIX_CLIENT_SECRET`)
- `jq` installed for JSON parsing

## Files Required

1. **MCP Wrapper Script**: `/Users/samuelliu/Development/Equinix/scripts/mcp-wrapper.sh`
2. **Credentials File**: `/Users/samuelliu/Development/Equinix/scripts/credentials.env`
3. **Cursor Configuration**: `/Users/samuelliu/Development/Equinix/cursor-mcp-config.json`

## Setup Steps

### 1. Verify Prerequisites

```bash
# Check if Node.js and npm are installed
node --version
npm --version

# Check if jq is installed
jq --version

# Check if mcp-remote is available
npx mcp-remote
```

### 2. Configure Credentials

Ensure your credentials file exists at `/Users/samuelliu/Development/Equinix/scripts/credentials.env`:

```bash
EQUINIX_CLIENT_ID="your_client_id_here"
EQUINIX_CLIENT_SECRET="your_client_secret_here"
```

### 3. Test the MCP Wrapper

```bash
cd /Users/samuelliu/Development/Equinix/scripts
chmod +x mcp-wrapper.sh
./mcp-wrapper.sh
```

The script should:
- Load credentials from `credentials.env`
- Fetch an OAuth2 token from Equinix API
- Connect to the remote MCP server using `mcp-remote`

### 4. Configure Cursor

#### Option A: Using Cursor Settings UI

1. Open Cursor Settings (`Cmd+,` on macOS)
2. Navigate to MCP settings
3. Add a new MCP server with these settings:
   - **Name**: `equinix-fabric`
   - **Command**: `/Users/samuelliu/Development/Equinix/scripts/mcp-wrapper.sh`
   - **Args**: (leave empty)
   - **Environment Variables**: 
     - `PATH`: `/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin`

#### Option B: Using Configuration File

Copy the configuration file to Cursor's MCP directory:

```bash
cp /Users/samuelliu/Development/Equinix/cursor-mcp-config.json ~/.cursor/mcp-servers.json
```

### 5. Restart Cursor

After configuring the MCP server, restart Cursor to load the new configuration.

## Available Tools

Once connected, you'll have access to these Equinix Fabric tools:

### Read Operations
- `list_fabric_ports` - List all Fabric ports
- `get_fabric_port` - Get port details
- `list_fabric_connections` - List all connections
- `get_fabric_connection` - Get connection details
- `get_connection_stats` - Get connection statistics
- `list_fabric_routers` - List Cloud Routers
- `get_fabric_router` - Get router details
- `search_connections` - Search connections with filters
- `list_metros` - List available metros
- `list_service_profiles` - List service profiles
- `get_service_profile` - Get service profile details
- `list_service_tokens` - List service tokens
- `get_service_token` - Get service token details

### Write Operations
- `create_fabric_connection` - Create new connections
- `update_connection` - Update existing connections
- `delete_connection` - Delete connections
- `validate_connection_config` - Validate connection config
- `create_fabric_router` - Create Cloud Routers
- `update_fabric_router` - Update Cloud Routers
- `delete_fabric_router` - Delete Cloud Routers
- `create_service_token` - Create service tokens
- `delete_service_token` - Delete service tokens

## Testing the Connection

1. Open a new chat in Cursor
2. Try asking: "List my Equinix Fabric ports"
3. The AI should use the `list_fabric_ports` tool to fetch data from the remote server

## Troubleshooting

### Common Issues

1. **"Command not found: npx"**
   - Install Node.js: `brew install node` (on macOS)
   - Verify PATH includes Node.js binaries

2. **"jq: command not found"**
   - Install jq: `brew install jq` (on macOS)

3. **"Failed to fetch token"**
   - Check credentials in `credentials.env`
   - Verify Equinix API credentials are valid
   - Check internet connectivity

4. **"Invalid URL" error from mcp-remote**
   - Ensure the MCP server URL is correct: `https://mcp.equinix.com/fabric`

5. **Cursor doesn't recognize MCP server**
   - Restart Cursor after configuration
   - Check Cursor's MCP settings
   - Verify the wrapper script is executable

### Debug Mode

To run the wrapper script in debug mode:

```bash
cd /Users/samuelliu/Development/Equinix/scripts
bash -x ./mcp-wrapper.sh
```

### Logs

The wrapper script outputs logs to stderr. Check the terminal output for debugging information.

## Security Notes

- Keep your `credentials.env` file secure and never commit it to version control
- The OAuth2 tokens are cached locally but expire automatically
- All API calls are made over HTTPS

## Support

For issues with:
- **Equinix API**: Contact Equinix support
- **MCP Protocol**: Check MCP documentation
- **Cursor Integration**: Check Cursor's MCP documentation
