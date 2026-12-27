package uz.sqb.crm.rrn.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import uz.sqb.crm.common.data.BaseUuidEntity;

/**
 * Terminal va modul bog'lanishi: bitta terminal bir nechta modulga xizmat qiladi.
 */
@Entity
@Table(name = "terminals_module")
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class TerminalModuleEntity extends BaseUuidEntity {

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "terminal_id", nullable = false)
    private TerminalEntity terminal;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "module_id", nullable = false)
    private ModuleEntity module;

    public TerminalModuleEntity(TerminalEntity terminal, ModuleEntity module) {
        this.terminal = terminal;
        this.module = module;
    }
}
