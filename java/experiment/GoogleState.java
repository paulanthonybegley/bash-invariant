package experiment;

import java.awt.Point;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Random;

public class GoogleState {
    private List<Point> uiElements;
    private final List<SearchResult> searchResults;

    public GoogleState(List<Point> uiElements, List<SearchResult> searchResults) {
        this.uiElements = new ArrayList<>(uiElements);
        this.searchResults = Collections.unmodifiableList(new ArrayList<>(searchResults));
    }

    /* @ assignable uiElements; @ */
    public void applyAntigravityEffect() {
        // Randomize UI element positions (Chaos)
        Random random = new Random();
        for (int i = 0; i < uiElements.size(); i++) {
            uiElements.set(i, new Point(random.nextInt(100), random.nextInt(100)));
        }
    }

    /* @ assignable uiElements; @ */
    public void applyWindEffect(int strength) {
        // Deterministic drift (Wind)
        for (int i = 0; i < uiElements.size(); i++) {
            Point p = uiElements.get(i);
            uiElements.set(i, new Point(p.x + strength, p.y));
        }
    }

    /* @ assignable uiElements; @ */
    public void applyCrashEffect() {
        // System Failure (Crash)
        // Attempting to wipe the search results
        // This violates the conceptual Zero-Interference Property
        try {
            searchResults.clear();
        } catch (UnsupportedOperationException e) {
            System.out.println("Runtime Defense: " + e.getClass().getSimpleName() + " prevented data loss!");
        }
    }

    public List<SearchResult> getSearchResults() {
        return searchResults;
    }

    public List<Point> getUiElements() {
        return new ArrayList<>(uiElements); // Return copy to protect internal state
    }

    public static void main(String[] args) {
        List<Point> points = new ArrayList<>();
        points.add(new Point(10, 10));
        points.add(new Point(20, 20));

        List<SearchResult> results = new ArrayList<>();
        results.add(new SearchResult("Lean 4", "https://leanprover.github.io/"));

        GoogleState state = new GoogleState(points, results);

        System.out.println("Before Forces:");
        System.out.println("UI: " + state.getUiElements());
        System.out.println("Search: " + state.getSearchResults());

        state.applyAntigravityEffect();

        System.out.println("\nAfter Antigravity (Chaos):");
        System.out.println("UI: " + state.getUiElements());
        System.out.println("Search: " + state.getSearchResults());

        state.applyWindEffect(10);

        System.out.println("\nAfter Wind (Drift +10x):");
        System.out.println("UI: " + state.getUiElements());
        System.out.println("Search: " + state.getSearchResults());

        System.out.println("\nAttempting Crash (Data Wipe)...");
        state.applyCrashEffect();

        System.out.println("Final State:");
        System.out.println("Search: " + state.getSearchResults());
    }
}
