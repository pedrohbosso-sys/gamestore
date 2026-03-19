package com.pedrohbossosys.gamestore.Repository;

import org.springframework.data.repository.CrudRepository;

import com.pedrohbossosys.gamestore.Model.Game;

public interface GameRepository extends CrudRepository<Game, Integer> {
    
}
