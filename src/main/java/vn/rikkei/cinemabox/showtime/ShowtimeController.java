package vn.rikkei.cinemabox.showtime;

import org.springframework.web.bind.annotation.*;
import vn.rikkei.cinemabox.movie.MovieResponse;
import vn.rikkei.cinemabox.movie.MovieService;

import java.util.List;

@RequestMapping("/api/showtime")
public class ShowtimeController {

    private final ShowtimeService showtimeService;

    public ShowtimeController(ShowtimeService showtimeService) {
        this.showtimeService = showtimeService;
    }

    /** GET /api/showtime/1 */
    @GetMapping("/{id}")
    public ShowtimeResponse getById(@PathVariable Long id) {
        return showtimeService.getById(id);
    }

    /** GET /api/movies  hoặc  GET /api/movies?genre=ACTION */
//    @GetMapping
//    public List<ShowtimeResponse> list(@RequestParam(required = false) String genre) {
//        return movieService.list(genre);
//    }

}