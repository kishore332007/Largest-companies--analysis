import pandas as pd 

df=pd.read_csv('largest_companies.csv')
#change the name in lower case
df.columns=df.columns.str.lower().str.replace(" ","_")
df.name=df.name.str.lower()
df.industry=df.industry.str.lower()

#changeing the column name
df.rename(columns={'revenue_(usd_millions)':'revenue_usd_millions'},inplace=True)
df['revenue_usd_millions']=df['revenue_usd_millions'].str.replace(",","").astype(float)
df['revenue_growth']=df['revenue_growth'].str.replace("%","").astype(float)
df['employees']=df['employees'].str.replace(",","").astype(int)
df['headquarters']=df['headquarters'].str.lower()

#seperate the headquarters into city and state
df['headquarters']=df['headquarters'].str.split(",")
df['city']=df['headquarters'].str[0].str.strip()
df['state']=df['headquarters'].str[1].str.strip()

#drop the headquartes column
df.drop('headquarters',axis=1,inplace=True)

#print top 10 rows of the data frame
print(df.head(10))
#print the columns of data frame
print(df.columns)
#print the info of the data frame
print(df.info())

df['revenue_usd_millions'] = df['revenue_usd_millions'].replace(',', '', regex=True).astype(int)
#save the cleaned data frame into csv file
df.to_csv("cleaned_largest_companies.csv",index=False)