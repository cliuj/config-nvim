-- Helm templates: YAML or .tpl files in templates/ of a chart
local function helm_ft(path)
  if vim.fs.root(path, "Chart.yaml") then
    return "helm"
  end
end

vim.filetype.add({
  pattern = {
    [".*/templates/.*%.ya?ml"] = helm_ft,
    [".*/templates/.*%.tpl"] = helm_ft,
  },
})
