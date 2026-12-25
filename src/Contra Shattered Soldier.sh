#!/usr/bin/env bash
set -euo pipefail
export PM_SCRIPTNAME="${PM_SCRIPTNAME:-${0##*/}}"
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
real=$(readlink -f -- "$0" 2>/dev/null || printf '%s' "$0")
root=
for base in "$here" "$(dirname -- "$real")" "${HM_PORTS_DIR:-}" "${PORTS_DIR:-}" "${GAMEDIR:-}" "${EMU_DIR:-}" "/${directory:-}" "${ROM_DIR:-}" /roms2 /roms /opt/roms /userdata/roms /storage/roms /storage/roms2 /mnt/mmc/Roms /mnt/SDCARD/Roms /mnt/SDCARD/Data /mnt/union/ROMS /mnt/usb/roms; do
 [[ -n $base ]] || continue
 for candidate in "$base/contrashatteredsoldier" "$base/.ports/contrashatteredsoldier" "$base/ports/contrashatteredsoldier" "$base/Ports/contrashatteredsoldier" "$base/PORTS/contrashatteredsoldier" "$base/PORTS (PORTS)/contrashatteredsoldier" "$base/../contrashatteredsoldier" "$base";do
  if [[ -f "$candidate/contra" && -r "$candidate/compat/portcompat.sh" ]];then root=$(CDPATH= cd -- "$candidate" && pwd -P); break 2; fi
 done
done
[[ -n $root ]] || { echo 'Falta la carpeta contrashatteredsoldier' >&2;exit 2; }
cd -- "$root"
mkdir -p logs state
exec >logs/ports.log 2>&1
echo 'Contra Shattered Soldier - SLES_512.84 - Linux ARM64'
[[ $(uname -m) == aarch64 ]] || { echo 'Se necesita ARM64'; exit 2; }
source "$root/compat/portcompat.sh"
portcompat_detect
portcompat_load_control N
portcompat_controls /opt/inttools/gamecontrollerdb.txt
portcompat_apply_backends
if declare -F pm_gptokeyb_finish >/dev/null; then pm_gptokeyb_finish(){ :; }; fi
OLD_CPU_GOV=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null || true)
OLD_GPU_GOV=$(cat /sys/class/devfreq/ff400000.gpu/governor 2>/dev/null || true)
OLD_DMC_GOV=$(cat /sys/class/devfreq/dmc/governor 2>/dev/null || true)
cleanup() {
 [ -n "${OLD_CPU_GOV:-}" ] && printf '%s\n' "$OLD_CPU_GOV" | sudo -n tee /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor >/dev/null 2>&1 || true
 [ -n "${OLD_GPU_GOV:-}" ] && printf '%s\n' "$OLD_GPU_GOV" | sudo -n tee /sys/class/devfreq/ff400000.gpu/governor >/dev/null 2>&1 || true
 [ -n "${OLD_DMC_GOV:-}" ] && printf '%s\n' "$OLD_DMC_GOV" | sudo -n tee /sys/class/devfreq/dmc/governor >/dev/null 2>&1 || true
 portcompat_finish || true
}
trap cleanup EXIT
if [[ -z ${PULSE_SERVER:-} && ! -S ${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/pulse/native && ! -S ${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/pipewire-0 ]];then export SDL_AUDIODRIVER=${SDL_AUDIODRIVER:-alsa};fi
export SDL_RENDER_DRIVER=opengles2
if [[ -f "$root/gamedata/disc.pal" ]]; then
 disc="$root/gamedata/disc.pal"
 size=1059061760
 expected=56d2159c026f98e6863ef2629944a86da9a1edef08f3b1d8c2da3ba51d32242f
else
 shopt -s nullglob nocaseglob
 isos=("$root"/gamedata/*.iso)
 shopt -u nocaseglob nullglob
 if (( ${#isos[@]}!=1 ));then echo 'Falta disc.pal o la ISO PAL en gamedata. Consulta VERSION REQUERIDA.txt.';exit 4;fi
 disc=${isos[0]}
 size=4698669056
 expected=7df80f19f282a03931a71a0ec049481b7a8d9e00c7dbc584defb7929e5f4c330
fi
[[ $(stat -c %s "$disc") == "$size" ]] || { echo 'Tamano incorrecto del disco.';exit 4; }
stamp=$(stat -c '%s %y %z' "$disc")
if [[ ! -s "$root/state/disc.ok" || $(cat "$root/state/disc.ok") != "$expected $stamp" ]];then
 echo 'Verificando disco PAL.'
 digest=$(sha256sum <"$disc")
 [[ ${digest%% *} == "$expected" ]] || { echo 'El disco no coincide con la edicion SLES_512.84.'; exit 5; }
 echo "$expected $stamp" >"$root/state/disc.tmp"
 mv -f -- "$root/state/disc.tmp" "$root/state/disc.ok"
fi
chmod +x "$root/contra" 2>/dev/null || true
portcompat_before_exec "$root/contra"
source "$root/compat/portlibs.sh"
portlibs_select "$root" "$root/contra"
ulimit -c 0
ulimit -s 16384 || :
unset CSS_PROFILE PS2_TIME PS2_TRACE_DISPLAY PS2_TRACE_DRAWS PS2_VU_RECORD PS2_VU0_RECORD PS2_QUEUE_STATS
export CSS_HANDHELD=1 PS2_GS=cpu
unset PS2_WAIT_STATS CSS_SINGLE_THREAD
export CSS_GL=1
echo performance | sudo -n tee /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor >/dev/null 2>&1 || true
echo performance | sudo -n tee /sys/class/devfreq/ff400000.gpu/governor >/dev/null 2>&1 || true
echo performance | sudo -n tee /sys/class/devfreq/dmc/governor >/dev/null 2>&1 || true
# Keep the runtime's page-fault handler installed. SDL's signal wrapper
# re-raises SIGSEGV without the address needed by the GS queue.
export SDL_NO_SIGNAL_HANDLERS=1
cd "$root/state"
"${PORTLIBS_RUN[@]}" --disc "$disc" --pal --game-dir "$root/state" --quick-dir "$root/state" --memcard "$root/state/contra.ps2" --no-record --frame-every 0 --misses "$root/logs/misses.txt"
