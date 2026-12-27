package uz.sqb.crm.rrn.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Table;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import uz.sqb.crm.common.data.BaseUuidEntity;
import uz.sqb.crm.rrn.enums.ActivityState;

/**
 * Terminal turi (UZCARD, HUMO, WAY) ma'lumotnomasi.
 */
@Entity
@Table(name = "ref_terminals_type")
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class RefTerminalTypeEntity extends BaseUuidEntity {

    @Column(name = "code", nullable = false, length = 20)
    private String code;

    @Enumerated(EnumType.STRING)
    @Column(name = "state", nullable = false, length = 20)
    private ActivityState state;

    /** Yangi tur faol holatda ochiladi; MapStruct so'rovdan entity'ni shu konstruktor orqali yaratadi. */
    public RefTerminalTypeEntity(String code) {
        this.code = code;
        this.state = ActivityState.ACTIVE;
    }

    public boolean isActive() {
        return state == ActivityState.ACTIVE;
    }

    public void activate() {
        this.state = ActivityState.ACTIVE;
    }

    public void deactivate() {
        this.state = ActivityState.INACTIVE;
    }
}
