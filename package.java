package org.cpisf.model;

import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name = "departments")
@Getter @Setter @NoArgsConstructor
public class Department {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    private String code;
    private String name;
    private String tagline;
    @Column(columnDefinition = "TEXT")
    private String description;
}
