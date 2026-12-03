const assert = require("node:assert/strict");
const test = require("node:test");
const { classifyPackageBump } = require("./package-bump-scope.cjs");

test("accepts formula-only bumps", () => {
  assert.equal(classifyPackageBump(["Formula/one.rb", "Formula/two.rb"]), "formula");
});

test("accepts only the Robin cask", () => {
  assert.equal(classifyPackageBump(["Casks/robin.rb"]), "robin");
});

test("accepts only the LangSmith Mission Control cask", () => {
  assert.equal(classifyPackageBump(["Casks/langsmith-mission-control.rb"]), "langsmith-mission-control");
  assert.equal(classifyPackageBump(["Casks/langsmith-mission-control.rb", "README.md"]), null);
  assert.equal(classifyPackageBump(["Casks/langsmith-mission-control.rb", "Casks/open-swe-desktop.rb"]), null);
  assert.equal(classifyPackageBump(["Casks/langsmith-mission-control-2.rb"]), null);
});

test("rejects empty, mixed, and unrelated changes", () => {
  assert.equal(classifyPackageBump([]), null);
  assert.equal(classifyPackageBump(["Formula/one.rb", "Casks/robin.rb"]), null);
  assert.equal(classifyPackageBump(["Casks/open-swe-desktop.rb"]), null);
  assert.equal(classifyPackageBump(["Casks/other.rb"]), null);
  assert.equal(classifyPackageBump(["README.md"]), null);
});
