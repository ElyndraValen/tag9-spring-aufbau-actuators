package de.javafleet.actuator.custom;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class DatabaseQueryTrackerTest {

    @Test
    void aggregatesPerQueryAndResets() {
        DatabaseQueryTracker tracker = new DatabaseQueryTracker();
        tracker.recordQuery("NoteRepository", "findAll", 10, true);
        tracker.recordQuery("NoteRepository", "findAll", 30, false);
        tracker.recordQuery("NoteRepository", "save", 5, true);

        var slowest = tracker.getQueryStatistics().get(0);
        assertEquals(new DatabaseQueryTracker.QueryStats("NoteRepository.findAll", 2, 1, 20.0, 30), slowest);
        assertEquals(2, tracker.getQueryStatistics().size());

        tracker.reset();
        assertTrue(tracker.getQueryStatistics().isEmpty());
    }
}
