def compoundInterestImported(principal, interest, time):
    amount = principal * (1 + interest / 100) ** time
    return amount - principal