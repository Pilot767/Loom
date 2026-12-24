import collections, json, os, pathlib, subprocess, sys, time
program, out, runs = sys.argv[1], pathlib.Path(sys.argv[2]), int(sys.argv[3])
names = sys.argv[4:]
out.mkdir(parents=True, exist_ok=True)


def breakdown(pid):
    rss, dirty, name = collections.Counter(), collections.Counter(), ""
    for line in pathlib.Path(f"/proc/{pid}/smaps").read_text().splitlines():
        head = line.split()
        if "-" in head[0] and not head[0].endswith(":"):
            name = " ".join(head[5:]) or f"[anon {'large' if size(head[0]) >= 1 << 20 else 'small'}]"
        elif head[0] == "Rss:":
            rss[name] += int(head[1])
        elif head[0] in ("Private_Dirty:", "Shared_Dirty:"):
            dirty[name] += int(head[1])
    return rss, dirty


def size(span):
    low, high = span.split("-")
    return int(high, 16) - int(low, 16)


table = {}
for name in names:
    peaks, best = [], (0, None)
    for run in range(runs):
        report = out / f"{name}.json"
        report.unlink(missing_ok=True)
        process = subprocess.Popen([program, "--bench", name, "--json", str(report)], stdout=subprocess.DEVNULL, stderr=(out / f"{name}.log").open("w"))
        until = time.time() + 600
        while process.poll() is None and time.time() < until:
            if run == 0:
                try:
                    rss, dirty = breakdown(process.pid)
                    if sum(rss.values()) > best[0]:
                        best = (sum(rss.values()), (rss, dirty))
                except (OSError, IndexError):
                    pass
            time.sleep(0.15)
        process.kill()
        if report.exists():
            data = json.loads(report.read_text())
            peaks.append((round(data["peakMegabytes"], 1), round(data["processMs"] / data["frames"], 2)))
    table[name] = peaks
    lines = [f"{name}: peak MB and ms per frame of each run {peaks}; sampled peak {best[0] / 1024:.1f} MB"]
    if best[1]:
        rss, dirty = best[1]
        lines += [f"{kb / 1024:9.1f} MB  dirty {dirty[key] / 1024:8.1f}  {key}" for key, kb in rss.most_common(25)]
    (out / f"{name}.txt").write_text("\n".join(lines) + "\n")
    print(lines[0], flush=True)
(out / "table.json").write_text(json.dumps(table, indent=1))
