<#
.SYNOPSIS
  Apply the Elixir winget DSC configuration on Windows.

.DESCRIPTION
  This script is a thin CI/dev shim. The core artifact for the Elixir flow is
  `configuration.winget` in this directory — a winget DSC configuration that
  declaratively installs Erlang/OTP and Elixir via winget.

  The shim exists only to:
    * apply the DSC config with retry (hosted-runner networks are flaky),
    * rehydrate PATH in the current session so later CI steps see `elixir`,
      `iex`, and `mix`,
    * verify those commands resolve, and
    * emit `INSTALL_OK: elixir` for the test harness.
#>

[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

& (Join-Path $PSScriptRoot '..\_common\apply-configuration.ps1') `
    -Id              'elixir' `
    -ConfigFile      (Join-Path $PSScriptRoot 'configuration.winget') `
    -RequireCommands @('elixir', 'iex', 'mix')
