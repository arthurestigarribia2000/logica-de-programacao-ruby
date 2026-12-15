puts "== LISTA DE FRUTAS =="

frutas = ["morango", "maracuja", "limao"] # Lista ou array

puts frutas.to_s # Mostra o array

puts frutas.size # Retorna o tamanho da lista

puts frutas[0].to_s # Os índices variam de 0 a frutas.size - 1

frutas.append("abacate") # Adiciona o elemento ao final da lista

puts frutas.size

frutas.append("uva")

puts frutas.size

frutas.delete_at(4) # Remove o elemento na posição indicada

puts frutas.size


puts "== REGISTRO DE MÚSICA =="

musica = {
   titulo: "In The End",
   artista: "Linkin Park",
   album: "Hybrid Theory"
} # Dicionário ou hash

puts musica[:artista] # Retorna o atributo do hash
