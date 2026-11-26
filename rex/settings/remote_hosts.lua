-- rex/settings/remote_hosts.lua -- Remote Hosts settings groups.
-- Each entry is { name, title, settings }. Wired up by settings/init.lua.

return {
    {
        name = "remote_hosts",
        title = "Remote Hosts > SSH (agent: system|secretive|1password|bitwarden|yubikey_agent|gpg_agent|custom)",
        settings = {
            { action = "client.setting.remote_hosts.ssh.agent", args = { value = "secretive" } }, -- Workspace.sshAgentChoice = secretive
            { action = "client.setting.remote_hosts.ssh.custom_path", args = { value = "" } }, -- default (only used when agent = custom), verify
        },
    },
}
