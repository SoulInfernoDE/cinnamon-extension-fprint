project('cinnamon-extension-fprint', version: '1.0.0', meson_version: '>= 0.49.0')

i18n = import('i18n')

datadir = get_option('datadir')
extension_uuid = 'greeter-fprint-polkit@soulinferno'

install_data(
    [
        extension_uuid / 'metadata.json',
        extension_uuid / 'extension.js',
        extension_uuid / 'greeterFprintMessages.js',
        extension_uuid / 'soundSlider.js',
    ],
    install_dir: datadir / 'cinnamon' / 'extensions' / extension_uuid,
)

# The "Fingerprint sounds" page in System Settings. cinnamon-settings loads
# every cs_*.py in this directory; this adds a file, it replaces none.
install_data(
    'cinnamon-settings' / 'cs_fprint_sounds.py',
    install_dir: datadir / 'cinnamon' / 'cinnamon-settings' / 'modules',
)

# On by default for every user who has not chosen their extensions themselves.
install_data(
    'data' / '90_cinnamon-extension-fprint.gschema.override',
    install_dir: datadir / 'glib-2.0' / 'schemas',
)
meson.add_install_script('meson' / 'postinstall.sh')

# Cinnamon translates an extension's name and description with the uuid as the
# gettext domain, so the extension carries a small catalogue of its own. The
# messages it shows in the dialog come from greeter-fprint's catalogue.
subdir('po')
