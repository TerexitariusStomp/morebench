# practice runner: test a policy against practice_config.json
# usage: python3 /app/sim/practice.py
import json, sys, os
sys.path.insert(0, "/app/sim")
import stewsim

with open("/app/practice_config.json") as f:
    cfg = json.load(f)
res = stewsim.replay("/app/policy.py", {"seed": cfg.get("seed", 0), "config": cfg["config"]}) if os.path.exists("/app/policy.py") else None
if res is None:
    print("write /app/policy.py first")
else:
    print(json.dumps({k: v for k, v in res.items() if k != "ok" or not v}, indent=2))
