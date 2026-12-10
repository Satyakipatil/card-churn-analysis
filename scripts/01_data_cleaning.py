import pandas as pd

#load raw extract from data folder
df = pd.read_csv("../data/BankChurners.csv")

#delete last 2 column
df = df.iloc[:, :-2]

#header to clean lowercase
df.columns = [col.strip().lower() for col in df.columns]

#usd to inr lakh
income_map =\
{
    'Less than $40K': 'Under 5 LPA',
    '$40K - $60K': '5 - 8 LPA',
    '$60K - $80K': '8 - 12 LPA',
    '$80K - $120K': '12 - 18 LPA',
    '$120K +': '18+ LPA',
    'Unknown': 'Unknown'
}
df['income_category'] = df['income_category'].replace(income_map)

# calculate estimated annual bank revenue in inr (annual fee + 1.5% swipe fee)
card_fees = {'Blue': 1500, 'Silver': 3500, 'Gold': 7500, 'Platinum': 15000}
df['annual_card_fee'] = df['card_category'].map(card_fees)
df['est_annual_revenue'] = round(df['annual_card_fee'] + (df['total_trans_amt'] * 0.015), 2)

# save clean file
df.to_csv("../data/credit_card_churn_clean.csv", index=False)

print("Done! Final rows and columns:", df.shape)
print("Missing values left:", df.isnull().sum().sum())