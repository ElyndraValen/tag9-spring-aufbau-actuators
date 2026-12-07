package de.javafleet.actuator.custom;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/** Erzeugt Datenbank-Queries, die unter /actuator/database-queries sichtbar werden. */
@RestController
@RequestMapping("/api/notes")
public class NoteController {

    private final NoteRepository noteRepository;

    public NoteController(NoteRepository noteRepository) {
        this.noteRepository = noteRepository;
    }

    @GetMapping
    public List<Note> all() {
        return noteRepository.findAll();
    }

    @PostMapping
    public Note create(@RequestParam(defaultValue = "Hallo Actuator") String text) {
        return noteRepository.save(new Note(text));
    }
}
