# Decisão: Maioridade penal no Brasil

puts "== MAIORIDADE PENAL =="

idade = gets.chomp.to_i() # Entrada de dados convertida para inteiro

if idade < 0
	puts "Idade inválida. " # puts = saída de dados
elsif idade < 18
	puts "Menor de idade. "
else
	puts "Maior de idade. "
end

# Repetição: Tabuada multiplicativa

puts "== TABUADA =="

numero = gets.chomp.to_i()

contador = 0

while contador <= 10
	resultado = contador * numero

	puts contador.to_s() + " * " + numero.to_s() + " = " + resultado.to_s() # to_s converte para texto entre aspas duplas (string)
end

# Função: Calculadora de porcentagem

puts "== PORCENTAGEM =="

def porcentagem(taxa, valor)
	return (taxa.to_f() / 100) * valor.to_f() # to_f() converte para decimal (ponto flutuante)
end

def aumento(taxa, valor_inicial)
	return taxa.to_f() + porcentagem(taxa, valor_inicial)
end

def desconto(taxa, valor_inicial)
	return aumento(-taxa.to_f(), valor_inicial)
end

taxa = 30
valor = 500

r0 = porcentagem(taxa, valor)
r1 = aumento(taxa, valor)
r2 = desconto(taxa, valor)

puts "Porcentagem: " + r0.to_s()
puts "Aumento: " + r1.to_s()
puts "Desconto: " + r2.to_s()
