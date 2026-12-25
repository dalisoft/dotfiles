###################################
######### fish-user Paths #########
###################################

## Variables
set -gx fish_greeting ""
set -gx EDITOR nvim
set -gx VISUAL nvim

# Fish paths
set -gx FISH_PATH "$HOME/.config/fish"
set -gx FISH_FUNCTIONS_PATH "$FISH_PATH/functions"

set -gx BAT_THEME ansi # bat/batcat theme
set -gx BAT_PAGER "less -R --mouse --quit-if-one-screen"
set -gx DELTA_PAGER "less -R --mouse --quit-if-one-screen"
if test (uname) = Linux
    set -gx MOZ_USE_OMTC 1 # Firefox for Linux patch
    set -gx NFANCURVE_PATH "$HOME/nfancurve" # nFanCurve Linux patch
end

# Privacy settings
set -gx HOMEBREW_NO_ANALYTICS 1 # Homebrew disable telemetry
set -gx HOMEBREW_NO_ENV_HINTS 1 # Hide hints for cleaner logs
set -gx DO_NOT_TRACK 1 # Disable Bun.js tracking
set -gx NEXT_TELEMETRY_DISABLED 1 # Disable Next.js global tracking
set -gx HOMEBREW_NO_ASK 1 # Allow upgrades without ask

# Performance
set -gx MAS_NO_AUTO_INDEX 1 # Disable Mac App Store Index

# Ollama
set -gx OLLAMA_FLASH_ATTENTION 1
set -gx OLLAMA_KV_CACHE_TYPE q8_0
set -gx OLLAMA_KEEP_ALIVE 5m
set -gx OLLAMA_MAX_LOADED_MODELS 1
set -gx OLLAMA_NUM_PARALLEL 1
set -gx OLLAMA_MAX_QUEUE 512
set -gx OLLAMA_HOST "127.0.0.1"
set -gx OLLAMA_NOHISTORY 1

# Mosh / OS SSH fix
set -gx LANG "en_US.UTF-8"
set -gx LANGUAGE "en_US.UTF-8"
set -gx LC_ALL "en_GB.UTF-8"

# Rust / Cargo
set -gx CARGO_INSTALL_ROOT "$HOME/.cargo"
set -gx CARGO_HOME "$HOME/.cargo"

# npm
set -gx NPM_CONFIG_PREFIX "$HOME/.npm-global"
set -gx NODE_PATH "$NPM_CONFIG_PREFIX/lib/node_modules"
set -gx NPM_CHECK_INSTALLER bun

set -gx NPM_CONFIG_AUDIT false
set -gx NPM_CONFIG_FUND false

# bun
set -gx BUN_INSTALL "$HOME/.bun"
set -gx BUM_INSTALL "$HOME/.bum"

# Python
set -gx PIPX_HOME "$HOME/.local/pipx"

# Go
set -gx GOPATH "$HOME/go"

# Ruby
set -gx GEM_HOME "$HOME/.gem"

# Android SDK
set -gx ANDROID_HOME "$HOME/Library/Android/sdk"
set -gx ANDROID_SDK_ROOT "$HOME/Library/Android/sdk"
set -gx ANDROID_AVD_HOME "$HOME/.android/avd"

# ********************************
# ********* Claude Code **********
# ********************************
# Structure:
# Auth / Account, Bash, Model API / connections, Updater settings
# Privacy, Security, IDE, Memory, Skills, Tricks / Optimizations
# Disk performance, TUI performance, TUI behavior
# Model behavior, Tool calling improvements
# Subscriptions / Accounts, Subagents

# Auth / Account
set -e DISABLE_LOGIN_COMMAND
set -e DISABLE_LOGOUT_COMMAND

# Bash commands
set -gx BASH_DEFAULT_BACKGROUND_TIMEOUT_MS 0
set -gx BASH_DEFAULT_TIMEOUT_MS 86400000
set -gx BASH_MAX_TIMEOUT_MS 86400000

# Model API connections
set -e CLAUDE_CODE_DISABLE_RESPONSE_COMPRESSION
set -gx API_TIMEOUT_MS 3000000
set -gx CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY 0
set -gx CLAUDE_CODE_GATEWAY_HINT_HEADERS 0
set -gx CLAUDE_CODE_GATEWAY_MODEL_DISCOVERY_TIMEOUT_MS 3000
set -gx CLAUDE_CODE_PROXY_RESOLVES_HOSTS 1

