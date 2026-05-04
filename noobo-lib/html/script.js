window.addEventListener('message', function(event) {
    if (event.data.type === 'copyToClipboard') {
        navigator.clipboard.writeText(event.data.text).then(function() {
            console.log('Copied to clipboard');
        });
    }
});
