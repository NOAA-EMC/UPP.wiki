#!/bin/bash
## @file perl_venv_create.sh
## @brief This script creates a virtual environment for Perl
## @author Innocent Souopgui
## @version 0.1
## @details
## The perl virtual environment allows the user to install modules in user-controlled space
## This script assumes an HPC style environment where sofware can be made available as modules
## loaded and unloaded by the user on demand.
##
## install packages as
## cpan XML::LibXML # or
## cpanm XML::LibXML

# Check if the user provided a path
if [ -z "$1" ]; then
    echo "Usage: $0 <path_to_virtual_env>"
    exit 1
fi

# Define the virtual environment directory based on user input
VENV_DIR=$(realpath "$1")

UP_BINDIR="$VENV_DIR/bin"
UP_PERLIB="$VENV_DIR/lib/perl5"
UP_MODDIR="$VENV_DIR/modulefiles"
# Create necessary directories
mkdir -p "${UP_PERLIB}"
mkdir -p "${UP_BINDIR}"
mkdir -p "${UP_MODDIR}"

# ======================================================================
# Installing cpanm
wget -O ${UP_BINDIR}/cpanm https://cpanmin.us
chmod +x ${UP_BINDIR}/cpanm
# ======================================================================

# Set environment variables for module installation
export PERL5LIB="${UP_PERLIB}"
export PATH="${UP_BINDIR}:$PATH"

# Install necessary Perl modules
PERL_MM_OPT="INSTALL_BASE=$VENV_DIR" cpan App::cpanminus
# PERL_MM_OPT="INSTALL_BASE=$VENV_DIR" cpanm --local-lib="$VENV_DIR" --notest --quiet ExtUtils::MakeMaker

# ======================================================================
# Generate the module file
cat > "${UP_MODDIR}/user_perl.lua" << EOF
--
help([[
Load environment to run perl with user installed modules
]])
--
prepend_path("PERL5LIB", "${UP_PERLIB}")
prepend_path("PATH", "${UP_BINDIR}")

set_alias("cpan", "cpan --local-lib=${VENV_DIR} --from https://cpan.metacpan.org/")
set_alias("cpanm", "cpanm --local-lib=${VENV_DIR} --from https://cpan.metacpan.org/")

EOF
# ======================================================================

# Generate the activation script
cat > "${UP_BINDIR}/activate" << EOF
#!/bin/false
## The above Shebang prevents direct execution
## @file activate
## @brief This script activates the perl virtual environment to which it belongs
## @version 0.1
## @details
## This script is automatically generated
## This script assumes a HPC style environment where sofware can be made available as modules
## loaded and unloaded by the user on demand.

PERL5LIB_BEFORE=\${PERL5LIB}

module use "${UP_MODDIR}"
module load user_perl

#echo "Before activation, PERL5LIB = \${PERL5LIB_BEFORE}"
#echo " After activation, PERL5LIB = \${PERL5LIB}"
echo "Perl virtual environment activated at $VENV_DIR."

EOF
#chmod +x "${UP_BINDIR}/activate"

# Generate the deactivation script
cat > "${UP_BINDIR}/deactivate" << EOF
#!/bin/false
## The above Shebang prevents direct execution
## @file deactivate
## @brief This script activates the perl virtual environment to which it belongs
## @version 0.1
## @details
## This script is automatically generated
## This script assumes a HPC style environment where sofware can be made available as modules
## loaded and unloaded by the user on demand.

PERL5LIB_BEFORE=\${PERL5LIB}

module unload user_perl
module unuse "${UP_MODDIR}"

#echo "Before deactivation, PERL5LIB = \${PERL5LIB_BEFORE}"
#echo " After deactivation, PERL5LIB = \${PERL5LIB}"
echo "Perl virtual environment deactivated."

EOF
#chmod +x "${UP_BINDIR}/deactivate"

exit