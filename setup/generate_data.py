"""Synthetic European car market 2021-2025. All data is invented. Seed fixed."""
import numpy as np, pandas as pd, pathlib
R=np.random.default_rng(7); O=pathlib.Path(__file__).parent.parent/'data'; O.mkdir(exist_ok=True)
END=pd.Timestamp('2025-12-31'); D=lambda n: pd.to_timedelta(n,unit='D')

# ---- ASSUMPTIONS (change here) ----
KEEP_YEAR={0:0.855,1:0.80}      # share of value kept per year: 0=non-Chinese brand, 1=Chinese brand
EV_PENALTY=0.03                 # extra yearly loss for electric cars
PART_WAIT={0:5,1:12}            # median days for a part
CHINA_IMPROVE=0.8               # Chinese part wait shrinks by this many days per year after 2021
SELL_DAYS={0:45,1:65}           # median days to sell a used car
NO_COVER={0:0.02,1:0.06}        # share of full-insurance requests refused
NO_COVER_NEW=0.22               # same for Chinese brands that arrived in 2023 or later
DUTY_PASS=0.5                   # share of the extra EU duty that reaches the dealer's cost
EXIT=pd.Timestamp('2025-06-30') # the fictional brand Nova leaves Europe

# brand, brand country, owner country, first year in this data
brands=[('Volkswagen','Germany','Germany',2021),('Skoda','Czechia','Germany',2021),('Renault','France','France',2021),
('Peugeot','France','Netherlands',2021),('BMW','Germany','Germany',2021),('Mercedes-Benz','Germany','Germany',2021),
('Volvo','Sweden','China',2021),('MG','United Kingdom','China',2021),('BYD','China','China',2023),
('Chery','China','China',2024),('Leapmotor','China','China',2024),('Nova (fictional)','China','China',2023)]
brand=pd.DataFrame(brands,columns=['brand_name','brand_country','owner_country','first_year']); brand.insert(0,'brand_id',range(1,len(brand)+1))
chinese={'MG','BYD','Chery','Leapmotor','Nova (fictional)'}
brand['exit_date']=pd.to_datetime(np.where(brand.brand_name=='Nova (fictional)',EXIT.strftime('%Y-%m-%d'),None))
brand['is_chinese_brand']=brand.brand_name.isin(chinese).astype(int)
M={'Volkswagen':[('Golf','Hatchback','Petrol',29000),('Tiguan','SUV','Diesel',39000),('ID.4','SUV','Electric',45000)],
'Skoda':[('Octavia','Wagon','Diesel',30000),('Kamiq','SUV','Petrol',26000),('Enyaq','SUV','Electric',44000)],
'Renault':[('Clio','Hatchback','Petrol',20000),('Captur','SUV','Hybrid',27000),('Megane E-Tech','Hatchback','Electric',37000)],
'Peugeot':[('208','Hatchback','Petrol',21000),('3008','SUV','Hybrid',38000),('e-2008','SUV','Electric',37000)],
'BMW':[('3 Series','Sedan','Diesel',48000),('X1','SUV','Petrol',44000),('i4','Sedan','Electric',59000)],
'Mercedes-Benz':[('C-Class','Sedan','Diesel',49000),('GLA','SUV','Petrol',43000),('EQA','SUV','Electric',51000)],
'Volvo':[('XC40','SUV','Hybrid',43000),('XC60','SUV','Hybrid',58000),('EX30','SUV','Electric',37000)],
'MG':[('ZS','SUV','Petrol',20000),('HS','SUV','Hybrid',29000),('MG4','Hatchback','Electric',31000)],
'BYD':[('Atto 3','SUV','Electric',37000),('Dolphin','Hatchback','Electric',31000),('Seal U','SUV','Hybrid',39000)],
'Chery':[('Omoda 5','SUV','Petrol',26000),('Jaecoo 7','SUV','Hybrid',34000)],
'Leapmotor':[('T03','Hatchback','Electric',19000),('C10','SUV','Electric',36000)],
'Nova (fictional)':[('N1','Hatchback','Electric',23000),('N5','SUV','Electric',32000)]}
model=pd.DataFrame([(b.brand_id,*m) for b in brand.itertuples() for m in M[b.brand_name]],columns=['brand_id','model_name','body_type','fuel_type','list_price_eur'])
model.insert(0,'model_id',range(1,len(model)+1))
# which electric models are built in China (simplified assumption, verify before quoting)
CN_BUILT={'MG4','Atto 3','Dolphin','EX30','T03','C10','N1','N5'}
model['ev_built_in_china']=model.model_name.isin(CN_BUILT).astype(int)
# extra EU duty on China-built battery cars since 2024-10-30 (check the official regulation)
duty={'BYD':17.0,'MG':35.3,'Volvo':18.8,'Leapmotor':20.7,'Nova (fictional)':20.7}
tariff=pd.DataFrame([(int(brand.loc[brand.brand_name==b,'brand_id'].iloc[0]),pd.Timestamp('2024-10-30'),v) for b,v in duty.items()],columns=['brand_id','valid_from_date','extra_duty_pct'])
cities=[('Berlin','Germany'),('Munich','Germany'),('Hamburg','Germany'),('Paris','France'),('Lyon','France'),('Amsterdam','Netherlands'),
('Rotterdam','Netherlands'),('Madrid','Spain'),('Barcelona','Spain'),('Milan','Italy'),('Rome','Italy')]
city=pd.DataFrame(cities,columns=['city_name','country']); city.insert(0,'city_id',range(1,len(city)+1))

