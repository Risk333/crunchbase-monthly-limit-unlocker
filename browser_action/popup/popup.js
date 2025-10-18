document.addEventListener('DOMContentLoaded', () => {
    const webBrowser = typeof browser !== "undefined" ? browser : chrome;

    // Display extension version
    const manifestData = webBrowser.runtime.getManifest();
    document.getElementById("ext-version").textContent = "v" + manifestData.version;
});