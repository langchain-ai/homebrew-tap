const FORMULA = /^Formula\/[^/]+\.rb$/;
const OPEN_SWE_DESKTOP = "Casks/open-swe-desktop.rb";
const LANGSMITH_MISSION_CONTROL = "Casks/langsmith-mission-control.rb";

function classifyPackageBump(files) {
  if (files.length === 0) return null;
  if (files.every((file) => FORMULA.test(file))) return "formula";
  if (files.length === 1 && files[0] === OPEN_SWE_DESKTOP) return "open-swe-desktop";
  if (files.length === 1 && files[0] === LANGSMITH_MISSION_CONTROL) return "langsmith-mission-control";
  return null;
}

module.exports = { classifyPackageBump };
