require 'set'
require 'pqueue'

class GraphNode
  attr_accessor :id, :neighbors

  def initialize(id)
    @id = id
    @neighbors = []
  end

  def add_edge(neighbor, weight)
    @neighbors << [neighbor, weight]
  end
end

class Graph
  attr_accessor :nodes

  def initialize
    @nodes = []
  end

  def add_node(id)
    node = GraphNode.new(id)
    @nodes << node
    node
  end
end


def dijkstra(start_node)
  distances = Hash.new(Float::INFINITY)
  distances[start_node.id] = 0

  queue = PQueue.new {|a, b| a[0] < b[0]}

  queue.push [0, start_node]

  until queue.empty?
    current_distance, current_node = queue.pop

    current_node.neighbors.each do |neighbor, weight|
      new_distance = current_distance + weight
      if new_distance < distances[neighbor.id]
        distances[neighbor.id] = new_distance
        queue.push [new_distance, neighbor]
      end
    end
  end

  distances
end


graph = Graph.new
a = graph.add_node(1)
b = graph.add_node(2)
c = graph.add_node(3)
d = graph.add_node(4)
e = graph.add_node(5)

a.add_edge(b, 4)
a.add_edge(c, 2)
b.add_edge(c, 5)
b.add_edge(d, 10)
c.add_edge(d, 3)
c.add_edge(e, 7)
d.add_edge(e, 1)


puts dijkstra a