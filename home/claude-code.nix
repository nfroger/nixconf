{
  # Only the package and MCP servers are managed here. ~/.claude.json and
  # ~/.claude/settings.json stay owned by Claude Code (programs.claude-code.settings
  # is intentionally left unset).
  programs.claude-code = {
    enable = true;
    mcpServers = {
      "gitlab-epita-forge" = {
        type = "http";
        url = "https://gitlab.cri.epita.fr/api/v4/mcp";
      };
      "gitlab-kektus" = {
        type = "http";
        url = "https://gitlab.kektus.xyz/api/v4/mcp";
      };
    };
  };
}
