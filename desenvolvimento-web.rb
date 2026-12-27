#!/usr/bin/env ruby

require 'pg'
require 'sinatra'
require 'digest'

logado = false
idSessao = nil

enable :sessions

class Conta
    attr_accessor :id
    attr_accessor :nome
    attr_accessor :email
    attr_accessor :senha

    def initialize(id, nome, email, senha)
        @id = id
        @nome = nome
        @email = email
        @senha = senha
    end

    def getId()
        return id
    end

    def getNome()
        return @nome
    end

    def setNome(nome)
        @nome = nome
    end

    def getEmail()
        return @email
    end

    def setEmail(email)
        @email = email
    end

    def getSenha()
        return @senha
    end

    def setSenha(senha)
        @senha = senha
    end

    def to_s()
        return "Usuario[#{@id},#{@nome},#{@email}]"
    end
end

class ContaDAO
    def conecta()
        conn = PG.connect(dbname: 'postgres', user: 'postgres', password: 'postgres', host: 'localhost', port: '5432')
        conn.exec('CREATE TABLE IF NOT EXISTS contas(id SERIAL NOT NULL PRIMARY KEY, nome VARCHAR NOT NULL, email VARCHAR NOT NULL, senha VARCHAR NOT NULL);')

        return conn
    end

    def insere(nome, email, senha)
        conecta().exec("INSERT INTO contas(nome, email, senha) VALUES($1, $2, MD5($3));", [nome, email, senha])
    end

    def getId(email, senha)
        conecta().exec("SELECT id FROM contas WHERE email = $1 AND senha = MD5($2) LIMIT 1", [email, senha]) do |resultado|
            if resultado != nil and resultado.ntuples > 0
                return resultado[0]['id']
            else
                return nil
            end
        end
    end

    def getNome(id)
        conecta().exec("SELECT nome FROM contas WHERE id = $1 LIMIT 1", [id]) do |resultado|
            if resultado != nil and resultado.ntuples > 0  
                return resultado[0]['nome']
            else
                return nil
            end
        end
    end

    def atualiza(id, nome, email, senha)
        conecta().exec("UPDATE contas SET nome = $1, email = $2, senha = MD5($3) WHERE id = $4", [nome, email, senha, id])
    end

    def exclui(id)
        conecta().exec("DELETE FROM contas WHERE id = $1", [id])
    end

    def to_object(id, nome, email, senha)
        return Conta.new(id, nome, email, senha)
    end
end

get '/login' do
    erb :login
end

post '/login' do
    email = params['email']
    senha = params['senha']

    dao = ContaDAO.new()
    
    id = dao.getId(email, senha)
    
    if id == nil
        erb :login
    else
        session[:nome] = dao.getNome(id)
        session[:logado] = true
        session[:id] = id
        session[:email] = email
        session[:senha] = senha

        redirect '/index'
    end
end

post '/cadastro' do
    nome = params['nome']
    email = params['email']
    senha = params['senha']

    dao = ContaDAO.new()

    id = dao.getId(email, senha)

    if id != nil
        erb :login
    else
        dao.insere(nome, email, senha)

        session[:nome] = nome
        session[:logado] = true
        session[:id] = id
        session[:email] = email
        session[:senha] = senha

        redirect '/index'
    end
end

get '/index' do
    if session[:logado] == nil
        redirect '/login'
    else
        erb :index
    end
end

get '/logout' do
    session[:logado] = nil
    session[:id] = nil
    session[:email] = nil
    session[:senha] = nil

    redirect '/login'
end

get '/exclui' do
    dao = ContaDAO.new()
    
    dao.exclui(session[:id])

    session[:logado] = nil
    session[:id] = nil
    session[:email] = nil
    session[:senha] = nil

    redirect '/login'
end