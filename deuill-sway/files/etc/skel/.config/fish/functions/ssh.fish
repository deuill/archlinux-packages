# Set TERM='xterm' for SSH connections.
function ssh -w ssh
    env TERM=xterm ssh $argv
end
