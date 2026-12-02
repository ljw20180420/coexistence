function posvec=get_pos(num,thr,thc,trow,tcol)
wid=1/tcol-2*thc;
hei=1/trow-2*thr;
row=ceil(num/tcol);
col=mod(num-1,tcol)+1;
posvec=[(col-1)*(wid+2*thc)+thc,(trow-row)*(hei+2*thr)+thr,wid,hei];
end