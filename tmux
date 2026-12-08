# What this example does: Configures a simple tmux workspace without changing any key bindings.
# Start windows and panes at 1. New sessions use these defaults.
set -g base-index 1
setw -g pane-base-index 1
set -g renumber-windows on

# Enable useful everyday behaviour.
#set -g mouse on
set -g history-limit 10000
#set -g set-clipboard on

# Do not show bell, activity, or silence alerts.
set -g visual-activity off
set -g visual-bell off
set -g visual-silence off
setw -g monitor-activity off
set -g bell-action none

# Make inactive panes subtle and the active pane easy to see.
set -g pane-border-style 'fg=#45475a'
set -g pane-active-border-style 'fg=#89b4fa'

# Put one dark status bar at the bottom.
set -g status-position bottom
set -g status-justify left
set -g status-interval 5
set -g status-style 'fg=#cdd6f4,bg=#1e1e2e'

# Let the blue session badge flow into the dark inactive-window area.
set -g status-left '#[fg=#1e1e2e,bg=#89b4fa,bold] #S #[fg=#89b4fa,bg=#1e1e2e]'
set -g status-left-length 20

# Give the active window dark-to-green and green-to-dark arrow joins.
setw -g window-status-current-format '#[fg=#1e1e2e,bg=#276749]#[fg=#f8fafc,bg=#276749,bold] #I #W #[fg=#276749,bg=#1e1e2e]'
setw -g window-status-format '#[fg=#a6adc8,bg=#1e1e2e] #I #W '
set -g window-status-separator ''

# Show the computer name and time on the right.
set -g status-right '#[fg=#f9e2af,bg=#1e1e2e]#[fg=#1e1e2e,bg=#f9e2af,bold] #H #[fg=#89b4fa,bg=#f9e2af]#[fg=#1e1e2e,bg=#89b4fa,bold] %H:%M '
set -g status-right-length 40

# Style tmux messages, selected text, and clock mode.
set -g message-style 'fg=#1e1e2e,bg=#f9e2af,bold'
setw -g mode-style 'fg=#1e1e2e,bg=#f9e2af,bold'
setw -g clock-mode-colour '#89b4fa'