# Reliability / stability
set -gx CLAUDE_ENABLE_STREAM_WATCHDOG 1
set -gx CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS 600000
set -gx CLAUDE_CODE_RETRY_WATCHDOG 1
set -gx CLAUDE_CODE_RETRY_WATCHDOG_MAX_WAIT_MS 600000
set -e CLAUDE_CODE_RETRY_WATCHDOG_MAX_SUBAGENT_MODEL_LIMIT_WAIT_MS
set -gx CLAUDE_CODE_RETRY_WATCHDOG_MAX_USAGE_LIMIT_WAIT_MS 600000
set -gx CLAUDE_CODE_RETRY_WATCHDOG_USAGE_LIMIT_RECHECK_MS 60000
set -gx CLAUDE_CODE_RESUME_INTERRUPTED_TURN 1
set -gx CLAUDE_CODE_RESUME_INTERRUPTED_TURN_MAX_AGE_MS 21600000
set -e CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT
set -e CLAUDE_CODE_DISABLE_NONSTREAMING_FALLBACK
set -gx CLAUDE_CODE_DISABLE_UNCHECKED_ACTIONS_ERROR 0

# Updater settings
set -e DISABLE_INSTALLATION_CHECKS
set -gx CLAUDE_CODE_DISABLE_OFFICIAL_MARKETPLACE_AUTOINSTALL 1
set -gx ENABLE_CLAUDEAI_MCP_SERVERS false
set -gx DISABLE_AUTOUPDATER 1
set -gx DISABLE_UPDATES 1
set -gx DISABLE_UPGRADE_COMMAND 1
set -gx FORCE_AUTOUPDATE_PLUGINS 0

# Privacy
set -gx CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY 1
set -gx CLAUDE_CODE_ENABLE_FEEDBACK_SURVEY_FOR_OTEL 0
set -gx DISABLE_FEEDBACK_COMMAND 1
set -gx DISABLE_ERROR_REPORTING 1
set -gx DISABLE_TELEMETRY 1
set -gx OTEL_LOG_MESSAGE_CONTENT false
set -e CLAUDE_CODE_DISABLE_PERMISSION_PROMPT_NOTIFY_HOOKS

# Security
set -gx CLAUDE_CODE_GLOB_HIDDEN false
set -gx CLAUDE_CODE_GLOB_NO_IGNORE false
set -e CLAUDE_CODE_DISABLE_REFUSAL_FALLBACK
set -e CLAUDE_CODE_DISABLE_ULTRAREVIEW_TRUST_CHECK
set -e CLAUDE_CODE_DISABLE_DANGEROUS_RM_TIMEOUT
set -e CLAUDE_CODE_DISABLE_INLINE_SHELL_RM_PROMPT
set -e CLAUDE_CODE_DISABLE_SUBSTITUTION_RM_PROMPT
set -e CLAUDE_CODE_DISABLE_MOUNTED_DRIVE_RM_PROMPT
set -gx CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS 1

# IDE
set -gx CLAUDE_CODE_AUTO_CONNECT_IDE false
set -gx CLAUDE_CODE_IDE_SKIP_AUTO_INSTALL 1
set -gx CLAUDE_CODE_IDE_SKIP_VALID_CHECK 1

# Memory
set -gx CLAUDE_CODE_DISABLE_AUTO_MEMORY 1
set -e CLAUDE_CODE_DISABLE_CLAUDE_MDS

# Skills
set -gx CLAUDE_CODE_DISABLE_BUNDLED_SKILLS 1

# Local AI models caching
# See link for more info
# https://unsloth.ai/docs/basics/claude-code#fixing-90-slower-inference-in-claude-code
set -gx CLAUDE_CODE_ATTRIBUTION_HEADER 0
set -gx OTEL_METRICS_INCLUDE_REPOSITORY 0

# Tricks / Optimizations
set -e CLAUDE_CODE_DISABLE_AGENT_VIEW
set -e CLAUDE_CODE_DISABLE_BACKGROUND_TASKS
set -e CLAUDE_CODE_DISABLE_CRON
set -e CLAUDE_CODE_DISABLE_MCP_TASK_BACKGROUND

# Disk performance
set -gx CLAUDE_CODE_DISABLE_FILE_CHECKPOINTING 1

