# Experiment 29: Calculate the accuracy of a classifier using a confusion matrix (TP, TN, FP, FN)
# Name: Aniket Kumar | ERP: RU-25-10191

actual    = [1, 0, 1, 1, 0, 1, 0, 0, 1, 0]
predicted = [1, 0, 0, 1, 0, 1, 1, 0, 1, 0]
pairs = list(zip(actual, predicted))
tp, tn = pairs.count((1, 1)), pairs.count((0, 0))
fp, fn = pairs.count((0, 1)), pairs.count((1, 0))
print(f"TP={tp} TN={tn} FP={fp} FN={fn}")
print(f"Accuracy = {(tp + tn) / len(pairs) * 100:.2f}%")
