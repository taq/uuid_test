# Script para popular e testar
# lib/tasks/benchmark.rake
namespace :benchmark do
  desc "Roda EXPLAIN ANALYZE nas queries"
  task explain: :environment do
    puts "\nUser (UUIDv4) - Últimos 10 registros"
    result = ActiveRecord::Base.connection.execute(
      "EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM users ORDER BY created_at DESC LIMIT 1000"
    )
    puts result.values.flatten.join("\n")

    puts "\nPerson (UUIDv7) - Últimos 10 registros"
    result = ActiveRecord::Base.connection.execute(
      "EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM people ORDER BY created_at DESC LIMIT 1000"
    )
    puts result.values.flatten.join("\n")

    puts "\n"
    puts "\nUser (UUIDv4) - Busca por ID"
    id = User.first.id
    result = ActiveRecord::Base.connection.execute(
      "EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM users WHERE id = '#{id}'"
    )
    puts result.values.flatten.join("\n")

    puts "\nPerson (UUIDv7) - Busca por ID"
    id = Person.first.id
    result = ActiveRecord::Base.connection.execute(
      "EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM people WHERE id = '#{id}'"
    )
    puts result.values.flatten.join("\n")
  end

  desc "Mostra fragmentação dos índices"
  task index_stats: :environment do
    query = <<-SQL
    SELECT
      schemaname,
      relname as tablename,
      indexrelname as indexname,
      pg_size_pretty(pg_relation_size(indexrelid)) as index_size,
      idx_scan as index_scans
    FROM pg_stat_user_indexes
    WHERE schemaname = 'public'
    AND (relname = 'users' OR relname = 'people')
    ORDER BY relname, indexrelname;
    SQL

    result = ActiveRecord::Base.connection.execute(query)

    puts "\nEstatísticas dos índices:"
    puts "-" * 80
    result.each do |row|
      puts "Tabela: #{row['tablename']}"
      puts "  Índice: #{row['indexname']}"
      puts "  Tamanho: #{row['index_size']}"
      puts "  Scans: #{row['index_scans']}"
      puts
    end
  end
end
