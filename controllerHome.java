package org.cpisf.controller;

import lombok.RequiredArgsConstructor;
import org.cpisf.repository.DepartmentRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
@RequiredArgsConstructor
public class HomeController {
    private final DepartmentRepository departmentRepo;

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("departments", departmentRepo.findAll());
        return "index";
    }

    @GetMapping("/login")
    public String login() { return "login"; }
}
