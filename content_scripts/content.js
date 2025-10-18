const removePaywall = () => {
    // Target the specific paywall element that contains "reached your monthly limit"
    const paywall = document.querySelector('paywall');
    if (paywall && paywall.textContent.includes("reached your monthly limit")) {
        paywall.remove();
    }
};

// Observe changes in the DOM to detect the paywall
const observer = new MutationObserver(removePaywall);
observer.observe(document.body, { childList: true, subtree: true });
