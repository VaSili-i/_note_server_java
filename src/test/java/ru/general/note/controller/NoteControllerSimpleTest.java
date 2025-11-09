package ru.general.note.controller;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
class NoteControllerSimpleTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void getAll_ShouldReturnOk() throws Exception {
        mockMvc.perform(get("/note"))
                .andExpect(status().isOk());
    }

    @Test
    void getNoteById_ShouldReturnOk() throws Exception {
        mockMvc.perform(get("/note/1/"))
                .andExpect(status().isOk());
    }

    @Test
    void getForToday_ShouldReturnOk() throws Exception {
        mockMvc.perform(get("/note/today"))
                .andExpect(status().isOk());
    }

    @Test
    void getForTomorrow_ShouldReturnOk() throws Exception {
        mockMvc.perform(get("/note/tomorrow"))
                .andExpect(status().isOk());
    }

    @Test
    void getAllDefault_ShouldReturnOk() throws Exception {
        mockMvc.perform(get("/note/default"))
                .andExpect(status().isOk());
    }

    @Test
    void addNote_ShouldReturnOk() throws Exception {
        String noteJson = """
            {
                "name": "Test Note",
                "results": "Test Results",
                "isDone": false
            }
            """;

        mockMvc.perform(post("/note")
                        .contentType("application/json")
                        .content(noteJson))
                .andExpect(status().isOk());
    }

    @Test
    void deleteNote_ShouldReturnOk() throws Exception {
        mockMvc.perform(delete("/note/1"))
                .andExpect(status().isOk());
    }

    @Test
    void doneNote_ShouldReturnOk() throws Exception {
        mockMvc.perform(put("/note/done/1"))
                .andExpect(status().isOk());
    }

    @Test
    void updateNote_ShouldReturnOk() throws Exception {
        String noteJson = """
            {
                "id": 1,
                "name": "Updated Note",
                "results": "Updated Results",
                "isDone": true
            }
            """;

        mockMvc.perform(put("/note")
                        .contentType("application/json")
                        .content(noteJson))
                .andExpect(status().isOk());
    }
}
