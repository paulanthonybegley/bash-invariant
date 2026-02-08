package experiment;

import java.util.Map;
import java.util.HashMap;

public class RestClient {
    // Modeled Network State (Ghost Field / Helper for JML)
    public boolean networkReachable = true;

    // Modeled Server State
    public final Map<Integer, String> remoteResources = new HashMap<>();

    public static class RestException extends Exception {
        public int status;

        public RestException(int s) {
            status = s;
        }
    }

    public static class ConnectionException extends Exception {
    }

    /*
     * @
     * 
     * @ behavior success_200
     * 
     * @ requires networkReachable;
     * 
     * @ requires remoteResources.containsKey(id);
     * 
     * @ assignable \nothing;
     * 
     * @ ensures \result != null && \result.equals(remoteResources.get(id));
     * 
     * @
     * 
     * @ behavior fail_404
     * 
     * @ requires networkReachable;
     * 
     * @ requires !remoteResources.containsKey(id);
     * 
     * @ assignable \nothing;
     * 
     * @ signals (RestException e) e.status == 404;
     * 
     * @
     * 
     * @ behavior fail_network
     * 
     * @ requires !networkReachable;
     * 
     * @ assignable \nothing;
     * 
     * @ signals (ConnectionException) true;
     * 
     * @
     */
    public String get(int id) throws RestException, ConnectionException {
        if (!networkReachable) {
            throw new ConnectionException();
        }
        if (!remoteResources.containsKey(id)) {
            throw new RestException(404);
        }
        return remoteResources.get(id);
    }
}
