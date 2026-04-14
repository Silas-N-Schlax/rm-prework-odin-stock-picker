
def get_user_input
  puts "Please enter the stock prices in order seperated by a ','!"
  gets.chomp.split(",")
end

def stock_picker (input = [17,3,6,9,15,8,6,1,10])
  input = input.map { |item| item.to_i }
  highest = [0, []]
  for i in 0..input.length-1
    for j in i..input.length-1
      profit = input[j] - input[i]
      if profit > highest[0]
        highest = [profit, [i, j]]
      end
    end
  end
  highest
end


def run
  user_input = get_user_input()
  results = stock_picker(user_input)
  puts "You should buy at #{results[1][0]} and sell at #{results[1][1]}. Profit = #{results[0]}"
end

run()