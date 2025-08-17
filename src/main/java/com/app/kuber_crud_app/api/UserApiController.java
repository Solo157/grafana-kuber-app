package com.app.kuber_crud_app.api;

import com.app.kuber_crud_app.repository.User;
import com.app.kuber_crud_app.service.UserService;
import lombok.RequiredArgsConstructor;
import lombok.val;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RequiredArgsConstructor
@RestController
@RequestMapping("/user")
public class UserApiController {

    private final UserService userService;
    private final Random random = new Random(42);


    @GetMapping("/api/a")
    public String method1() throws InterruptedException {
        return doSomething("method1", 0, 300);
    }

    @GetMapping("/api/b")
    public String method2() throws InterruptedException {
        return doSomething("method2", 200, 400);
    }

    private String doSomething(String res, Integer from, Integer to) throws InterruptedException {
        var timeout = random.nextLong(from, to);
        Thread.sleep(timeout);
        var error = random.nextInt(10);
        if (error > 8) throw new  RuntimeException("Error " + error);
        return res + ":" + timeout;
    }


    @GetMapping("/health")
    public ResponseEntity<Map<String, String>> met() {
        return ResponseEntity.status(HttpStatus.OK).body(Map.of("status", "OK"));
    }

    @GetMapping
    public List<User> getAllUsers() {
        return userService.getAllUsers();
    }

    @PostMapping
    public ResponseEntity<User> createUser(@RequestBody User user) {
        User created = userService.createUser(user);
        return ResponseEntity.ok(created);
    }

    @GetMapping("/{userId}")
    public ResponseEntity<User> getUserById(@PathVariable Long userId) {
        return userService.getUserById(userId)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PutMapping("/{userId}")
    public ResponseEntity<User> updateUser(@PathVariable Long userId, @RequestBody User updatedUser) {
        return userService.updateUser(userId, updatedUser)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{userId}")
    public ResponseEntity<Void> deleteUser(@PathVariable Long userId) {
        boolean deleted = userService.deleteUser(userId);
        return deleted
                ? ResponseEntity.noContent().build()
                : ResponseEntity.notFound().build();
    }

}
