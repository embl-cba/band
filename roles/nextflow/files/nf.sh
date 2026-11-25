# per-user Nextflow dirs; temp files in the home directory, not the node's
# small local /tmp (nextflow itself is on PATH via /usr/local/bin)
export NXF_HOME="$HOME/.nextflow"
export NXF_TEMP="$HOME/.nextflow/tmp"
# BAND's defaults (Slurm, Apptainer: /usr/local/share/nextflow/band.config),
# included from the user's own config, where they count least: a pipeline's
# nextflow.config overrides them. Made once; a user's own config is left alone.
if [ -n "${HOME:-}" ] && [ -w "$HOME" ]; then
    [ -d "$NXF_TEMP" ] || mkdir -p "$NXF_TEMP" 2>/dev/null
    [ -e "$NXF_HOME/config" ] || \
        echo "includeConfig '/usr/local/share/nextflow/band.config'   // BAND's defaults" > "$NXF_HOME/config" 2>/dev/null
fi
true
