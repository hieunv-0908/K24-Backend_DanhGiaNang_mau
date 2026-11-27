package vn.rikkei.cinemabox.showtime;

import vn.rikkei.cinemabox.movie.Movie;

import java.time.LocalDateTime;

public record ShowtimeResponse(
        Long id,
        String movieTitle,
        String roomName,
        LocalDateTime startTime,
        Long price,
        int availableSeats) {

    public static ShowtimeResponse from(Showtime s) {
        return new ShowtimeResponse(s.getId(), s.getMovie().getTitle(), s.getRoom().getName(), s.getStartTime(), s.getPrice(), s.getAvailableSeats());
    }
}