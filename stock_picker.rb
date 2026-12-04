def stock_picker(prices)
  best_buy_day = 0
  best_sell_day = 1
  max_profit = prices[best_sell_day] - prices[best_buy_day]

  current_day = 0
  last_day = prices.length - 1

  while (current_day < prices.length) do
    next_day = current_day + 1

    (next_day..last_day).each do |day|
      profit = prices[day] - prices[current_day]
      if (profit > max_profit)
        max_profit = profit
        best_buy_day = current_day
        best_sell_day = day
      end
    end

    current_day += 1
  end

  [best_buy_day, best_sell_day]
end