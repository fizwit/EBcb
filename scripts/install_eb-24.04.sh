#!/bin/bash

# EBcb EasyBuild container build
# this script runs as the easybuild user eb_user

# 2024.08.12 Total rewrite for Noble. Move initial pip install to Dockerfile
#            This new script just performs steps as EB_USER
# 2021.04.01 Install EasyBuild as module with two differernt LMOD modules. To provide production
#            and test install EasyBuild installs.
#            - one version that installs software into /app
#            - second version that installs software into /ebcb 
#            - both version use module path that includes /app and /ebcb to resolve dependencies
# 2022.02.08 keep extra copy of Easybuild lua file as ${EB_VER}.orig
#            add Easybuild config to the /eb volume via /etc/easybuild.d/config.cfg
#            Set Compute Capablity in config.cfg 
# EB-4.5.0 Use a two step process to install EasyBuild. This method replaces the "bootstrap"
#          method of installing EasyBuild.
#          Step one - pip install EasyBuild followed by creating an  $EB_TEMPDIR
#          Step Two - Use EasyBuild to reinstall EasyBuild with LMOD to create a lua module. $PREFIX
#          Start using Python 3 to install and run EasyBuild
#          Set default Python to Python3, this is done in the Dockerfile
# 2022.08.24 Pin EasyBuild version. EasyBuild 4.5.4 does not have EasyBuild 4.5.4 easyconfig. 
#            Pinned EasyConfig needs to be located in /build/easyconfig for "eb" install
 
echo "Installing EasyBuild into /eb... as a Module"

export EB_VER=$1 
export PY_VER=$2
export CB_PREFIX=/eb

echo "Set PATH and PYTHONPATH..."
PATH=${CB_PREFIX}/bin:$PATH
#PYTHONPATH=${CB_PREFIX}/lib/python${PYVER}/site-packages/

echo "Loading Lmod..."
source ${CB_PREFIX}/lmod/lmod/init/profile
module use ${CB_PREFIX}/modules/all

echo "installing latest EB..."
# eb --install-latest-eb-release --prefix ${CB_PREFIX}
eb ${BUILD_DIR}/easyconfigs/EasyBuild-${EB_VER}.eb --prefix ${CB_PREFIX}

echo "Customizing EasyBuild ${EB_VER} modulefile..."
if [[ -f "${CB_PREFIX}/modules/all/EasyBuild/${EB_VER}.lua" ]]
then
  cat ${BUILD_DIR}/scripts/app_module_footer >> ${CB_PREFIX}/modules/all/EasyBuild/${EB_VER}.lua
  echo EasyBuild install success
else
  echo "${CB_PREFIX}/modules/all/EasyBuild/${EB_VER}.lua not found, modulefile not updated"
  echo "Target: ${CB_PREFIX}/modules/all/EasyBuild/${EB_VER}.lua"
  echo `ls -ld /eb /eb/modules /eb/modules/all /eb/modules/all/EasyBuild`
  echo `ls -l /eb/modules/all/EasyBuild`
  echo "${CB_PREFIX}/modules/all/EasyBuild/${EB_VER}.lua not writable, modulefile not updated"
  exit 1
fi
