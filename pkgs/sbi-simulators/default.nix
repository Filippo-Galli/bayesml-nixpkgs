{
  buildPythonPackage,
  fetchFromGitHub,
  jax,
  lib,
  numpy,
  pyro-ppl,
  pytestCheckHook,
  scikit-learn,
  scipy,
  setuptools,
  torch,
  wheel,
}:
buildPythonPackage (finalAttrs: {
  pname = "sbi-simulator";
  version = "0.3.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Filippo-Galli";
    repo = "sbi-simulators";
    tag = "v${finalAttrs.version}";
    sha256 = "sha256-nLjSJVAboUxD/VkYEqtZsqzy6DSO2TPUIeu1C0ojUF8=";
  };

  build-system = [
    setuptools
    wheel
  ];

  dependencies = [
    numpy
    scipy
    torch
    pyro-ppl
    jax
  ];

  pythonImportsCheck = [
    "sbi_simulator"
  ];

  nativeCheckInputs = [
    pytestCheckHook
    scikit-learn
  ];

  meta = {
    description = "Collection of simulation-based inference (SBI) benchmark simulators";
    homepage = "https://github.com/Filippo-Galli/sbi-simulators";
    maintainers = with lib.maintainers; [
      Filippo-Galli
    ];
    license = lib.licenses.gpl3Plus;
  };
})
