from bs4 import BeautifulSoup
import requests

#Enter the url of website
url="https://en.wikipedia.org/wiki/List_of_largest_companies_in_the_United_States_by_revenue"

#make a request to the web page
headers = {'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'}
page=requests.get(url, headers=headers)
print(page) #print the status code of the request
#change the content into html format
soup=BeautifulSoup(page.text,'html.parser')
print(soup) #print the html content of the page
#find the table in the html content
table=soup.find_all('table')[1]# find the second table in the html
print(table)
#insert the class name of the table
table=soup.find('table',class_="wikitable sortable")
print(table)

#find the header of the table
headers=table.find_all('th')
print(headers)
#create a list of header names by stripping the text of each header elements
headers_list=[headers[i].text.strip() for i in range(len(headers))]
print(headers_list)

#create an dataframe to store the data
import pandas as pd
df=pd.DataFrame(columns=headers_list)
print(df)

#find the value in the rows of the table
rows=table.find_all('tr')
print(rows)
for i in range(1,len(rows)):
    row=rows[i]
    values=row.find_all('td')
    #create a list of values by stripping the text of each value elements
    values_list=[values[j].text.strip() for j in range(len(values))]
    print(values_list)
    #add the values to the dataframe
    df.loc[i-1]=values_list 

#print the data frame
print(df) 

#convert the data frame into csv file
df.to_csv("largest_companies.csv",index=False)