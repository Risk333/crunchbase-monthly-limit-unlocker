const removePaywall = () => {
    const paywall = document.querySelector('paywall');
    if (paywall) {
        paywall.remove();
    }
};

// Observe changes in the DOM to detect the paywall
const observer = new MutationObserver(removePaywall);
observer.observe(document.body, { childList: true, subtree: true });
