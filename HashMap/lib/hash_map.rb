class HashMap
  LOAD_FACTOR = 0.75

  def initialize
    @buckets = Array.new(16) { [] }
    @size = 0
  end

  def hash(key)
    hash_code = 0
    prime_number = 31
    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }
    hash_code
  end

  def set(key, value)
    resize if @size.to_f / @buckets.length > LOAD_FACTOR

    bucket_index = hash(key) % @buckets.length
    bucket = @buckets[bucket_index]

    bucket.each do |pair|
      if pair[0] == key
        pair[1] = value
        return
      end
    end

    bucket << [key, value]
    @size += 1
  end


  def get(key)
    bucket_index = hash(key) % @buckets.length
    bucket = @buckets[bucket_index]

    bucket.each do |pair|
      return pair[1] if pair[0] == key
    end

    nil
  end


  def has?(key)
    bucket_index = hash(key) % @buckets.length
    bucket = @buckets[bucket_index]

    bucket.each do |pair|
      return true if pair[0] == key
    end

    false
  end


  def remove(key)
    bucket_index = hash(key) % @buckets.length
    bucket = @buckets[bucket_index]

    bucket.each_with_index do |pair, index|
      if pair[0] == key
        bucket.delete_at(index)
        @size -= 1
        return pair[1]
      end
    end

    nil
  end


  def length
    @size
  end


  def clear
    @buckets = Array.new(16) { [] }
    @size = 0
  end


  def keys
    all_keys = []
    @buckets.each do |bucket|
      bucket.each { |pair| all_keys << pair[0] }
    end
    all_keys
  end


  def values
    all_values = []
    @buckets.each do |bucket|
      bucket.each { |pair| all_values << pair[1] }
    end
    all_values
  end


  def entries
    all_entries = []
    @buckets.each do |bucket|
      bucket.each { |pair| all_entries << pair }
    end
    all_entries
  end

  private

  def resize
    old_buckets = @buckets
    @buckets = Array.new(@buckets.length * 2) { [] }
    @size = 0

    old_buckets.each do |bucket|
      bucket.each do |pair|
        set(pair[0], pair[1])
      end
    end
  end
end