# ---- dealers: every dealer has 2 non-Chinese brands, 60% add a Chinese one later ----
dealer=pd.DataFrame({'dealer_id':range(1,61)}); dealer['dealer_name']=[f'Dealer {i:03d}' for i in dealer.dealer_id]
dealer['city_id']=R.choice(city.city_id,60)
rows=[]
for d in dealer.dealer_id:
    for b in R.choice(brand[brand.is_chinese_brand==0].brand_id,2,replace=False): rows.append((d,b,pd.Timestamp('2021-01-01')))
    if R.random()<0.6:
        b=brand[brand.is_chinese_brand==1].sample(1,weights=[4,3,2,2,2],random_state=int(R.integers(1e9))).iloc[0]
        start=pd.Timestamp(f'{b.first_year}-01-01')+D(int(R.integers(0,540 if b.first_year<2024 else 300)))
        rows.append((d,b.brand_id,start))
dealer_brand=pd.DataFrame(rows,columns=['dealer_id','brand_id','start_date'])

# ---- new car sales ----
N=30000
info=model.merge(brand,on='brand_id').set_index('model_id')
season=np.array([.9,.9,1.2,1,1,1.15,.95,.8,1.05,1,1,1.1])
days=pd.date_range('2021-01-01',END); w=season[days.month-1]; sale_dates=np.sort(R.choice(days,N,p=w/w.sum()))
sales=[]
for i,sd in enumerate(pd.to_datetime(sale_dates),1):
    d=int(R.integers(1,61)); a=dealer_brand[(dealer_brand.dealer_id==d)&(dealer_brand.start_date<=sd)] if False else None
    sales.append((i,d,sd))
sales=pd.DataFrame(sales,columns=['vehicle_id','dealer_id','sale_date'])
db={d:list(zip(g.brand_id,g.start_date)) for d,g in dealer_brand.groupby('dealer_id')}
ch=set(brand[brand.is_chinese_brand==1].brand_id); mids={b:g.model_id.values for b,g in model.groupby('brand_id')}
pick=[]; NOVA=int(brand.loc[brand.brand_name=='Nova (fictional)','brand_id'].iloc[0])
for r in sales.itertuples():
    av=[(b,s) for b,s in db[r.dealer_id] if s<=r.sale_date and not (b==NOVA and r.sale_date>EXIT)]
    wt=np.array([min(0.35+(r.sale_date-s).days/900,1.1) if b in ch else 1.0 for b,s in av])
    b=av[R.choice(len(av),p=wt/wt.sum())][0]; pick.append(R.choice(mids[b]))
