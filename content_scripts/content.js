const removeOverlay = () => {
    // 1. Remove by tag name (Angular component)
    document.querySelectorAll('paywall').forEach(el => el.remove());

    // 2. Remove by common classes/elements often used in their paywalls
    document.querySelectorAll('.paywall-callout-wrapper, .paywall-callout, .paywall-callout-wrapper paywall').forEach(el => el.remove());

    // 3. Enable scrolling if they disabled it
    if (document.body && document.body.style.overflow === 'hidden') {
        document.body.style.overflow = 'auto';
    }
    if (document.documentElement) {
        document.documentElement.style.overflow = 'auto';
    }
};

// Run immediately and via observer
removeOverlay();
new MutationObserver(removeOverlay).observe(document.documentElement, {
    childList: true,
    subtree: true
});
