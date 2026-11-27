package vn.rikkei.cinemabox;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import vn.rikkei.cinemabox.booking.BookingRequest;
import vn.rikkei.cinemabox.booking.BookingResponse;
import vn.rikkei.cinemabox.booking.BookingService;
import vn.rikkei.cinemabox.common.ResourceNotFoundException;
import vn.rikkei.cinemabox.payment.PaymentFailedException;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
class BookingTest {

    @Autowired
    private BookingService bookingService;

    @Test
    void datVeHopLe_traVe201_vaDuLieuDung() {
        BookingRequest request = new BookingRequest(1L, 1L, 2);
        BookingResponse response = bookingService.create(request);

        assertNotNull(response.id());
        assertEquals(1L, response.customerId());
        assertEquals(1L, response.showtimeId());
        assertEquals(2, response.quantity());
        assertEquals("CONFIRMED", response.status());
        assertNotNull(response.paymentRef());
        assertTrue(response.totalAmount() > 0);
    }

    @Test
    void khachKhongTonTai_nemResourceNotFoundException() {
        BookingRequest request = new BookingRequest(9999L, 1L, 2);
        assertThrows(ResourceNotFoundException.class, () -> bookingService.create(request));
    }

    @Test
    void suatChieuKhongTonTai_nemResourceNotFoundException() {
        BookingRequest request = new BookingRequest(1L, 9999L, 2);
        assertThrows(ResourceNotFoundException.class, () -> bookingService.create(request));
    }

    @Test
    void thanhToanBiTuChoi_duLieuHoanTac() {
        BookingRequest request = new BookingRequest(1L, 1L, 10);
        assertThrows(PaymentFailedException.class, () -> bookingService.create(request));
    }

    @Test
    void khachHangGold_giam10Giam() {
        BookingRequest request = new BookingRequest(1L, 1L, 1);
        BookingResponse response = bookingService.create(request);
        long expectedAmount = (long) (120000 * 0.9);
        assertEquals(expectedAmount, response.totalAmount());
    }
}
