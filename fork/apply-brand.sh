#!/usr/bin/env bash
# Rebrand the checkout as Kłos (fork/brand.env) before a build: the channel
# title, icons, splash, wordmark and the word Silo in user-facing strings.
# Identifiers the server sees stay Silo's (X-Silo-Client, mDNS names), so the
# channel works with Silo and Kłos servers alike.
set -euo pipefail
cd "$(dirname "$0")/.."
set -a; . fork/brand.env; set +a

cp -R fork/overlay/. .

perl -pi -e 's/^title=.*/title=$ENV{APP_NAME}/' manifest

# Word "Silo" inside translated values only (keys stay as they are).
node -e '
const fs = require("fs"), name = process.env.APP_NAME;
for (const dir of fs.readdirSync("locale")) {
  const f = `locale/${dir}/strings.json`;
  if (!fs.existsSync(f)) continue;
  const s = JSON.parse(fs.readFileSync(f, "utf8"));
  for (const k of Object.keys(s))
    if (typeof s[k] === "string") s[k] = s[k].replace(/(?<![-\w])Silo(?![-\w])/g, name);
  fs.writeFileSync(f, JSON.stringify(s, null, 2) + "\n");
}'

# Version label on the Settings screen.
perl -pi -e 's/"Silo " \+ util\.version\.label/"$ENV{APP_NAME} " + util.version.label/g' \
  components/screens/settings/SettingsScreen.bs
perl -pi -e 's/^(\s*"outFile":\s*)"out\/silo-roku\.zip"/$1"out\/klos-roku.zip"/' bsconfig.json
echo "branded as $APP_NAME"
