        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // WebSocket logic for real-time alerts
        const protocol = window.location.protocol === 'https:' ? 'wss:' : 'ws:';
        const wsUrl = protocol + '//' + window.location.host + '${pageContext.request.contextPath}/alerts';
        
        let ws;
        let displayedAlerts = new Set();
        
        function connect() {
            ws = new WebSocket(wsUrl);
            ws.onmessage = function(event) {
                const message = event.data;
                
                if (displayedAlerts.has(message)) {
                    return;
                }
                displayedAlerts.add(message);
                
                const id = 'alert-' + Math.random().toString(36).substr(2, 9);
                const alertHtml = `
                    <div id="` + id + `" class="alert alert-warning alert-dismissible fade show shadow" role="alert">
                      <strong><i class="bi bi-exclamation-triangle-fill"></i> Alert!</strong> ` + message + `
                      <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>`;
                document.getElementById('alert-container').insertAdjacentHTML('beforeend', alertHtml);

                // Auto dismiss after 10 seconds
                setTimeout(() => {
                    const el = document.getElementById(id);
                    if (el) {
                        try {
                            const bsAlert = new bootstrap.Alert(el);
                            bsAlert.close();
                            // If we want new fresh alerts to show next time the backend sends them (after its cooldown):
                            displayedAlerts.delete(message);
                        } catch (e) {
                            el.remove();
                        }
                    }
                }, 10000);
            };
            ws.onclose = function(e) {
                console.log('Socket is closed. Reconnect will be attempted in 5 second.', e.reason);
                setTimeout(function() { connect(); }, 5000);
            };
            ws.onerror = function(err) {
                console.error('Socket encountered error: ', err.message, 'Closing socket');
                ws.close();
            };
        }
        
        // Initialize socket if user is logged in (not on login page)
        if(window.location.pathname.indexOf('/login') === -1) {
            connect();
        }
    </script>
</body>
</html>
