package uz.sqb.crm.rrn.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import uz.sqb.crm.common.data.BaseUuidEntity;
import uz.sqb.crm.rrn.enums.ActivityState;

/**
 * Terminal sozlamasi: qaysi kassada turadi va qaysi tranzit hisobvaraq bilan ishlaydi.
 */
@Entity
@Table(name = "terminals")
@Getter
@Builder
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor(access = AccessLevel.PRIVATE)
public class TerminalEntity extends BaseUuidEntity {

    @Column(name = "terminal_no", nullable = false, length = 8)
    private String terminalNo;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "ref_terminal_type_id", nullable = false)
    private RefTerminalTypeEntity refTerminalType;

    @Column(name = "bxm", nullable = false, length = 5)
    private String bxm;

    @Column(name = "local_code", nullable = false, length = 10)
    private String localCode;

    @Column(name = "cash_code", nullable = false, length = 20)
    private String cashCode;

    @Column(name = "account", nullable = false, length = 20)
    private String account;

    @Enumerated(EnumType.STRING)
    @Column(name = "state", nullable = false, length = 20)
    private ActivityState state;

    public void activate() {
        this.state = ActivityState.ACTIVE;
    }

    public void deactivate() {
        this.state = ActivityState.INACTIVE;
    }
}
