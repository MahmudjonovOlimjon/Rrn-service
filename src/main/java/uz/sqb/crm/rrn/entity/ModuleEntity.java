package uz.sqb.crm.rrn.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "modules")
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class ModuleEntity extends BaseUuidEntity {

}
