package com.tarefas.controller;

import com.tarefas.model.Tarefa;
import com.tarefas.repository.TarefaRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.net.URI;
import java.util.List;

@RestController
@RequestMapping("/tarefas")
public class TarefaController {

    private final TarefaRepository repo;
    public TarefaController(TarefaRepository repo){ this.repo = repo; }

    @PostMapping
    public ResponseEntity<Tarefa> criar(@RequestBody Tarefa tarefa){
        Tarefa salvo = repo.save(tarefa);
        return ResponseEntity.created(URI.create("/tarefas/" + salvo.getId())).body(salvo);
    }

    @GetMapping
    public List<Tarefa> listar(){ return repo.findAll(); }

    @GetMapping("/{id}")
    public ResponseEntity<Tarefa> buscar(@PathVariable Long id){
        return repo.findById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PutMapping("/{id}")
    public ResponseEntity<Tarefa> atualizar(@PathVariable Long id, @RequestBody Tarefa tarefa){
        return repo.findById(id).map(existing -> {
            existing.setNome(tarefa.getNome());
            existing.setDataEntrega(tarefa.getDataEntrega());
            existing.setResponsavel(tarefa.getResponsavel());
            Tarefa atualizado = repo.save(existing);
            return ResponseEntity.ok(atualizado);
        }).orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> remover(@PathVariable Long id){
        return repo.findById(id).map(t -> {
            repo.deleteById(id);
            return ResponseEntity.noContent().<Void>build();
        }).orElse(ResponseEntity.notFound().build());
    }
}
