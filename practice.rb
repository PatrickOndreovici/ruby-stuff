require 'thread'

counter = [0]
mutex = Mutex.new


def increment(n, counter, mutex)
  n.times do
    mutex.synchronize do
      counter[0] += 1
    end
  end
end

threads = []
threads << Thread.new {increment(100, counter, mutex)}
threads << Thread.new {increment(100, counter, mutex)}
threads.push(Thread.new {increment(100, counter, mutex)})

threads.each(&:join)


puts "Counter: #{counter[0]}"
