REM uv is installed and kept up to date by ansible (ansible-playbooks: windows/instrument_deploy.yaml).
REM This script no longer installs uv - it checks it is present and puts it on the PATH for this session.

if not exist "C:\Instrument\Apps\uv\uv.exe" (
    @echo ERROR: uv not found at C:\Instrument\Apps\uv\uv.exe
    @echo uv is now installed by ansible. Run the instrument_deploy.yaml playbook
    @echo from the ansible-playbooks repository against this machine first, i.e.
    @echo     ansible-playbook windows/instrument_deploy.yaml
    @echo see https://isiscomputinggroup.github.io/ibex_developers_manual/deployment/deploy/ansible.html
    exit /b 1
)
