package com.codegnan.service;

import java.util.List;

import com.codegnan.model.Note;

public interface NoteService {
    List<Note> getAllNotes();

    Note getNoteById(Long id);

    Note saveNote(Note note);

    void deleteNote(Long id);
}