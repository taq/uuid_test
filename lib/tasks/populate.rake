# script para popular e medir
# lib/tasks/populate.rake
require 'benchmark'

namespace :populate do
  desc "Popula tabelas com dados de teste e executa benchmarks"
  task run: :environment do
    records = 10_000

    User.delete_all
    Person.delete_all

    Benchmark.bm do |bm|
      bm.report("users") do
        print "Inserindo #{records} usuários ... "
        records.times { User.create(name: "new record") }
        print "terminado.\n"
      end

      bm.report("people") do
        print "Inserindo #{records} pessoas ..."
        records.times { Person.create(name: "new record") }
        print "terminado.\n"
      end
    end
  end
end