sales['model_id']=pick
x=info.loc[sales.model_id]
cn=x.is_chinese_brand.values
sales['list_price_eur']=(x.list_price_eur.values*(1+0.025*(sales.sale_date.dt.year-2021))*R.normal(1,0.04,N)).round(-1)
disc=np.clip(R.normal(np.where(cn==1,0.09,0.06),0.025),0,0.2)
sales['discount_eur']=(sales.list_price_eur*disc).round(-1)
sales['sale_price_eur']=sales.list_price_eur-sales.discount_eur
margin=np.clip(R.normal(np.where(cn==1,0.11,0.08),0.025),0.01,0.2)
sales['dealer_cost_eur']=(sales.sale_price_eur*(1-margin)).round(-1)
m_=info.loc[sales.model_id]
dmap=m_.brand_name.map(duty).fillna(0).values*m_.ev_built_in_china.values*(sales.sale_date>=pd.Timestamp('2024-10-30')).values/100
sales['dealer_cost_eur']=(sales.dealer_cost_eur*(1+dmap*DUTY_PASS)).round(-1)
sales['days_in_stock']=np.maximum(1,R.lognormal(np.log(np.where(cn==1,48,35)),0.6)).astype(int)
sales['stock_date']=sales.sale_date-D(sales.days_in_stock.values)
vehicle=sales[['vehicle_id','model_id']].copy(); vehicle['build_year']=sales.stock_date.dt.year
sale=sales[['vehicle_id','dealer_id','stock_date','sale_date','list_price_eur','discount_eur','sale_price_eur','dealer_cost_eur']].copy()
sale.insert(0,'sale_id',sale.vehicle_id)
dcity=dealer.set_index('dealer_id').city_id
ev=(x.fuel_type.values=='Electric')

# ---- used car listings ----
listed=sales.sale_date+D(R.integers(180,1400,N))
m=(R.random(N)<0.55)&(listed<=END)
u=sales[m].copy(); c=cn[m]; e=ev[m]; n=len(u)
u['listed_date']=listed[m]
age=(u.listed_date-u.sale_date).dt.days/365.25
keep=np.where(c==1,KEEP_YEAR[1],KEEP_YEAR[0])-e*EV_PENALTY
u['mileage_km']=np.maximum(500,age*R.normal(14000,4000,n)).astype(int)
gone=((info.loc[u.model_id].brand_name=='Nova (fictional)').values&(u.listed_date>EXIT).values)
u['asking_price_eur']=(u.sale_price_eur*keep**age*np.where(gone,0.8,1)*R.normal(1.04,0.07,n)).round(-1)
dts=np.maximum(2,R.lognormal(np.log(np.where(c==1,SELL_DAYS[1],SELL_DAYS[0])),0.7)).astype(int)
sold=u.listed_date+D(dts); ok=sold<=END
u['sold_date']=sold.where(ok)
u['sold_price_eur']=(u.asking_price_eur*R.uniform(0.91,0.99,n)).round(-1).where(ok)
u['city_id']=dcity.loc[u.dealer_id].values
listing=u[['vehicle_id','city_id','listed_date','mileage_km','asking_price_eur','sold_date','sold_price_eur']].sort_values('listed_date').reset_index(drop=True)
listing.insert(0,'listing_id',range(1,len(listing)+1))

# ---- workshops, repairs, parts ----
workshop=pd.DataFrame([(i,f'Workshop {i:02d}',c) for i,c in enumerate(list(city.city_id)*3,1)],columns=['workshop_id','workshop_name','city_id'])
ws={c:g.workshop_id.values for c,g in workshop.groupby('city_id')}
types=['Maintenance','Mechanical','Electrical/Software','Body']; reps=[]; parts=[]
rid=0
for i,r in enumerate(sales.itertuples()):
    k=R.poisson(0.22*max(0,(END-r.sale_date).days/365.25))
    for _ in range(k):
        rid+=1
        op=r.sale_date+D(int(R.integers(1,max(2,(END-r.sale_date).days+1))))
        op=min(op,END)
        p=[.45,.2,.23,.12] if cn[i] else [.52,.22,.14,.12]
        t=types[R.choice(4,p=p)]
        wait=0
        if t!='Maintenance' or R.random()<0.3:
            base=PART_WAIT[int(cn[i])]-(CHINA_IMPROVE*(op.year-2021) if cn[i] else 0)
            gone_=info.brand_name.loc[r.model_id]=='Nova (fictional)' and op>EXIT
            wait=max(1,int(R.lognormal(np.log(base*(1.8 if t=='Body' else 1)*(3 if gone_ else 1)),0.7)))
            rec=op+D(wait)
            parts.append((len(parts)+1,rid,t,op,rec if rec<=END else pd.NaT,round(float(R.lognormal(np.log(220),0.8)),2)))
        close=op+D(wait+int(R.integers(0,4)))
        warranty=int((op-r.sale_date).days<=365*3)
        reps.append((rid,r.vehicle_id,int(R.choice(ws[dcity[r.dealer_id]])),op,close if close<=END else pd.NaT,t,round(float(R.lognormal(np.log(180),0.6)),2),warranty))
