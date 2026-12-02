function textpairs=text_pos(th,tn,vec,leri)
wid=1/tn-2*th;
textpairs=zeros(length(vec),2);
if strcmp(leri,'left')
    bpos=0;
    pert=-th/2/wid;
else
    if strcmp(leri,'right')
        bpos=1;
        pert=th/2/wid;
    else
        if strcmp(leri,'down')
            bpos=0;
            pert=-th/2/wid;
        else
            if strcmp(leri,'up')
                bpos=1;
                pert=th/2/wid;
            else
                error('leri should be left or right');
            end
        end
    end
end
for ii=1:length(vec)
    if strcmp(leri,'down') || strcmp(leri,'up')
        textpairs(ii,1)=vec(ii);
        textpairs(ii,2)=bpos+pert;
    else
        textpairs(ii,1)=bpos+pert;
        textpairs(ii,2)=vec(ii);
    end
end
end