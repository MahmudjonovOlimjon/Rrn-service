package uz.sqb.crm.rrn.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Table;
import java.time.LocalDate;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import uz.sqb.crm.common.data.BaseUuidEntity;
import uz.sqb.crm.rrn.enums.ActivityState;

/**
 * RRN nazoratida ishtirok etadigan modul.
 * id, is_deleted va audit ustunlari (created_by, created_at, ...) {@link BaseUuidEntity} dan keladi.
 */
@Entity
@Table(name = "modules")
@Getter
@Builder
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor(access = AccessLevel.PRIVATE)
public class ModuleEntity extends BaseUuidEntity {

    /** Modul kodi; o'chirilmagan modullar orasida takrorlanmaydi. */
    @Column(name = "code", nullable = false, length = 20)
    private String code;

    /** Qisqa nomi: ruscha. */
    @Column(name = "short_name_ru", nullable = false, length = 100)
    private String shortNameRu;

    /** Qisqa nomi: o'zbekcha, kirill. */
    @Column(name = "short_name_uzc", nullable = false, length = 100)
    private String shortNameUzc;

    /** Qisqa nomi: o'zbekcha, lotin. */
    @Column(name = "short_name_uz", nullable = false, length = 100)
    private String shortNameUz;

    /** Qisqa nomi: inglizcha. */
    @Column(name = "short_name_en", nullable = false, length = 100)
    private String shortNameEn;

    /** To'liq nomi: ruscha. */
    @Column(name = "full_name_ru", nullable = false, length = 200)
    private String fullNameRu;

    /** To'liq nomi: o'zbekcha, kirill. */
    @Column(name = "full_name_uzc", nullable = false, length = 200)
    private String fullNameUzc;

    /** To'liq nomi: o'zbekcha, lotin. */
    @Column(name = "full_name_uz", nullable = false, length = 200)
    private String fullNameUz;

    /** To'liq nomi: inglizcha. */
    @Column(name = "full_name_en", nullable = false, length = 200)
    private String fullNameEn;

    @Enumerated(EnumType.STRING)
    @Column(name = "state", nullable = false, length = 20)
    private ActivityState state;

    /** Nofaol qilish sababi. */
    @Column(name = "reason", length = 200)
    private String reason;

    /** Shu sanagacha nofaol; null - muddatsiz. */
    @Column(name = "inactive_until")
    private LocalDate inactiveUntil;

    public void activate() {
        this.state = ActivityState.ACTIVE;
        this.reason = null;
        this.inactiveUntil = null;
    }

    public void deactivate(String reason, LocalDate until) {
        this.state = ActivityState.INACTIVE;
        this.reason = reason;
        this.inactiveUntil = until;
    }
}
