"""只比较真实配对的原始 CST 远场；不需要网络、权重或训练数据。"""
import csv
from pathlib import Path
import numpy as np

ROOT = Path(__file__).resolve().parent
TH = np.repeat(np.arange(0,91,2),180)
PH = np.tile(np.arange(0,360,2),46)

def read_rcs(path):
    data = np.loadtxt(path,encoding='utf-8-sig')
    if data.shape != (8280,6) or not np.isfinite(data).all():
        raise ValueError(f'{path}: 应为 8280×6 的有限数值')
    if not np.array_equal(TH,data[:,0]) or not np.array_equal(PH,data[:,1]):
        raise ValueError(f'{path}: 角度网格或顺序不符。')
    a,b = data[:,2],data[:,4]
    return np.maximum(a,b)+10*np.log10(1+10**(-np.abs(a-b)/10))

def main():
    results=[]
    for case in ('0005','0013','0019','0023'):
        folder=ROOT/case
        flat=folder/'flat_10GHz.txt'
        if not flat.is_file():
            print(case, '尚无同码平面 CST，跳过。')
            continue
        code=''.join((folder/'code.txt').read_text(encoding='utf-8-sig').split())
        if len(code)!=64 or set(code)-set('01') or 'Expected 64 bits: '+code not in (folder/'build_flat.bas').read_text(encoding='ascii'):
            raise ValueError(f'{case} 编码与宏不符')
        a=read_rcs(flat)
        b=read_rcs(folder/'wing_10GHz.txt')
        delta=b-a
        np.savetxt(folder/'delta.csv',np.column_stack((TH,PH,a,b,delta)),delimiter=',',comments='',
                   header='theta,phi,flat_dbsm,wing_dbsm,wing_minus_flat_db',fmt=['%d','%d','%.7f','%.7f','%.7f'])
        e=PH%180==0
        for label,sel in {'all':TH>=0,'E':e,'H':PH%180==90,'E82_84':e&np.isin(TH,[82,84]),'theta0':(TH==0)&(PH==0)}.items():
            d=delta[sel]
            results.append([case,label,float(np.sqrt(np.mean(d**2))),float(np.abs(d).mean()),float(d.mean())])
        print(case, '全角 RMS 差 %.4f dB' % results[-5][2])
    if results:
        with (ROOT/'paired.csv').open('w',newline='',encoding='utf-8-sig') as f:
            writer=csv.writer(f);writer.writerow(['case','region','rms_db','mae_db','mean_wing_minus_flat_db']);writer.writerows(results)
        print('已输出 paired.csv 和每组 delta.csv。')
    else:
        print('没有可比较的平面真值，不计算同码标签差。')

if __name__=='__main__':
    main()
