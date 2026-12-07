
propT.host_os = {
   validT = {
      ["Ubuntu_18.04"] = 1,
      ["Ubuntu_24.04"] = 1,
      ["Ubuntu_26.04"] = 1,
   },
   displayT = {
      ["Ubuntu_18.04"] = { short = "(18.04)", doc = "Ubuntu 18.04" },
      ["Ubuntu_24.04"] = { short = "(24.04)", doc = "Ubuntu 24.04" },
      ["Ubuntu_26.04"] = { short = "(26.04)", doc = "Ubuntu 26.04" },
   },
}
propT.cpu_type = {
   validT = { Intel = 1, AMD = 1 },
   displayT = {
      Intel = { short = "(Intel)", doc = "Intel CPU" },
      AMD   = { short = "(AMD)",   doc = "AMD CPU" },
   },
}

propT.micro_arch = {
   validT = { Broadwell = 1, Skylake = 1, Zen3 = 1, Zen4 = 1, Zen5 = 1 },
   displayT = {
      Broadwell = { short = "(Broadwell)", doc = "Broadwell microarchitecture" },
      Skylake   = { short = "(Skylake)",   doc = "Skylake microarchitecture" },
      Zen3      = { short = "(Zen3)",      doc = "AMD Zen 3 microarchitecture" },
      Zen4      = { short = "(Zen4)",      doc = "AMD Zen 4 microarchitecture" },
      Zen5      = { short = "(Zen5)",      doc = "AMD Zen 5 microarchitecture" },
   },
}
