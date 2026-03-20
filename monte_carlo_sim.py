import random
import math

def run_simulation(start_value, target, win_rate, rr, risk_per_trade, num_sims=10000):
    all_results = []
    max_drawdowns = []
    reached_target_counts = []
    
    for _ in range(num_sims):
        balance = start_value
        peak = start_value
        max_dd = 0
        trades = 0
        
        while balance < target and balance > 0 and trades < 1000:
            trades += 1
            risk_amount = balance * risk_per_trade
            if random.random() < win_rate:
                balance += risk_amount * rr
            else:
                balance -= risk_amount
            
            if balance > peak:
                peak = balance
            
            dd = (peak - balance) / peak
            if dd > max_dd:
                max_dd = dd
            
            if balance <= start_value * 0.4: # Stop if account loses 60%
                break
                
        if balance >= target:
            all_results.append(trades)
            reached_target_counts.append(1)
        else:
            reached_target_counts.append(0)
        max_drawdowns.append(max_dd)

    all_results.sort()
    if not all_results:
        return "Simulation failed to reach target within limits."
        
    median_trades = all_results[len(all_results)//2]
    p25_trades = all_results[len(all_results)//4]
    p75_trades = all_results[int(len(all_results)*0.75)]
    prob_success = sum(reached_target_counts) / num_sims
    avg_max_dd = sum(max_drawdowns) / num_sims
    prob_20_dd = sum(1 for dd in max_drawdowns if dd >= 0.20) / num_sims

    return {
        "median_trades": median_trades,
        "p25_trades": p25_trades,
        "p75_trades": p75_trades,
        "prob_success": prob_success,
        "avg_max_dd": avg_max_dd,
        "prob_20_dd": prob_20_dd
    }

# Parameters for State 1 Aggressive Accumulation
pv = 136.00
target = 5000.00
win_rate = 0.70
rr = 2.0
risk = 0.05 # 5% per trade

results = run_simulation(pv, target, win_rate, rr, risk)
print(results)
