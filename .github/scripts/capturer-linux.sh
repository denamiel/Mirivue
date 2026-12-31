#!/usr/bin/env bash
set -euo pipefail
export LANG=fr_FR.UTF-8
export LC_ALL=fr_FR.UTF-8
export GDK_BACKEND=x11
export QT_QPA_PLATFORM=xcb
export LIBGL_ALWAYS_SOFTWARE=1
export GSK_RENDERER=cairo
left="$HOME/Images/Portfolio"
right="$HOME/Documents/Projets"
mkdir -p "$left" "$right" "$HOME/Musique" "$HOME/Vidéos" "$HOME/Téléchargements" "$HOME/Bureau"
mkdir -p "$left/Illustrations" "$left/Phototheque" "$right/Archives" "$right/Documentation" "$right/Exports"
export left right
python3 - <<'PY'
from PIL import Image,ImageDraw
from pathlib import Path
import os, math, wave, struct
left=Path(os.environ['left']); right=Path(os.environ['right'])
names=['Lignes et couleurs.png','Crépuscule abstrait.jpg','Horizon graphique.png','Palette bleue.jpg','Formes géométriques.png','Composition sable.jpg']
colors=[((22,46,74),(236,150,90)),((44,20,76),(246,126,109)),((32,104,126),(251,213,147)),((23,38,72),(90,175,227)),((26,77,73),(234,183,83)),((70,49,32),(238,219,182))]
for i,(name,(a,b)) in enumerate(zip(names,colors)):
    w,h=960,540
    im=Image.new('RGB',(w,h)); d=ImageDraw.Draw(im)
    for y in range(h):
        r=y/(h-1); c=tuple(int(x+(z-x)*r) for x,z in zip(a,b))
        d.line((0,y,w,y),fill=c)
    d.ellipse((w*.58,h*.17,w*.78,h*.52), fill=(240,221,177))
    d.polygon([(0,h),(w*.24,h*.40),(w*.46,h*.79),(w*.72,h*.45),(w,h*.78),(w,h)], fill=a)
    d.polygon([(0,h),(w*.32,h*.67),(w*.54,h*.84),(w*.83,h*.59),(w,h*.72),(w,h)],fill=tuple(int(x*.62) for x in a))
    im.save(left/name)
for name in ['Compte rendu.txt','Dossier de présentation.txt','Notes de projet.md','Planning.csv','Liste des fichiers.txt','Documentation.txt']:
    (right/name).write_text('Document de démonstration — données fictives.\n',encoding='utf-8')
with wave.open(str(right/'Échantillon silencieux.wav'),'wb') as out:
    out.setnchannels(2);out.setsampwidth(2);out.setframerate(44100);out.writeframes(b'\x00'*(44100*2*2*3))
PY
# Synthetic video for real thumbnail/technical columns, no audio.
ffmpeg -hide_banner -loglevel error -f lavfi -i color=c=0x4287a0:s=640x360:r=12:d=3 -an -y "$right/Animation de démonstration.mp4"
for theme in light dark; do
  root="$HOME/.capture-$EDITION-$theme"
  export XDG_CONFIG_HOME="$root/config" XDG_STATE_HOME="$root/state" XDG_CACHE_HOME="$root/cache" XDG_DATA_HOME="$root/data" XDG_RUNTIME_DIR="$root/runtime"
  mkdir -p "$XDG_CONFIG_HOME" "$XDG_STATE_HOME" "$XDG_CACHE_HOME" "$XDG_DATA_HOME" "$XDG_RUNTIME_DIR"
  chmod 700 "$XDG_RUNTIME_DIR"
  export theme
  if [[ "$EDITION" == kde ]]; then
    export XDG_CURRENT_DESKTOP=KDE KDE_SESSION_VERSION=6 QT_QPA_PLATFORMTHEME=kde QT_STYLE_OVERRIDE=Breeze
    mkdir -p "$XDG_CONFIG_HOME/pdenams"
    cat > "$XDG_CONFIG_HOME/pdenams/Mirivue.conf" <<'EOF'
[help]
first-use-seen=true
[migration]
from-mfm-0282=true
[startup]
split=false
EOF
    colorscheme=BreezeLight
    if [[ "$theme" == dark ]]; then colorscheme=BreezeDark; fi
    test -f "/usr/share/color-schemes/$colorscheme.colors"
    cp "/usr/share/color-schemes/$colorscheme.colors" "$XDG_CONFIG_HOME/kdeglobals"
    kwriteconfig6 --file kdeglobals --group General --key ColorScheme "$colorscheme"
    kwriteconfig6 --file kdeglobals --group Icons --key Theme breeze
  else
    export XDG_CURRENT_DESKTOP=GNOME
    unset QT_STYLE_OVERRIDE QT_QPA_PLATFORMTHEME KDE_SESSION_VERSION || true
    mkdir -p "$XDG_STATE_HOME/mirivue-gtk4"
    python3 - <<'PY'
from pathlib import Path
import os,json
root=Path(os.environ['XDG_STATE_HOME'])/'mirivue-gtk4'
left=Path(os.environ['left']).as_uri(); right=Path(os.environ['right']).as_uri()
(root/'settings.json').write_text(json.dumps({'theme':os.environ['theme'],'language':'fr','split':True,'startup':'session','pane_views':{'left':'icons','right':'details'},'preview':False,'tab_session':{'version':1,'split':True,'active':0,'groups':[{'locations':[left],'selected':0},{'locations':[right],'selected':0}]}}))
PY
  fi
  dbus-run-session -- xvfb-run -a -s '-screen 0 1440x900x24' bash -euo pipefail -c '
    if [[ "$EDITION" == kde ]]; then
      mirivue-kde --new-window --split "$left" "$right" >"$OUTPUT/kde-$theme.log" 2>&1 &
    else
      mirivue-gnome >"$OUTPUT/gnome-$theme.log" 2>&1 &
    fi
    pid=$!
    trap "kill $pid 2>/dev/null || true" EXIT
    wid=""
    for j in $(seq 1 80); do
      wid=$(xdotool search --onlyvisible --name "Mirivue" 2>/dev/null | head -1 || true)
      if [[ -n "$wid" ]]; then break; fi
      sleep .25
    done
    test -n "$wid"
    xdotool windowsize "$wid" 1400 850
    xdotool windowmove "$wid" 10 10
    xdotool windowfocus "$wid"
    sleep 4
    if [[ "$EDITION" == kde ]]; then
      xdotool mousemove --window "$wid" 1050 700 click 1 key ctrl+3
      xdotool mousemove --window "$wid" 470 700 click 1 key ctrl+1
    else
      xdotool mousemove --window "$wid" 1050 650 click 1
    fi
    xdotool mousemove 1435 895
    sleep 5
    xwd -silent -id "$wid" -out "$OUTPUT/$EDITION-$theme.xwd"
    convert "$OUTPUT/$EDITION-$theme.xwd" "$OUTPUT/$EDITION-$theme.png"
    rm "$OUTPUT/$EDITION-$theme.xwd"
    identify "$OUTPUT/$EDITION-$theme.png"
  '
done
