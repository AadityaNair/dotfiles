-- Settings > Remote Hosts.

return {
    -- SSH (agent: system|secretive|1password|bitwarden|yubikey_agent|gpg_agent|custom).
    { action = "client.setting.remote_hosts.ssh.agent", args = { value = "secretive" } }, -- Workspace.sshAgentChoice = secretive
    { action = "client.setting.remote_hosts.ssh.custom_path", args = { value = "" } }, -- default (only used when agent = custom), verify
}
