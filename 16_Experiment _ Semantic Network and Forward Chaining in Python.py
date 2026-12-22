# Experiment 16: Represent knowledge using a Semantic Network and infer new facts using Forward Chaining
# Name: Aniket Kumar | ERP: RU-25-10191

network = {("Aniket", "is_a", "BCA_Student"), ("BCA_Student", "is_a", "Student"),
           ("Student", "is_a", "Person"), ("Student", "has", "ERP_ID"),
           ("Person", "can", "Learn")}

def forward_chain(facts):
    facts = set(facts)
    while True:
        # anything true of a parent is inherited by the child
        new = {(a, rel, obj) for a, r, b in facts if r == "is_a"
               for s, rel, obj in facts if s == b} - facts
        if not new:
            return facts
        facts |= new

for fact in sorted(forward_chain(network) - network):
    print("Inferred:", *fact)
