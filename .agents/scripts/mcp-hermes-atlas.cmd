@echo off
rem MCP wrapper: clear proxy env so Node/undici does not route through cntlm
rem (global NODE_USE_ENV_PROXY=1 + HTTP_PROXY breaks undici -> "fetch failed").
set HTTP_PROXY=
set HTTPS_PROXY=
set http_proxy=
set https_proxy=
set ALL_PROXY=
set all_proxy=
set NODE_USE_ENV_PROXY=
set GLOBAL_AGENT_HTTP_PROXY=
set GLOBAL_AGENT_HTTPS_PROXY=
set GLOBAL_AGENT_NO_PROXY=
set NO_PROXY=*
set no_proxy=*
rem Corporate TLS inspection (Minskenergo root) is absent from Node's bundled CA store.
rem Trust the exported root so Node fetch does not fail with UNABLE_TO_VERIFY_LEAF_SIGNATURE.
set NODE_EXTRA_CA_CERTS=%~dp0..\config\certs\minsk-energo-root.pem
call "%APPDATA%\npm\hermes-atlas-mcp.cmd" %*
