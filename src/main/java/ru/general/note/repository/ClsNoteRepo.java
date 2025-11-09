package ru.general.note.repository;

import lombok.Data;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import ru.general.note.model.ClsNote;

import java.sql.Time;
import java.time.LocalDateTime;
import java.util.Date;
import java.util.List;


@Repository
public interface ClsNoteRepo extends CrudRepository<ClsNote, Long> {
    List<ClsNote> findAllByOrderByIdAsc();

    List<ClsNote> findByIsDefault(boolean isDefault);

    List<ClsNote> findByDateStartBetweenAndIsDeletedOrderByTimeStart(
            Date timeStart,
            Date timeEnd,
            boolean isDeleted
    );


        @Query(value = "SELECT * FROM get_filter_note(" +
                ":p_search_name_result, :p_id_priority, :p_id_complexity, :p_id_purpose, " +
                ":p_date_start, :p_date_before_start, :p_date_after_start, " +
                ":p_time_start, :p_time_before_start, :p_time_after_start, " +
                ":p_deadline, :p_before_deadline, :p_after_deadline, " +
                ":p_is_default, :p_is_done, :p_is_suspended, :p_is_deleted)",
                nativeQuery = true)
        List<ClsNote> getFilteredNote(
                @Param("p_search_name_result") String searchNameResult,
                @Param("p_id_priority") Long idPriority,
                @Param("p_id_complexity") Long idComplexity,
                @Param("p_id_purpose") Long idPurpose,
                @Param("p_date_start") LocalDateTime dateStart,
                @Param("p_date_before_start") LocalDateTime dateBeforeStart,
                @Param("p_date_after_start") LocalDateTime dateAfterStart,
                @Param("p_time_start") Time timeStart,
                @Param("p_time_before_start") Time timeBeforeStart,
                @Param("p_time_after_start") Time timeAfterStart,
                @Param("p_deadline") Time deadline,
                @Param("p_before_deadline") Time beforeDeadline,
                @Param("p_after_deadline") Time afterDeadline,
                @Param("p_is_default") Boolean isDefault,
                @Param("p_is_done") Boolean isDone,
                @Param("p_is_suspended") Boolean isSuspended,
                @Param("p_is_deleted") Boolean isDeleted
        );
}
