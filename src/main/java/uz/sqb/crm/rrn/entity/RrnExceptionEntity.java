package uz.sqb.crm.rrn.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.time.Instant;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import uz.sqb.crm.common.data.BaseUuidEntity;
import uz.sqb.crm.rrn.enums.ExceptionCriterion;

/**
 * Istisno: mezonga tushgan operatsiya RRN tekshiruvisiz o'tadi.
 */
@Entity
@Table(name = "rrn_exceptions")
@Getter
@Builder
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor(access = AccessLevel.PRIVATE)
public class RrnExceptionEntity extends BaseUuidEntity {

    @Enumerated(EnumType.STRING)
    @Column(name = "criterion", nullable = false, length = 20)
    private ExceptionCriterion criterion;

    /** Mezon qiymati: BXM kodi, kassa, RRN yoki hisobvaraq. */
    @Column(name = "value", nullable = false, length = 20)
    private String value;

    @Column(name = "bxm", length = 5)
    private String bxm;

    @Column(name = "local_code", length = 10)
    private String localCode;

    @Column(name = "cash_code", length = 20)
    private String cashCode;

    @Column(name = "amount_limit", precision = 19, scale = 2)
    private BigDecimal amountLimit;

    @Column(name = "starts_at", nullable = false)
    private Instant startsAt;

    @Column(name = "ends_at")
    private Instant endsAt;

    @Column(name = "reason", nullable = false, length = 500)
    private String reason;

    @Column(name = "cancelled", nullable = false)
    private boolean cancelled;

    public void cancel() {
        this.cancelled = true;
    }
}
