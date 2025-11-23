# Node class
class Node
  attr_accessor :value, :next_node

  def initialize(value = nil, next_node = nil)
    @value = value
    @next_node = next_node
  end
end


# LinkedList class
class LinkedList
  def initialize
    @head = nil
  end

  # Add to end
  def append(value)
    new_node = Node.new(value)
    return @head = new_node if @head.nil?

    tail.next_node = new_node
  end

  # Add to start
  def prepend(value)
    @head = Node.new(value, @head)
  end

  # Total size
  def size
    count = 0
    current = @head
    while current
      count += 1
      current = current.next_node
    end
    count
  end

  # First node
  def head
    @head
  end

  # Last node
  def tail
    current = @head
    return nil if current.nil?

    current = current.next_node while current.next_node
    current
  end

  # Node at index
  def at(index)
    current = @head
    i = 0
    while current && i < index
      current = current.next_node
      i += 1
    end
    current
  end

  # Remove last
  def pop
    return nil if @head.nil?
    return @head = nil if @head.next_node.nil?

    current = @head
    current = current.next_node while current.next_node&.next_node
    current.next_node = nil
  end

  # Contains value?
  def contains?(value)
    current = @head
    while current
      return true if current.value == value
      current = current.next_node
    end
    false
  end

  # Find index
  def find(value)
    index = 0
    current = @head
    while current
      return index if current.value == value
      index += 1
      current = current.next_node
    end
    nil
  end

  # String output
  def to_s
    current = @head
    str = ""
    while current
      str += "( #{current.value} ) -> "
      current = current.next_node
    end
    str + "nil"
  end

  # Extra: insert
  def insert_at(value, index)
    return prepend(value) if index == 0

    prev = at(index - 1)
    return nil if prev.nil?

    new_node = Node.new(value, prev.next_node)
    prev.next_node = new_node
  end

  # Extra: remove
  def remove_at(index)
    return @head = @head.next_node if index == 0 && @head

    prev = at(index - 1)
    return nil if prev.nil? || prev.next_node.nil?

    prev.next_node = prev.next_node.next_node
  end
end
