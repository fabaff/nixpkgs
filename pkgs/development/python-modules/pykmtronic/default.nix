{
  lib,
  aiohttp,
  buildPythonPackage,
  fetchFromGitHub,
  lxml,
  pytest-asyncio,
  pytestCheckHook,
  setuptools,
  setuptools-scm,
}:

buildPythonPackage (finalAttrs: {
  pname = "pykmtronic";
  version = "0.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "dgomes";
    repo = "pykmtronic";
    tag = finalAttrs.version;
    hash = "sha256-OBkVJ5ItN3+XAgxiFTDRfnWm48yPy9Kg6ggBsJRzR6Y=";
  };

  pythonRelaxBuildSystem = true;

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    aiohttp
    lxml
  ];

  nativeCheckInputs = [
    pytest-asyncio
    pytestCheckHook
  ];

  pythonImportsCheck = [ "pykmtronic" ];

  meta = {
    description = "Python client to interface with KM-Tronic web relays";
    homepage = "https://github.com/dgomes/pykmtronic";
    changelog = "https://github.com/dgomes/pykmtronic/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ fab ];
  };
})
