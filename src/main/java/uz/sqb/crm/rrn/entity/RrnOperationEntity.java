package uz.sqb.crm.rrn.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.time.Instant;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import uz.sqb.crm.common.data.BaseUuidEntity;
import uz.sqb.crm.rrn.enums.OperationState;

/**
 * RRN reyestri: har bir RRN va u bilan nima bo'lgani.
 */
@Entity
@Table(name = "rrn_operations")
@Getter
@Builder
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor(access = AccessLevel.PRIVATE)
public class RrnOperationEntity extends BaseUuidEntity {

    @Column(name = "rrn", nullable = false, length = 12)
    private String rrn;

    @Column(name = "operated_at", nullable = false)
    private Instant operatedAt;

    @Column(name = "bxm", nullable = false, length = 5)
    private String bxm;

    @Column(name = "local_code", nullable = false, length = 10)
    private String localCode;

    @Column(name = "cash_code", nullable = false, length = 20)
    private String cashCode;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "module_id")
    private ModuleEntity module;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "ref_terminal_type_id", nullable = false)
    private RefTerminalTypeEntity refTerminalType;

    @Column(name = "terminal_no", length = 8)
    private String terminalNo;

    @Column(name = "amount", nullable = false, precision = 19, scale = 2)
    private BigDecimal amount;

    @Enumerated(EnumType.STRING)
    @Column(name = "state", nullable = false, length = 20)
    private OperationState state;

    @Column(name = "by_exception", nullable = false)
    private boolean byException;

    @Column(name = "cashier", nullable = false, length = 100)
    private String cashier;

    public void changeState(OperationState newState) {
        this.state = newState;
    }
}
