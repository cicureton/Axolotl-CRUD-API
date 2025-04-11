package com.example.axolotl_api;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

/**
 * AxolotlController.java.
 * MVC Controller for Axolotl objects.
 */
@Controller
@RequestMapping("/axolotls")
public class AxolotlController {

    @Autowired
    private AxolotlService service;

    /**
     * List all axolotls.
     * http://localhost:8080/axolotls/all
     */
    @GetMapping("/all")
    public String getAll(Model model) {
        model.addAttribute("axolotlList", service.getAll());
        model.addAttribute("title", "All Axolotls");
        return "animal-list";
    }

    /**
     * Get one axolotl by ID.
     * http://localhost:8080/axolotls/{id}
     */
    @GetMapping("/{id}")
    public String getById(@PathVariable Long id, Model model) {
        model.addAttribute("axolotl", service.getById(id));
        model.addAttribute("title", "Axolotl #: " + id);
        return "animal-details";
    }

    /**
     * Search axolotls by name.
     * http://localhost:8080/axolotls/name?search={name}
     */
    @GetMapping("/name")
    public String searchByName(@RequestParam(name = "search", defaultValue = "") String name, Model model) {
        model.addAttribute("axolotlList", service.searchByName(name));
        model.addAttribute("title", "Search Results for: " + name);
        model.addAttribute("searching", true);
        return "animal-list";
    }

    /**
     * Filter axolotls by color.
     * http://localhost:8080/axolotls/color?search=white
     */
    @GetMapping("/color")
    public String getByColor(@RequestParam(name = "search", defaultValue = "") String color, Model model) {
        model.addAttribute("axolotlList", service.getByColor(color));
        model.addAttribute("title", "Axolotls of Color: " + color);
        return "animal-list";
    }

    /**
     * Show form to create a new axolotl.
     * http://localhost:8080/axolotls/createForm
     */
    @GetMapping("/createForm")
    public String showCreateForm(Model model) {
        Axolotl axolotl = new Axolotl();
        model.addAttribute("axolotl", axolotl);
        model.addAttribute("title", "Create New Axolotl");
        return "animal-create";
    }

    /**
     * Add a new axolotl.
     * http://localhost:8080/axolotls/new
     */
    @PostMapping("/new")
    public String addNew(Axolotl axolotl) {
        service.save(axolotl);
        return "redirect:/axolotls/all";
    }

    /**
     * Show form to update an axolotl.
     * http://localhost:8080/axolotls/update/{id}
     */
    @GetMapping("/update/{id}")
    public String showUpdateForm(@PathVariable Long id, Model model) {
        model.addAttribute("axolotl", service.getById(id));
        model.addAttribute("title", "Update Axolotl");
        return "animal-update";
    }

    /**
     * Update an existing axolotl.
     * http://localhost:8080/axolotls/update/{id}
     */
    @PostMapping("/update/{id}")
    public String update(@PathVariable Long id, Axolotl axolotl) {
        axolotl.setId(id);
        service.save(axolotl);
        return "redirect:/axolotls/" + id;
    }

    /**
     * Delete an axolotl.
     * http://localhost:8080/axolotls/delete/{id}
     */
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        service.delete(id);
        return "redirect:/axolotls/all";
    }
}
