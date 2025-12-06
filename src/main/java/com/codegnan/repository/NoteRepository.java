package com.codegnan.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.codegnan.model.Note;

public interface NoteRepository extends JpaRepository<Note, Long> {

}