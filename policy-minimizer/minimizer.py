import json
import sys

from policyuniverse.expander_minimizer import minimize_statement_actions

# Silence all output so we don't break the TF integration
class NoOutput:
    def write(self, _):
        pass

    def flush(self):
        pass
sys.stdout = NoOutput()

## Override the minimizer so we can skip the Deny statements witout error
def min_pol(policy=None, minchars=None):
    str_pol = json.dumps(policy, indent=2)
    size = len(str_pol)

    for statement in policy["Statement"]:
        if statement["Effect"].lower() == "deny": continue
        minimized_actions = minimize_statement_actions(statement, minchars=minchars)
        statement["Action"] = minimized_actions

    str_end_pol = json.dumps(policy, indent=2)
    end_size = len(str_end_pol)

    # print str_end_pol
    print("Start size: {}. End size: {}".format(size, end_size), file=sys.stderr)
    return policy


# Minimize the input policy
input = sys.stdin.read()
input_json = json.loads(input)
loaded_policy = json.loads(input_json.get('policy'))
minimized_policy = min_pol(policy=loaded_policy)

# Restore all output so we can get the final policy back
sys.stdout = sys.__stdout__
print(json.dumps({'policy' : json.dumps(minimized_policy)}))