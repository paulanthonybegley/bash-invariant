package experiment;

import java.util.HashMap;
import java.util.Map;

public class SimpleDatabase {
    // The State
    public boolean available;
    public final Map<Integer, String> records;

    // Invariant: records is never null (Structural Integrity)
    /* @ public invariant records != null; @ */

    public SimpleDatabase() {
        this.available = true;
        this.records = new HashMap<>();
    }

    // --- Exceptions ---
    public static class DbUnavailableException extends Exception {
    }

    public static class DuplicateIdException extends Exception {
    }

    // --- Operations ---

    /*
     * @
     * 
     * @ behavior normal_behavior
     * 
     * @ requires available;
     * 
     * @ requires records.containsKey(id);
     * 
     * @ assignable \nothing;
     * 
     * @ ensures \result != null && \result.equals(records.get(id));
     * 
     * @ behavior failure_behavior_down
     * 
     * @ requires !available;
     * 
     * @ signals (DbUnavailableException) true;
     * 
     * @
     */
    public String get(int id) throws DbUnavailableException {
        if (!available) {
            throw new DbUnavailableException();
        }
        return records.get(id);
    }

    /*
     * @
     * 
     * @ behavior normal_insert
     * 
     * @ requires available;
     * 
     * @ requires !records.containsKey(id);
     * 
     * @ assignable records;
     * 
     * @ ensures records.containsKey(id) && records.get(id).equals(content);
     * 
     * @ ensures records.size() == \old(records.size()) + 1;
     * 
     * @
     * 
     * @ behavior fail_constraint
     * 
     * @ requires available;
     * 
     * @ requires records.containsKey(id);
     * 
     * @ assignable \nothing; // CRITICAL: Zero-Interference on Failure
     * 
     * @ signals (DuplicateIdException) true;
     * 
     * @
     * 
     * @ behavior fail_down
     * 
     * @ requires !available;
     * 
     * @ signals (DbUnavailableException) true;
     * 
     * @
     */
    public void insert(int id, String content) throws DbUnavailableException, DuplicateIdException {
        if (!available) {
            throw new DbUnavailableException();
        }
        if (records.containsKey(id)) {
            throw new DuplicateIdException();
        }
        records.put(id, content);
    }
}
