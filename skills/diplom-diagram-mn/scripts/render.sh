#!/usr/bin/env bash
# PlantUML файлын синтаксийг шалгаж PNG, SVG гаргана.
# Хэрэглээ: bash render.sh diagram.puml [нэмэлт.puml ...]
# PlantUML-ийг "plantuml" командаар эсвэл PLANTUML_JAR=/зам/plantuml.jar хувьсагчаар олно.
set -euo pipefail

if [ "$#" -eq 0 ]; then
  echo "Хэрэглээ: bash render.sh diagram.puml [...]" >&2
  exit 2
fi

if command -v plantuml >/dev/null 2>&1; then
  PUML=(plantuml)
elif [ -n "${PLANTUML_JAR:-}" ] && [ -f "$PLANTUML_JAR" ]; then
  PUML=(java -jar "$PLANTUML_JAR")
else
  echo "PlantUML олдсонгүй. 'plantuml' суулгах эсвэл PLANTUML_JAR-д plantuml.jar-ын замыг өгнө үү." >&2
  exit 3
fi

EXTRA=()
if ! command -v dot >/dev/null 2>&1; then
  # Graphviz байхгүй үед PlantUML-ийн дотоод Smetana layout-ыг ашиглана.
  EXTRA=(-Playout=smetana)
fi

status=0
for f in "$@"; do
  if ! "${PUML[@]}" "${EXTRA[@]}" -charset UTF-8 -checkonly "$f"; then
    echo "АЛДАА: $f синтаксийн алдаатай. Дээрх мөрийн дугаарыг харж засна уу." >&2
    status=1
    continue
  fi
  "${PUML[@]}" "${EXTRA[@]}" -charset UTF-8 -tpng "$f"
  "${PUML[@]}" "${EXTRA[@]}" -charset UTF-8 -tsvg "$f"
  echo "OK: $f -> ${f%.puml}.png, ${f%.puml}.svg"
done
exit $status