repair=pd.DataFrame(reps,columns=['repair_id','vehicle_id','workshop_id','opened_date','closed_date','repair_type','labour_cost_eur','is_warranty'])
part_order=pd.DataFrame(parts,columns=['part_order_id','repair_id','part_category','order_date','received_date','part_cost_eur'])

# ---- insurance quotes: one request for 45% of new cars ----
q=sales[R.random(N)<0.45].copy(); qi=info.loc[q.model_id]
pr=np.where(qi.is_chinese_brand==0,NO_COVER[0],np.where(qi.first_year>=2023,NO_COVER_NEW,NO_COVER[1]))
offered=(R.random(len(q))>pr).astype(int)
prem=pd.Series((qi.list_price_eur.values*0.028*R.normal(1,0.12,len(q))*np.where(qi.is_chinese_brand==1,1.1,1)).round(0),index=q.index)
quote=pd.DataFrame({'quote_id':range(1,len(q)+1),'vehicle_id':q.vehicle_id.values,'quote_date':q.sale_date.values,
 'full_cover_offered':offered,'annual_premium_eur':prem.where(offered==1).values})

# ---- planted data quality problems ----
a=R.choice(len(listing),int(len(listing)*0.02),replace=False); listing['mileage_km']=listing.mileage_km.astype('Int64'); listing.loc[a,'mileage_km']=pd.NA
b=R.choice(np.setdiff1d(np.arange(len(listing)),a),25,replace=False); listing.loc[b,'mileage_km']=listing.loc[b,'mileage_km']*100
dup=listing.sample(150,random_state=1).copy(); dup['listing_id']=range(len(listing)+1,len(listing)+151); listing=pd.concat([listing,dup])
closed=repair.index[repair.closed_date.notna()]; bad=R.choice(closed,40,replace=False); repair.loc[bad,'closed_date']=repair.loc[bad,'opened_date']-D(1)

tables={'ref_brand':brand.drop(columns='first_year'),'ref_tariff':tariff,'insurer_quote':quote,'ref_model':model,'ref_city':city,'ref_vehicle':vehicle,
'dealer_dealer':dealer,'dealer_dealer_brand':dealer_brand,'dealer_sale':sale,'market_listing':listing,
'workshop_workshop':workshop,'workshop_repair':repair,'workshop_part_order':part_order}
for k,t in tables.items():
    t.to_csv(O/f'{k}.csv',index=False,date_format='%Y-%m-%d',lineterminator='\n',float_format='%.2f')

# ---- SQL: table definitions (project) and load script (setup) ----
ROOT=O.parent
def sqltype(s,n):
    if n.endswith('date'): return 'date'
    if n.endswith('_eur'): return 'decimal(12,2)'
    if n.endswith('_pct'): return 'decimal(5,2)'
    if pd.api.types.is_integer_dtype(s): return 'int'
    return 'nvarchar(100)'