# TUI performance
set -e CLAUDE_CODE_DISABLE_VIRTUAL_SCROLL
set -gx CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN 0
set -gx CLAUDE_CODE_DISABLE_POWERSHELL_PARSER_OVERLAP 1
set -gx CLAUDE_CODE_NO_FLICKER 1
set -gx CLAUDE_CODE_SIMPLE_SYSTEM_PROMPT 1
set -gx CLAUDE_CODE_STOP_HOOK_BLOCK_CAP 8

# TUI behavior
set -e CLAUDE_CODE_DISABLE_CFC_PROMPT
set -e CLAUDE_CODE_DISABLE_MOUSE
set -e CLAUDE_CODE_DISABLE_MOUSE_CLICKS
set -e CLAUDE_CODE_DISABLE_NOTIFICATION_PRESENCE_CHECK
set -e CLAUDE_CODE_DISABLE_TERMINAL_TITLE
set -e DISABLE_DOCTOR_COMMAND
set -e DISABLE_INSTALL_GITHUB_APP_COMMAND
set -gx CLAUDE_AGENT_SDK_DISABLE_BUILTIN_AGENTS 1
set -gx CLAUDE_CODE_DISABLE_GIT_INSTRUCTIONS 1
set -gx CLAUDE_CODE_ENABLE_AWAY_SUMMARY 0
set -gx CLAUDE_CODE_ENABLE_PROMPT_SUGGESTION false
set -gx CLAUDE_CODE_ENABLE_REMOTE_CONTROL 1
set -gx CLAUDE_CODE_ENABLE_TASKS 1
set -gx CLAUDE_CODE_ENABLE_TODO_TOOLS 1

# Model behavior
set -e CLAUDE_CODE_DISABLE_1M_CONTEXT
set -e CLAUDE_CODE_DISABLE_ADAPTIVE_THINKING
set -e CLAUDE_CODE_DISABLE_AGENT_PROGRESS_SUMMARIES
set -e CLAUDE_CODE_DISABLE_THINKING
set -e CLAUDE_CODE_RESTRICTED
set -e DISABLE_INTERLEAVED_THINKING
set -e OTEL_RESOURCE_INCLUDE_HOST
set -gx CLAUDE_CODE_ALWAYS_ENABLE_EFFORT 1
set -gx CLAUDE_CODE_DISABLE_FAST_MODE 1
set -gx CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS 1
set -gx CLAUDE_CODE_EXPERIMENTAL_CODE_MODE 0

# Tool calling improvements
set -e CLAUDE_CODE_DISABLE_ATTACHMENTS
set -e CLAUDE_CODE_DISABLE_FILE_MENTIONS
set -e CLAUDE_CODE_DISABLE_STRUCTURED_OUTPUTS
set -e CLAUDE_CODE_DISABLE_WEB_FETCH
set -gx CLAUDE_CODE_DISABLE_ARTIFACT 1
set -gx CLAUDE_CODE_ENABLE_EXPERIMENTAL_ADVISOR_TOOL 0
set -gx CLAUDE_CODE_MAX_TOOL_USE_CONCURRENCY 6
set -gx CLAUDE_CODE_MCP_STARTUP_WAIT_MS 0
set -gx CLAUDE_CODE_WEBFETCH_CACHE_TTL_MS 900000
set -gx CLAUDE_CODE_WEBFETCH_DEADLINE_MS 300000
set -gx CLAUDE_CODE_WEBFETCH_SILENCE_MS 30000
set -gx ENABLE_TOOL_SEARCH 1

# Subscription (Pro/Max)
set -e DISABLE_AUTO_COMPACT
set -e DISABLE_COST_WARNINGS
set -e DISABLE_PROMPT_CACHING
set -e DISABLE_PROMPT_CACHING_FABLE
set -e DISABLE_PROMPT_CACHING_HAIKU
set -e DISABLE_PROMPT_CACHING_OPUS
set -e DISABLE_PROMPT_CACHING_SONNET
set -gx CLAUDE_CODE_AUTO_COMPACT_WINDOW 400000
set -gx CLAUDE_CODE_AUTO_MODE_SERVER 1
set -gx CLAUDE_CODE_DISABLE_ADVISOR_TOOL 1
set -gx CLAUDE_CODE_IDLE_COMPACT_MIN_TOKENS 160000
set -gx CLAUDE_CODE_PROMPT_CACHE_TTL 1h
set -gx CLAUDE_CODE_SUBAGENT_PROMPT_CACHE_TTL 1h
set -gx DISABLE_EXTRA_USAGE_COMMAND 1

