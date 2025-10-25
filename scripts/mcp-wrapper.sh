#!/bin/bash

# Script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
TOKEN_FILE="$SCRIPT_DIR/.token"
TOKEN_EXPIRY_FILE="$SCRIPT_DIR/.token_expiry"
MCP_SERVER="https://mcp.equinix.com/fabric"

# Load credentials
if [ -f "$SCRIPT_DIR/credentials.env" ]; then
    source "$SCRIPT_DIR/credentials.env"
else
    echo "Error: credentials.env not found" >&2
    exit 1
fi

# Validate credentials are set
if [ -z "$EQUINIX_CLIENT_ID" ] || [ -z "$EQUINIX_CLIENT_SECRET" ]; then
    echo "Error: EQUINIX_CLIENT_ID and EQUINIX_CLIENT_SECRET must be set in credentials.env" >&2
    exit 1
fi

# Function to get or refresh token
get_token() {
    # Check if token is still valid (within 5 minutes of expiry)
    if [ -f "$TOKEN_FILE" ] && [ -f "$TOKEN_EXPIRY_FILE" ]; then
        expiry_time=$(cat "$TOKEN_EXPIRY_FILE")
        current_time=$(date +%s)
        
        # Add 300 second buffer (5 minutes)
        if [ "$current_time" -lt "$((expiry_time - 300))" ]; then
            cat "$TOKEN_FILE"
            return 0
        fi
    fi
    
    # Fetch new token
    echo "Fetching new token..." >&2
    response=$(curl -s -X POST https://api.equinix.com/oauth2/v1/token \
        -H "Content-Type: application/x-www-form-urlencoded" \
        -d "grant_type=client_credentials" \
        -d "client_id=$EQUINIX_CLIENT_ID" \
        -d "client_secret=$EQUINIX_CLIENT_SECRET")
    
    # Check if curl succeeded
    if [ $? -ne 0 ]; then
        echo "Error: Failed to connect to Equinix OAuth endpoint" >&2
        exit 1
    fi
    
    # Parse response
    token=$(echo "$response" | jq -r '.access_token // empty')
    expires_in=$(echo "$response" | jq -r '.expires_in // empty')
    
    # Validate token
    if [ -z "$token" ] || [ "$token" = "null" ]; then
        echo "Error: Failed to fetch token" >&2
        echo "Response: $response" >&2
        exit 1
    fi
    
    # Save token
    echo "$token" > "$TOKEN_FILE"
    
    # Handle expires_in
    if [ -n "$expires_in" ] && [ "$expires_in" != "null" ]; then
        # Token has expiry - set it to current time + expires_in
        expiry_time=$(($(date +%s) + expires_in))
        echo "$expiry_time" > "$TOKEN_EXPIRY_FILE"
        echo "Token fetched successfully (expires in ${expires_in}s)" >&2
    else
        # No expiry provided - assume 1 hour (3600 seconds) as default
        expiry_time=$(($(date +%s) + 3600))
        echo "$expiry_time" > "$TOKEN_EXPIRY_FILE"
        echo "Token fetched successfully (no expiry provided, assuming 1 hour)" >&2
    fi
    
    echo "$token"
}

# Get token
TOKEN=$(get_token)
if [ $? -ne 0 ]; then
    echo "Error: Failed to get token" >&2
    exit 1
fi

# Run mcp-remote with the token
echo "Starting mcp-remote connection..." >&2
exec npx mcp-remote "$MCP_SERVER" --header "Authorization: Bearer $TOKEN"
