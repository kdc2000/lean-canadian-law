// Registry and lift stages move daily. Keep lifecycle tests independent of live data.
import { execFileSync } from "node:child_process";
import { copyFileSync, mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { pathToFileURL } from "node:url";

export function fixture(dir) {
  // The generator credits reports by Git history. This fixture starts with none.
  execFileSync("git", ["-C", dir, "init", "-q"]);
  execFileSync("git", ["-C", dir, "-c", "user.name=Site data fixture",
    "-c", "user.email=fixture@example.test", "-c", "commit.gpgsign=false",
    "commit", "--allow-empty", "-qm", "Initialize fixture history"]);
  for (const name of ["docs", "tools", "results"]) mkdirSync(join(dir, name));
  const write = (name, value) => writeFileSync(join(dir,name), JSON.stringify(value));
  write("results/counts.json", {});
  write("docs/judgement-queue.json", { items: [] });
  write("tools/federal-picture.json", { blockStages: { "ita-cwb": "logic-lifted" } });
  const done = ["bia-surplus-income", "oas-pension-eligibility-amount", "ita-cwb",
    "cc-parties-defences", "cc-murder-manslaughter"];
  const ids = [...done, "cpp-adjustments-admin", "ei-self-employed-fishing"];
  write("docs/rules-blocks.json", { blocks: ids.map(id => ({
    id, title: id, act: "Test", status: done.includes(id) ? "done" : "unclaimed"
  })) });
  for (const name of ["make-site-data.mjs", "finding-status.mjs"]) {
    copyFileSync(new URL(`../../tools/${name}`, import.meta.url), join(dir, "tools", name));
  }
  const sha = execFileSync("git", ["-C", dir, "rev-parse", "HEAD"], { encoding: "utf8" }).trim();
  return {
    generator: pathToFileURL(join(dir, "tools", "make-site-data.mjs")).href,
    commitHistory: [{ sha, parents: [] }],
  };
}
