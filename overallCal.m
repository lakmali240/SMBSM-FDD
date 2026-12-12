function [mean,energy,standardDev,entropy]= overallCal(x_r)

    wavename = 'haar'; % Haar wavelet
    % wavename = 'db2'; %DB2 wavelet
    
    [cA_r,cH_r,cV_r,cD_r] = dwt2(im2double(x_r),wavename);   
    Level1_r=[cA_r,cH_r; cV_r,cD_r]; 
      
    [cAA_r,cAH_r,cAV_r,cAD_r] = dwt2(cA_r,wavename); 
    Level2_r=[cAA_r,cAH_r; cAV_r,cAD_r]; 
    
    
sumA=0;sumH=0;sumV=0;sumD=0;sumHD=0;sumVD=0;
energyA_r=0;energyH_r=0;energyV_r=0;energyD_r=0; energyHD_r=0;energyVD_r=0;  
varianceA_r=0;varianceH_r=0;varianceV_r=0;varianceD_r=0;varianceHD_r=0;varianceVD_r=0;
entropyA_r=0;entropyH_r=0;entropyV_r=0;entropyD_r=0;entropyVD_r=0;entropyHD_r=0;

    cAHD_r=cAH_r+cAD_r;
    cAVD_r=cAV_r+cAD_r;
    
            
for i=1:size(cAH_r,1)
    for j=1:size(cAH_r,2)
        sumA=sumA+cAA_r(i,j);
        sumH=sumH+cAH_r(i,j);
        sumV=sumV+cAV_r(i,j);
        sumD=sumD+cAD_r(i,j);  
        sumHD=sumHD+cAHD_r(i,j);
        sumVD=sumVD+cAVD_r(i,j);        
    end
end

meanA_r=sumA/(size(cAH_r,1)*size(cAH_r,2));
meanH_r=sumH/(size(cAH_r,1)*size(cAH_r,2));
meanV_r=sumV/(size(cAH_r,1)*size(cAH_r,2));
meanD_r=sumD/(size(cAH_r,1)*size(cAH_r,2));
meanHD_r=sumHD/(size(cAH_r,1)*size(cAH_r,2));
meanVD_r=sumVD/(size(cAH_r,1)*size(cAH_r,2));

for i=1:size(cAH_r,1)
    for j=1:size(cAH_r,2)     
        
        energyA_r=energyA_r+cAA_r(i,j).^2;
        energyH_r=energyH_r+cAH_r(i,j).^2;
        energyV_r=energyV_r+cAV_r(i,j).^2;
        energyD_r=energyD_r+cAD_r(i,j).^2;       
        energyHD_r=energyHD_r+cAHD_r(i,j).^2;
        energyVD_r=energyVD_r+cAVD_r(i,j).^2;
        
        varianceA_r=varianceA_r+(cAA_r(i,j)-meanA_r).^2;
        varianceH_r=varianceH_r+(cAH_r(i,j)-meanH_r).^2;
        varianceV_r=varianceV_r+(cAV_r(i,j)-meanV_r).^2;
        varianceD_r=varianceD_r+(cAD_r(i,j)-meanD_r).^2;
        varianceHD_r=varianceHD_r+(cAHD_r(i,j)-meanHD_r).^2;
        varianceVD_r=varianceVD_r+(cAVD_r(i,j)-meanVD_r).^2;
        
        
        entropyA_r=entropyA_r-(cAA_r(i,j).^2*log2((cAA_r(i,j))^.2));
        entropyH_r=entropyH_r-(cAH_r(i,j).^2*log2((cAH_r(i,j))^.2));
        entropyV_r=entropyV_r-(cAV_r(i,j).^2*log2((cAV_r(i,j))^.2));
        entropyD_r=entropyD_r-(cAD_r(i,j).^2*log2((cAD_r(i,j))^.2));
        entropyHD_r=entropyHD_r-(cAHD_r(i,j).^2*log2((cAHD_r(i,j))^.2));
        entropyVD_r=entropyVD_r-(cAVD_r(i,j).^2*log2((cAVD_r(i,j))^.2));
    end
end

standardDevA_r=sqrt(varianceA_r);
standardDevH_r=sqrt(varianceH_r);
standardDevV_r=sqrt(varianceV_r);
standardDevD_r=sqrt(varianceD_r);
standardDevHD_r=sqrt(varianceHD_r);
standardDevVD_r=sqrt(varianceVD_r);

entropyA_r=norm(entropyA_r);
entropyH_r=norm(entropyH_r);
entropyV_r=norm(entropyV_r);        
entropyD_r=norm(entropyD_r);        
entropyHD_r=norm(entropyHD_r);        
entropyVD_r=norm(entropyVD_r);

mean(1,1)=meanA_r;
mean(1,2)=meanH_r;
mean(1,3)=meanV_r;
mean(1,4)=meanD_r;
mean(1,5)=meanHD_r;
mean(1,6)=meanVD_r;


energy(1,1)=energyA_r;
energy(1,2)=energyH_r;
energy(1,3)=energyV_r;
energy(1,4)=energyD_r;
energy(1,5)=energyHD_r;
energy(1,6)=energyVD_r;

standardDev(1,1)=standardDevA_r;
standardDev(1,2)=standardDevH_r;
standardDev(1,3)=standardDevV_r;
standardDev(1,4)=standardDevD_r;
standardDev(1,5)=standardDevHD_r;
standardDev(1,6)=standardDevVD_r;


entropy(1,1)=entropyA_r;
entropy(1,2)=entropyH_r;
entropy(1,3)=entropyV_r;
entropy(1,4)=entropyD_r;
entropy(1,5)=entropyHD_r;
entropy(1,6)=entropyVD_r;