# Subagents
set -e CLAUDE_CODE_DISABLE_EXPLORE_PLAN_AGENTS
set -gx CLAUDE_CODE_DISABLE_WORKFLOWS 1
set -gx CLAUDE_CODE_ENABLE_APPEND_SUBAGENT_PROMPT 1
set -gx CLAUDE_CODE_FORWARD_SUBAGENT_TEXT 1
set -gx CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS 4
set -gx CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH 1
set -gx CLAUDE_CODE_MAX_SUBAGENTS_PER_SESSION 20
set -gx CLAUDE_CODE_SUBAGENT_EFFORT medium
set -gx CLAUDE_CODE_SUBAGENT_MODEL sonnet
set -gx CLAUDE_CODE_SUBAGENT_MODEL_FORCE 1

# ********************************
# ********* CommandCode ***********
# ********************************
# Structure:
# Bash, Model API / connections, Updater settings
# Privacy, Security, IDE, Memory, Skills, Tricks / Optimizations
# Disk performance, TUI performance, TUI behavior
# Model behavior, Tool calling improvements
# Subscriptions / Accounts, Subagents

# Updater settings
set -gx COMMANDCODE_SKIP_UPDATES 1

# Privacy
set -e CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC
set -e CLAUDE_CODE_ENABLE_TELEMETRY
set -gx CLAUDE_CODE_DISABLE_FEATURE_FLAGS 1 # Remote Control requires
set -gx CMD_DISABLE_REMOTE_MODEL_CATALOG 1
set -gx CMD_ZDR 1
set -gx DISABLE_GROWTHBOOK 1 # Remote Control requires

# ********************************
# ********** OpenCode ************
# ********************************
# Structure:
# Bash, Model API / connections, Updater settings
# Privacy, Security, IDE, Memory, Skills, Tricks / Optimizations
# Disk performance, TUI performance, TUI behavior
# Model behavior, Tool calling improvements
# Subscriptions / Accounts, Subagents

# Updater settings
set -gx OPENCODE_DISABLE_AUTOUPDATE 1

# Privacy
set -gx OPENCODE_DISABLE_MODELS_FETCH 1
set -gx OPENCODE_DISABLE_LSP_DOWNLOAD 1
set -gx OPENCODE_AUTO_SHARE false
set -gx OPENCODE_DISABLE_SHARE true

# Tool calling improvements
set -gx OPENCODE_ENABLE_PARALLEL 1
set -gx OPENCODE_ENABLE_EXA 1
set -e OPENCODE_DISABLE_PRUNE

# Claude Code compat disable
set -gx OPENCODE_DISABLE_CLAUDE_CODE 1
set -gx OPENCODE_DISABLE_CLAUDE_CODE_PROMPT 1
set -gx OPENCODE_DISABLE_CLAUDE_CODE_SKILLS 1

# TUI performance
set -gx OPENCODE_DISABLE_EMBEDDED_WEB_UI 1
set -gx OPENCODE_DISABLE_DEFAULT_PLUGINS false
set -e OPENCODE_DISABLE_EXTERNAL_SKILLS
set -e OPENCODE_FAST_BOOT

# TUI behavior
set -gx OPENCODE_LOG_LEVEL ERROR
set -e OPENCODE_DISABLE_MOUSE

# ********************************
# ************** Pi **************
# ********************************
# Structure:
# Bash, Model API / connections, Updater settings
# Privacy, Security, IDE, Memory, Skills, Tricks / Optimizations
# Disk performance, TUI performance, TUI behavior
# Model behavior, Tool calling improvements
# Subscriptions / Accounts, Subagents

# Updater settings
set -gx PI_SKIP_VERSION_CHECK 1

# Privacy
set -gx PI_OFFLINE 1
set -gx PI_TELEMETRY 0

# TUI performance
set -gx PI_CACHE_RETENTION long

# TUI behavior
set -gx PI_TRUE_COLOR 1
set -gx PI_IMAGE_PROTOCOL kitty
set -gx PI_HARDWARE_CURSOR 0
set -gx PI_HYPERLINKS 1
set -gx PI_TUI_ESC_TIMEOUT 50
set -gx PI_CODING_AGENT_DIR ~/.pi/agent
set -gx PI_SHARE_VIEWER_URL https://pi.dev/session/

# Model behavior
set -gx PI_PROVIDER zai
set -gx PI_MODEL "glm-5.3-flash"
set -gx PI_REASONING_LEVEL max

