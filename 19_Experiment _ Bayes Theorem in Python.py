# Experiment 19: Calculate conditional and posterior probabilities using Bayes' Theorem for a diagnostic scenario
# Name: Aniket Kumar | ERP: RU-25-10191

p_disease = 0.01
p_pos_given_disease = 0.95   # sensitivity
p_pos_given_healthy = 0.05   # false positive rate

p_pos = p_pos_given_disease * p_disease + p_pos_given_healthy * (1 - p_disease)
posterior = p_pos_given_disease * p_disease / p_pos
print(f"P(positive) = {p_pos:.4f}")
print(f"P(disease | positive) = {posterior:.4f}")
