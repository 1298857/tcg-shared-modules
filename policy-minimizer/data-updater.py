import json
import urllib.request

output = {}

with urllib.request.urlopen('https://www.awsiamactions.io/json') as f:
    full_actions = json.loads(f.read().decode('utf-8'))

for service in full_actions:
    prefix = service.get("servicePrefix")
    actions_list = list(map(lambda x: x.get("action").removeprefix(f"{prefix}:"), service.get("actions")))

    # There are a few overalpping prefixes. If that's the case here,  
    # add to the existing prefix list instead of overwriting it.
    actions_map = output.get(prefix, {}).get("actions", {})

    for a in actions_list:
        actions_map[a] = {
            "calculated_action_group": "Dummy",
        }
    output[prefix] = {
        "actions": actions_map,
        "prefix": prefix,
    }

with open("/tmp/updated-data.json", "w") as f:
    f.write(json.dumps(output, indent=4))
