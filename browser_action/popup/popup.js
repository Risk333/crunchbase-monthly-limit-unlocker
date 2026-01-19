document.addEventListener('DOMContentLoaded', () => {
    const api = typeof browser !== 'undefined' ? browser : chrome;
    const { version } = api.runtime.getManifest();

    document.getElementById('ext-version').textContent = `v${version}`;
});