keys={'ref_brand':['brand_id'],'ref_model':['model_id'],'ref_city':['city_id'],'ref_vehicle':['vehicle_id'],'ref_tariff':['brand_id','valid_from_date'],
'dealer_dealer':['dealer_id'],'dealer_dealer_brand':['dealer_id','brand_id'],'dealer_sale':['sale_id'],'market_listing':['listing_id'],
'workshop_workshop':['workshop_id'],'workshop_repair':['repair_id'],'workshop_part_order':['part_order_id'],'insurer_quote':['quote_id']}
fks=[('ref_model','brand_id','ref_brand'),('ref_tariff','brand_id','ref_brand'),('ref_vehicle','model_id','ref_model'),('dealer_dealer','city_id','ref_city'),
('dealer_dealer_brand','dealer_id','dealer_dealer'),('dealer_dealer_brand','brand_id','ref_brand'),('dealer_sale','vehicle_id','ref_vehicle'),
('dealer_sale','dealer_id','dealer_dealer'),('market_listing','vehicle_id','ref_vehicle'),('market_listing','city_id','ref_city'),
('workshop_workshop','city_id','ref_city'),('workshop_repair','vehicle_id','ref_vehicle'),('workshop_repair','workshop_id','workshop_workshop'),
('workshop_part_order','repair_id','workshop_repair'),('insurer_quote','vehicle_id','ref_vehicle')]
order=['ref_brand','ref_model','ref_city','ref_vehicle','ref_tariff','dealer_dealer','dealer_dealer_brand','dealer_sale','market_listing',
'workshop_workshop','workshop_repair','workshop_part_order','insurer_quote']
nm=lambda k:'.'.join(k.split('_',1))
db=ROOT/'src'/'database'; (db/'source'/'Tables').mkdir(parents=True,exist_ok=True); (db/'Security').mkdir(exist_ok=True)
for sc in ['ref','dealer','market','workshop','insurer','dw','mart','dq']:
    (db/'Security'/f'{sc}.sql').write_text(f'CREATE SCHEMA [{sc}];\n')
ddl={}
for k in order:
    t=tables[k]
    cols=[f'    {c} {sqltype(t[c],c)} {"NOT NULL" if c in keys[k] else "NULL"}' for c in t.columns]
    cons=[f'    CONSTRAINT PK_{k} PRIMARY KEY ({", ".join(keys[k])})']+[f'    CONSTRAINT FK_{a}_{c} FOREIGN KEY ({c}) REFERENCES {nm(r)} ({keys[r][0]})' for a,c,r in fks if a==k]
    ddl[k]=f'CREATE TABLE {nm(k)} (\n'+',\n'.join(cols+cons)+'\n);\n'
    (db/'source'/'Tables'/f'{nm(k)}.sql').write_text(ddl[k])
q=['-- Creates database AutoMarket and loads the CSV files. Run once.','-- CHANGE the folder below (@dir) to where the data folder is.',
"IF DB_ID('AutoMarket') IS NULL CREATE DATABASE AutoMarket;",'GO','USE AutoMarket;','GO']
for sc in ['ref','dealer','market','workshop','insurer']: q+=[f'CREATE SCHEMA {sc};','GO']
for k in order: q+=[ddl[k],'GO']
q+=["DECLARE @dir nvarchar(300) = N'C:\\AutoMarket\\data\\';",'DECLARE @t TABLE (n int IDENTITY, tbl sysname, f sysname);',
'INSERT @t (tbl, f) VALUES '+', '.join(f"('{nm(k)}','{k}.csv')" for k in order)+';',
'DECLARE @i int = 1, @sql nvarchar(max);','WHILE @i <= (SELECT COUNT(*) FROM @t)','BEGIN',
"    SELECT @sql = N'BULK INSERT ' + tbl + N' FROM ''' + @dir + f + N''' WITH (FORMAT=''CSV'', FIRSTROW=2, ROWTERMINATOR=''0x0a'');'",
'    FROM @t WHERE n = @i;','    EXEC (@sql);','    SET @i += 1;','END;','GO']
(ROOT/'setup'/'01_create_and_load.sql').write_text('\n'.join(q)+'\n')

# ---- checks ----
for k,t in tables.items():
    assert not t.duplicated(keys[k]).any(),k; print(k,len(t))
for t,c,r in fks: assert tables[t][c].isin(tables[r][keys[r][0]]).all(),(t,c)
assert (listing.listed_date<=END).all()
s=sales.merge(info[['is_chinese_brand']],left_on='model_id',right_index=True)
print(s.groupby([s.sale_date.dt.year,'is_chinese_brand']).size().unstack())
l=listing.merge(sale[['vehicle_id','sale_price_eur','sale_date']]).merge(s[['vehicle_id','is_chinese_brand']])
l['age']=((l.listed_date-l.sale_date).dt.days//365); l['ratio']=l.asking_price_eur/l.sale_price_eur
print(l.groupby(['age','is_chinese_brand']).ratio.mean().unstack().round(3))
p=part_order.merge(repair[['repair_id','vehicle_id']]).merge(s[['vehicle_id','is_chinese_brand']])
p['w']=(p.received_date-p.order_date).dt.days; print(p.groupby('is_chinese_brand').w.median())
