const FORMULA = /^Formula\/[^/]+\.rb$/;
const ROBIN = "Casks/robin.rb";

function classifyPackageBump(files) {
  if (files.length === 0) return null;
  if (files.every((file) => FORMULA.test(file))) return "formula";
  if (files.length === 1 && files[0] === ROBIN) return "robin";
  return null;
}

module.exports = { classifyPackageBump };