# ********************************
# *********** T3 Code ************
# ********************************
# Structure:
# Bash, Model API / connections, Updater settings
# Privacy, Security, IDE, Memory, Skills, Tricks / Optimizations
# Disk performance, TUI performance, TUI behavior
# Model behavior, Tool calling improvements
# Subscriptions / Accounts, Subagents

# Privacy
set -gx T3CODE_TELEMETRY_ENABLED false
set -gx T3CODE_OTEL_SDK_DISABLED true

# Overall Privacy
set -gx OTEL_LOG_USER_PROMPTS 0
set -gx OTEL_LOGS_EXPORTER none
set -gx OTEL_METRICS_EXPORTER none
set -gx OTEL_SDK_DISABLED true
set -gx OTEL_TRACES_EXPORTER none

# Accounts
set -gx AGY_CLI_FORCE_FILE_TOKEN_STORAGE 1

# ********************************
# ********* PATH of env **********
# ********************************

# System binaries
fish_add_path -g /bin
fish_add_path -g /sbin
fish_add_path -g /usr/bin
fish_add_path -g /usr/sbin

# Homebrew
fish_add_path -g /usr/local/bin
fish_add_path -g /usr/local/sbin
fish_add_path -g /opt/homebrew/bin
fish_add_path -g /opt/homebrew/sbin

# LLVM
fish_add_path -g "$HOMEBREW_PREFIX/opt/llvm/bin"

# Ruby
fish_add_path -g "$HOMEBREW_PREFIX/opt/ruby/bin"

# curl HTTP3
fish_add_path -g "$HOMEBREW_PREFIX/opt/curl/bin"

# SQLite (3)
fish_add_path -g "$HOMEBREW_PREFIX/opt/sqlite/bin"

# Programming language
fish_add_path -g "$HOME/.cargo/bin" # Rust
fish_add_path -g "$HOME/go/bin" # Go
fish_add_path -g "$HOME/.gem/bin" # Ruby binaries

fish_add_path -g "$HOME/.local/bin" # pipx

# npm / fnm
fish_add_path -g "$NPM_CONFIG_PREFIX/bin"
fish_add_path -g "$HOME/.fnm"

# bun
fish_add_path -g "$BUN_INSTALL/bin"
fish_add_path -g "$BUM_INSTALL/bin"

# Android SDK
fish_add_path -g "$HOMEBREW_PREFIX/opt/openjdk/bin"
fish_add_path -g "$ANDROID_HOME/emulator"
fish_add_path -g "$ANDROID_HOME/tools"
fish_add_path -g "$ANDROID_HOME/tools/bin"
fish_add_path -g "$ANDROID_HOME/platform-tools"
fish_add_path -g "$JAVA_HOME/bin" # Java

# AI: OpenCode
fish_add_path -p -m "$HOME/.opencode/bin"

# AI: Qoder CLI
fish_add_path -p -m "$HOME/.qoder/entry"

# AI: MiniMax Code
fish_add_path -p -m "$HOME/.minimax-code/bin"

# Load aliases
source $FISH_PATH/alias.fish

# Load some functions
source $FISH_FUNCTIONS_PATH/git_utils.fish
source $FISH_FUNCTIONS_PATH/brew_utils.fish

# ********************************
# ********* shell flags **********
# ********************************

set -gx LDFLAGS "-L$HOMEBREW_PREFIX/opt/openssl@3/lib"
set -gx CPPFLAGS "-I$HOMEBREW_PREFIX/opt/openssl@3/include"
set -gx PKG_CONFIG_PATH "/$HOMEBREW_PREFIX/opt/openssl@3/lib/pkgconfig"

set -gx LDFLAGS "-L$HOMEBREW_PREFIX/opt/llvm/lib"
set -gx CPPFLAGS "-I$HOMEBREW_PREFIX/opt/llvm/include"

########## init scripts ###########

# **** Secure Enclave SSH ****
if status is-login; and test (uname) = Darwin
    if not ssh-add -L 2>/dev/null | string match -q 'sk-ecdsa-sha2-nistp256@openssh.com*'
        env SSH_ASKPASS=/usr/bin/true SSH_ASKPASS_REQUIRE=force \
            ssh-add -q -K -S /usr/lib/ssh-keychain.dylib
    end
end

# **** starship ****
if type -q starship
    starship init fish --print-full-init | source
end

# *** fnm ***
if type -q fnm
    fnm env --shell=fish --use-on-cd | source
end
