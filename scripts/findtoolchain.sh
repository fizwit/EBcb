#!/bin/bash

# I'm ignoring the `intel-compilers` becuase we do not use them
function get_gcc_version() {
    toolchains=(foss gompi gfbf GCCcore GCC)
    foss=(2022a-11.3.0 2022b-12.2.0 2023a-12.3.0 2023b-13.2.0 2024a-13.3.0 2024.05-13.3.0 2025a-14.2.0 2025b-14.3.0 2026.01-15.2.0)

    ec=${x%".eb"};
    read -r -a parts <<< "$(IFS=-; echo ${ec})"
    name=${parts[0]}
    found=false
    for part in ${parts[@]}; do
        if [[ "${found}" == 'true' ]]; then
            version=$part;
            break;
        fi
        for tool in ${toolchains[@]}; do
            if [[ $part == $tool ]]; then
               tc=$tool
               found=true
               break;
            fi
        done
    done
    if [[ ${found} == false ]]; then
        version='None'
    elif [[ $tc == "foss" || $tc == "gfbf" || $tx == "gompi" ]]; then
        xversion=$version
        for x in ${foss[@]}; do
            if [[ "$x" == "$version"* ]]; then
               version=${x#*-}
            fi
        done
    fi
    printf '%s\n'  "$version"
}

for x in `cat easyconfig.list` ; do
    gcc_version=$(get_gcc_version "$x")
    if [[ $gcc_version == 'None' ]]; then
        echo $x ' == ' $gcc_version
    fi
done
