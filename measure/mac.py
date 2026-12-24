import json, os, pathlib, re, subprocess, sys, time
binary, bundle, out, runs = sys.argv[1], sys.argv[2], pathlib.Path(sys.argv[3]), sys.argv[4]
names = sys.argv[5:]
out.mkdir(parents=True, exist_ok=True)
environment = {**os.environ, "LOOM_BACKEND": "gpui", "LOOM_GPUI_BUNDLE": bundle}
units = {"K": 1 / 1024, "M": 1, "G": 1024}


def footprint(text):
    found = re.search(r"Physical footprint:\s+([\d.]+)([KMG])", text)
    return float(found[1]) * units[found[2]] if found else 0


for name in names:
    report = out / f"{name}.json"
    log = (out / f"{name}.log").open("w")
    process = subprocess.Popen([binary, "--backend", "gpui", "--scenario", name, "--runs", runs, "--json", str(report)], env=environment, stdout=log, stderr=log)
    best, kept, heap, weighed, until = 0, "", "", 0, time.time() + 600
    while process.poll() is None and time.time() < until:
        children = subprocess.run(["pgrep", "-f", f"[-]-child.*--scenario {name}"], capture_output=True, text=True).stdout.split()
        for child in children[:1]:
            text = subprocess.run(["vmmap", "-summary", child], capture_output=True, text=True).stdout
            now = footprint(text)
            if now > best:
                best, kept = now, text
                if now > 1.15 * weighed:
                    weighed = now
                    heap = subprocess.run(["heap", "-sortBySize", child], capture_output=True, text=True).stdout
        time.sleep(0.5)
    process.kill()
    (out / f"{name}.txt").write_text(f"{name}: sampled peak {best:.1f} MB\n{kept}\n\n" + "\n".join(heap.splitlines()[:120]) + "\n")
    memory = ""
    if report.exists():
        scenario = json.loads(report.read_text()).get("scenarios", {}).get(name, {})
        memory = [round(r.get("peakMegabytes", 0), 1) for r in scenario.get("perRun", [])]
    print(name, "sampled", round(best, 1), "MB, peaks", memory, flush=True)
    with (out / "table.txt").open("a") as table:
        table.write(f"{name} sampled {best:.1f} peaks {memory}\n")
