function SV =LL_H_V_DandNoLL_HD_VD(w,x_r,x_t)
    wavename = 'haar'; % Haar wavelet
    % wavename = 'db2'; %DB2 wavelet

    [cA_r,cH_r,cV_r,cD_r] = dwt2(im2double(x_r),wavename);
    [cA_t,cH_t,cV_t,cD_t] = dwt2(im2double(x_t),wavename);
       
    Level1_r=[cA_r,cH_r; cV_r,cD_r];
    Level1_t=[cA_t,cH_t; cV_t,cD_t];
    
    
    [cAA_r,cAH_r,cAV_r,cAD_r] = dwt2(cA_r,wavename);
    [cAA_t,cAH_t,cAV_t,cAD_t] = dwt2(cA_t,wavename); 
          
    Level2_r=[cAA_r,cAH_r; cAV_r,cAD_r]; 
    Level2_t=[cAA_t,cAH_t; cAV_t,cAD_t]; 
    
    cAHD_r=cAH_r+cAD_r;
    cAVD_r=cAV_r+cAD_r;
    
    cAHD_t=cAH_t+cAD_t;
    cAVD_t=cAV_t+cAD_t;

for m=1:w:(size(cAA_t,1)-w)
  for n=1:w:(size(cAA_t,2)-w)
      
%     fprintf('m=%d-%d\t n=%d-%d %%%%%%%%%%%%\n\n',m,m+(w-1),n,n+(w-1)) 
    
    A_sub_r=cAA_r(m:m+(w-1),n:n+(w-1));
    H_sub_r=cAH_r(m:m+(w-1),n:n+(w-1));
    V_sub_r=cAV_r(m:m+(w-1),n:n+(w-1));
    D_sub_r=cAD_r(m:m+(w-1),n:n+(w-1));
    
    A_sub_t=cAA_t(m:m+(w-1),n:n+(w-1));
    H_sub_t=cAH_t(m:m+(w-1),n:n+(w-1));
    V_sub_t=cAV_t(m:m+(w-1),n:n+(w-1));
    D_sub_t=cAD_t(m:m+(w-1),n:n+(w-1));
    
    
    %% LL,H,V,D
%     fprintf('\n LL,H,V,D   **********\n');
        % Mean 
        sA_r=0; % Mean of A
        sH_r=0; % Mean of H
        sV_r=0; % Mean of V
        sD_r=0; % Mean of D

        sA_t=0; % Mean of A
        sH_t=0; % Mean of H
        sV_t=0; % Mean of V
        sD_t=0; % Mean of D
        
        for i=1: size(A_sub_r,1)
            for j=1:size(A_sub_r,2)
                
                sA_r=sA_r+A_sub_r(i,j);
                sH_r=sH_r+H_sub_r(i,j);
                sV_r=sV_r+V_sub_r(i,j);
                sD_r=sD_r+D_sub_r(i,j);
                
                sA_t=sA_t+A_sub_t(i,j);
                sH_t=sH_t+H_sub_t(i,j);
                sV_t=sV_t+V_sub_t(i,j);
                sD_t=sD_t+D_sub_t(i,j);
                
            end
        end
        
        mA_r=sA_r/(size(H_sub_r,1)*size(H_sub_r,2));
        mH_r=sH_r/(size(H_sub_r,1)*size(H_sub_r,2));
        mV_r=sV_r/(size(H_sub_r,1)*size(H_sub_r,2));
        mD_r=sD_r/(size(H_sub_r,1)*size(H_sub_r,2));
        
        mA_t=sA_t/(size(H_sub_t,1)*size(H_sub_t,2));
        mH_t=sH_t/(size(H_sub_t,1)*size(H_sub_t,2));
        mV_t=sV_t/(size(H_sub_t,1)*size(H_sub_t,2));
        mD_t=sD_t/(size(H_sub_t,1)*size(H_sub_t,2));
        
        
        m_difA=100*(mA_r-mA_t)/mA_r;
        m_difH=100*(mH_r-mH_t)/mH_r;
        m_difV=100*(mV_r-mV_t)/mV_r;
        m_difD=100*(mD_r-mD_t)/mD_r;

%         fprintf('\n');
%         fprintf('Mean of A_r = %d\n',mA_r);
%         fprintf('Mean of H_r = %d\n',mH_r);
%         fprintf('Mean of V_r = %d\n',mV_r);
%         fprintf('Mean of D_r = %d\n',mD_r);
%         
%         fprintf('Mean of A_t = %d\n',mA_t);
%         fprintf('Mean of H_t = %d\n',mH_t);
%         fprintf('Mean of V_t = %d\n',mV_t);
%         fprintf('Mean of D_t = %d\n',mD_t);
%         
%         fprintf('Mean Error Percentage on A = %d\n',m_difA);
%         fprintf('Mean Error Percentage on H = %d\n',m_difH);
%         fprintf('Mean Error Percentage on V = %d\n',m_difV);
%         fprintf('Mean Error Percentage on D = %d\n\n',m_difD);

       
        % Energy
        
        eA_r=0;
        eH_r=0; 
        eV_r=0; 
        eD_r=0; 
        
        eA_t=0; 
        eH_t=0; 
        eV_t=0; 
        eD_t=0; 

        for i=1: size(A_sub_r,1)
            for j=1:size(A_sub_r,2)
                
                eA_r=eA_r+A_sub_r(i,j).^2;
                eH_r=eH_r+H_sub_r(i,j).^2;
                eV_r=eV_r+V_sub_r(i,j).^2;
                eD_r=eD_r+D_sub_r(i,j).^2;
                
                eA_t=eA_t+A_sub_t(i,j).^2;
                eH_t=eH_t+H_sub_t(i,j).^2;
                eV_t=eV_t+V_sub_t(i,j).^2;
                eD_t=eD_t+D_sub_t(i,j).^2;
            end
        end
        
        
        e_difA=100*(eA_r-eA_t)/eA_r;
        e_difH=100*(eH_r-eH_t)/eH_r;
        e_difV=100*(eV_r-eV_t)/eV_r;
        e_difD=100*(eD_r-eD_t)/eD_r;

%         fprintf('Energy of A_r = %d\n',eA_r);
%         fprintf('Energy of H_r = %d\n',eH_r);
%         fprintf('Energy of V_r = %d\n',eV_r);
%         fprintf('Energy of D_r = %d\n',eD_r);
% 
%         fprintf('Energy of A_t = %d\n',eA_t);
%         fprintf('Energy of H_t = %d\n',eH_t);
%         fprintf('Energy of V_t = %d\n',eV_t);
%         fprintf('Energy of D_t = %d\n',eD_t);
%         
%         fprintf('Energy Error Percentage on A = %d\n',e_difA);
%         fprintf('Energy Error Percentage on H = %d\n',e_difH);
%         fprintf('Energy Error Percentage on V = %d\n',e_difV);
%         fprintf('Energy Error Percentage on D = %d\n\n',e_difD);
        
        % Standard deviation
        vA_r=0; 
        vH_r=0; 
        vV_r=0; 
        vD_r=0; 

        vA_t=0; 
        vH_t=0; 
        vV_t=0; 
        vD_t=0;

        for i=1: size(A_sub_r,1)
            for j=1:size(A_sub_r,2)
                vA_r=vA_r+(A_sub_r(i,j)-mA_r).^2;
                vH_r=vH_r+(H_sub_r(i,j)-mH_r).^2;
                vV_r=vV_r+(V_sub_r(i,j)-mV_r).^2;
                vD_r=vD_r+(D_sub_r(i,j)-mD_r).^2;
                
                vA_t=vA_t+(A_sub_t(i,j)-mA_t).^2;
                vH_t=vH_t+(H_sub_t(i,j)-mH_t).^2;
                vV_t=vV_t+(V_sub_t(i,j)-mV_t).^2;
                vD_t=vD_t+(D_sub_t(i,j)-mD_t).^2;
            end
        end
        sdA_r=sqrt(vA_r);
        sdH_r=sqrt(vH_r);
        sdV_r=sqrt(vV_r);
        sdD_r=sqrt(vD_r);
        
        sdA_t=sqrt(vA_t);
        sdH_t=sqrt(vH_t);
        sdV_t=sqrt(vV_t);
        sdD_t=sqrt(vD_t);

        sd_difA=100*(sdA_r-sdA_t)/sdA_r;
        sd_difH=100*(sdH_r-sdH_t)/sdH_r;
        sd_difV=100*(sdV_r-sdV_t)/sdV_r;
        sd_difD=100*(sdD_r-sdD_t)/sdD_r;
        
%         fprintf('Standard Deviation of A_r = %d\n',sdA_r);
%         fprintf('Standard Deviation of H_r = %d\n',sdH_r);
%         fprintf('Standard Deviation of V_r = %d\n',sdV_r);
%         fprintf('Standard Deviation of D_r = %d\n',sdD_r);
%         
%         fprintf('Standard Deviation of A_t = %d\n',sdA_t);
%         fprintf('Standard Deviation of H_t = %d\n',sdH_t);
%         fprintf('Standard Deviation of V_t = %d\n',sdV_t);
%         fprintf('Standard Deviation of D_t = %d\n',sdD_t);
% 
%         fprintf('Standard Deviation Error Percentage on A = %d\n',sd_difA);
%         fprintf('Standard Deviation Error Percentage on H = %d\n',sd_difH);
%         fprintf('Standard Deviation Error Percentage on V = %d\n',sd_difV);
%         fprintf('Standard Deviation Error Percentage on D = %d\n\n',sd_difD);
        
        % Entropy
        qA_r=0; 
        qH_r=0; 
        qV_r=0; 
        qD_r=0; 
        
        qA_t=0; 
        qH_t=0; 
        qV_t=0; 
        qD_t=0; 

        for i=1: size(A_sub_r,1)
            for j=1:size(A_sub_r,2)
                qA_r=qA_r-(A_sub_r(i,j).^2*log2((A_sub_r(i,j))^.2));
                qH_r=qH_r-(H_sub_r(i,j).^2*log2((H_sub_r(i,j))^.2));
                qV_r=qV_r-(V_sub_r(i,j).^2*log2((V_sub_r(i,j))^.2));
                qD_r=qD_r-(D_sub_r(i,j).^2*log2((D_sub_r(i,j))^.2));
                
                qA_t=qA_t-(A_sub_t(i,j).^2*log2((A_sub_t(i,j))^.2));
                qH_t=qH_t-(H_sub_t(i,j).^2*log2((H_sub_t(i,j))^.2));
                qV_t=qV_t-(V_sub_t(i,j).^2*log2((V_sub_t(i,j))^.2));
                qD_t=qD_t-(D_sub_t(i,j).^2*log2((D_sub_t(i,j))^.2));
            end
        end
        
        qA_r=norm(qA_r);
        qH_r=norm(qH_r);
        qV_r=norm(qV_r);
        qD_r=norm(qD_r);
        
        qA_t=norm(qA_t);
        qH_t=norm(qH_t);
        qV_t=norm(qV_t);
        qD_t=norm(qD_t);
        
        q_difA=100*(qA_r-qA_t)/qA_r;
        q_difH=100*(qH_r-qH_t)/qH_r;
        q_difV=100*(qV_r-qV_t)/qV_r;
        q_difD=100*(qD_r-qD_t)/qD_r;

%         fprintf('Entropy of A_r = %d\n',norm(qA_r));
%         fprintf('Entropy of H_r = %d\n',norm(qH_r));
%         fprintf('Entropy of V_r = %d\n',norm(qV_r));
%         fprintf('Entropy of D_r = %d\n',norm(qD_r));
%         
%         fprintf('Entropy of A_t = %d\n',norm(qA_t));
%         fprintf('Entropy of H_t = %d\n',norm(qH_t));
%         fprintf('Entropy of V_t = %d\n',norm(qV_t));
%         fprintf('Entropy of D_t = %d\n',norm(qD_t));
%         
%         fprintf('Entropy Error Percentage on A = %d\n',q_difA);
%         fprintf('Entropy Error Percentage on H = %d\n',q_difH);
%         fprintf('Entropy Error Percentage on V = %d\n',q_difV);
%         fprintf('Entropy Error Percentage on D = %d\n\n',q_difD);

    %% No LL, HD,VD
%     fprintf('\n No LL, HD,VD   **********\n');
    
        % Mean 
        sA_r=0; 
        sHD_r=0; 
        sVD_r=0; 
        sD_r=0; 
        HD_sub_r=H_sub_r+D_sub_r;
        VD_sub_r=V_sub_r+D_sub_r;
        
        sA_t=0; 
        sHD_t=0; 
        sVD_t=0; 
        sD_t=0; 
        HD_sub_t=H_sub_t+D_sub_t;
        VD_sub_t=V_sub_t+D_sub_t;

        for i=1: size(A_sub_r,1)
            for j=1:size(A_sub_r,2)
                sA_r =sA_r+A_sub_r(i,j);
                sHD_r=sHD_r+HD_sub_r(i,j);
                sVD_r=sVD_r+VD_sub_r(i,j);
                sD_r =sD_r+D_sub_r(i,j);
                
                sA_t =sA_t +A_sub_t(i,j);
                sHD_t=sHD_t+HD_sub_t(i,j);
                sVD_t=sVD_t+VD_sub_t(i,j);
                sD_t =sD_t +D_sub_t(i,j);
            end
        end

        mA_r=sA_r/(size(H_sub_r,1)*size(H_sub_r,2));
        mHD_r=sHD_r/(size(H_sub_r,1)*size(H_sub_r,2));
        mVD_r=sVD_r/(size(H_sub_r,1)*size(H_sub_r,2));
        mD_r=sD_r/(size(H_sub_r,1)*size(H_sub_r,2));
        
        mA_t=sA_t/(size(H_sub_t,1)*size(H_sub_t,2));
        mHD_t=sHD_t/(size(H_sub_t,1)*size(H_sub_t,2));
        mVD_t=sVD_t/(size(H_sub_t,1)*size(H_sub_t,2));
        mD_t=sD_t/(size(H_sub_t,1)*size(H_sub_t,2));
        
        
        m_difA=100*(mA_r-mA_t)/mA_r;
        m_difHD=100*(mHD_r-mHD_t)/mHD_r;
        m_difVD=100*(mVD_r-mVD_t)/mVD_r;
        m_difD=100*(mD_r-mD_t)/mD_r;
        

%         fprintf('\n');
%         fprintf('Mean of A_r = %d\n',mA_r);
%         fprintf('Mean of HD_r = %d\n',mHD_r);
%         fprintf('Mean of VD_r = %d\n',mVD_r);
%         fprintf('Mean of D_r = %d\n',mD_r);
% 
%         fprintf('Mean of cAA_t = %d\n',mA_t);
%         fprintf('Mean of cAHD_t = %d\n',mHD_t);
%         fprintf('Mean of cAVD_t = %d\n',mVD_t);
%         fprintf('Mean of cAD_t = %d\n',mD_t);
%         
%         fprintf('Mean Error Percentage on A = %d\n',m_difA);
%         fprintf('Mean Error Percentage on HD = %d\n',m_difHD);
%         fprintf('Mean Error Percentage on VD = %d\n',m_difVD);
%         fprintf('Mean Error Percentage on D = %d\n\n',m_difD);

        % Energy
        eA_r=0; % Energy of A
        eHD_r=0; % Energy of HD
        eVD_r=0; % Energy of VD
        eD_r=0; % Energy of D
        
        eA_t=0; 
        eHD_t=0; 
        eVD_t=0; 
        eD_t=0; 

        for i=1: size(A_sub_r,1)
            for j=1:size(A_sub_r,2)
                eA_r =eA_r+A_sub_r(i,j).^2;
                eHD_r=eHD_r+HD_sub_r(i,j).^2;
                eVD_r=eVD_r+VD_sub_r(i,j).^2;
                eD_r =eD_r+D_sub_r(i,j).^2;
                
                eA_t =eA_t+A_sub_t(i,j).^2;
                eHD_t=eHD_t+HD_sub_t(i,j).^2;
                eVD_t=eVD_t+VD_sub_t(i,j).^2;
                eD_t =eD_t+D_sub_t(i,j).^2;
            end
        end
        
        e_difA=100*(eA_r-eA_t)/eA_r;
        e_difHD=100*(eHD_r-eHD_t)/eHD_r;
        e_difVD=100*(eVD_r-eVD_t)/eVD_r;
        e_difD=100*(eD_r-eD_t)/eD_r;
% 
%         fprintf('\n');
%         fprintf('Energy of A_r = %d\n',eA_r);
%         fprintf('Energy of HD_r = %d\n',eHD_r);
%         fprintf('Energy of VD_r = %d\n',eVD_r);
%         fprintf('Energy of D_r = %d\n',eD_r);
% 
%         fprintf('Energy of A_t = %d\n',eA_t);
%         fprintf('Energy of HD_t = %d\n',eHD_t);
%         fprintf('Energy of VD_t = %d\n',eVD_t);
%         fprintf('Energy of D_t = %d\n',eD_t);
%         
%         fprintf('Energy Error Percentage on A = %d\n',e_difA);
%         fprintf('Energy Error Percentage on HD = %d\n',e_difHD);
%         fprintf('Energy Error Percentage on VD = %d\n',e_difVD);
%         fprintf('Energy Error Percentage on D = %d\n\n',e_difD);

        % Variance
        vA_r=0; 
        vHD_r=0; 
        vVD_r=0;
        vD_r=0; 
        
        vA_t=0; 
        vHD_t=0; 
        vVD_t=0; 
        vD_t=0; 

        for i=1: size(A_sub_r,1)
            for j=1:size(A_sub_r,2)
                vA_r=vA_r+(A_sub_r(i,j)-mA_r).^2;
                vHD_r=vHD_r+(HD_sub_r(i,j)-mHD_r).^2;
                vVD_r=vVD_r+(VD_sub_r(i,j)-mVD_r).^2;
                vD_r=vD_r+(D_sub_r(i,j)-mD_r).^2;
                
                vA_t =vA_t +(A_sub_t(i,j)-mA_t).^2;
                vHD_t=vHD_t+(HD_sub_t(i,j)-mHD_t).^2;
                vVD_t=vVD_t+(VD_sub_t(i,j)-mVD_t).^2;
                vD_t =vD_t +(D_sub_t(i,j)-mD_t).^2;
            end
        end
        sdA_r=sqrt(vA_r);
        sdHD_r=sqrt(vHD_r);
        sdVD_r=sqrt(vVD_r);
        sdD_r=sqrt(vD_r);
        
        sdA_t=sqrt(vA_t);
        sdHD_t=sqrt(vHD_t);
        sdVD_t=sqrt(vVD_t);
        sdD_t=sqrt(vD_t);
        
        sd_difA=100*(sdA_r-sdA_t)/sdA_r;
        sd_difHD=100*(sdHD_r-sdHD_t)/sdHD_r;
        sd_difVD=100*(sdVD_r-sdVD_t)/sdVD_r;
        sd_difD=100*(sdD_r-sdD_t)/sdD_r;

%         fprintf('\n');
%         fprintf('Standard Deviation of A_r = %d\n',vA_r);
%         fprintf('Standard Deviation of HD_r = %d\n',vHD_r);
%         fprintf('Standard Deviation of VD_r = %d\n',vVD_r);
%         fprintf('Standard Deviation of D_r = %d\n',vD_r);
%       
%         fprintf('Standard Deviation of A_t = %d\n',vA_t);
%         fprintf('Standard Deviation of HD_t = %d\n',vHD_t);
%         fprintf('Standard Deviation of VD_t = %d\n',vVD_t);
%         fprintf('Standard Deviation of D_t = %d\n',vD_t);
%         
%         fprintf('Standard Deviation Error Percentage on A = %d\n',sd_difA);
%         fprintf('Standard Deviation Error Percentage on H = %d\n',sd_difHD);
%         fprintf('Standard Deviation Error Percentage on V = %d\n',sd_difVD);
%         fprintf('Standard Deviation Error Percentage on D = %d\n\n',sd_difD);

        % Entropy
        qA_r=0; % Entropy of A
        qHD_r=0; % Entropy of HD
        qVD_r=0; % Entropy of VD
        qD_r=0; % Entropy of D

        
        qA_t=0; % Entropy of A
        qHD_t=0; % Entropy of HD
        qVD_t=0; % Entropy of VD
        qD_t=0; % Entropy of D

        for i=1: size(A_sub_r,1)
            for j=1:size(A_sub_r,2)
                qA_r =qA_r-(A_sub_r(i,j).^2*log2((A_sub_r(i,j))^.2));
                qHD_r=qHD_r-(HD_sub_r(i,j).^2*log2((HD_sub_r(i,j))^.2));
                qVD_r=qVD_r-(VD_sub_r(i,j).^2*log2((VD_sub_r(i,j))^.2));
                qD_r =qD_r-(D_sub_r(i,j).^2*log2((D_sub_r(i,j))^.2));
                
                qA_t =qA_t-(A_sub_t(i,j).^2*log2((A_sub_t(i,j))^.2));
                qHD_t=qHD_t-(HD_sub_t(i,j).^2*log2((HD_sub_t(i,j))^.2));
                qVD_t=qVD_t-(VD_sub_t(i,j).^2*log2((VD_sub_t(i,j))^.2));
                qD_t =qD_t-(D_sub_t(i,j).^2*log2((D_sub_t(i,j))^.2));
            end
        end
        qA_r=norm(qA_r);
        qHD_r=norm(qHD_r);
        qVD_r=norm(qVD_r);
        qD_r=norm(qD_r);
        
        qA_t=norm(qA_t);
        qHD_t=norm(qHD_t);
        qVD_t=norm(qVD_t);
        qD_t=norm(qD_t);
        
        q_difA=100*(qA_r-qA_t)/qA_r;
        q_difHD=100*(qHD_r-qHD_t)/qHD_r;
        q_difVD=100*(qVD_r-qVD_t)/qVD_r;
        q_difD=100*(qD_r-qD_t)/qD_r;
        
%         fprintf('\n');
%         fprintf('Entropy of A_r = %d\n',norm(qA_r));
%         fprintf('Entropy of HD_r = %d\n',norm(qHD_r));
%         fprintf('Entropy of VD_r = %d\n',norm(qVD_r));
%         fprintf('Entropy of D_r = %d\n',norm(qD_r));
%       
%         fprintf('Entropy of A_t = %d\n',norm(qA_t));
%         fprintf('Entropy of HD_t = %d\n',norm(qHD_t));
%         fprintf('Entropy of VD_t = %d\n',norm(qVD_t));
%         fprintf('Entropy of D_t = %d\n',norm(qD_t));
%         
%         fprintf('Entropy Error Percentage on A = %d\n',q_difA);
%         fprintf('Entropy Error Percentage on HD = %d\n',q_difHD);
%         fprintf('Entropy Error Percentage on VD = %d\n',q_difVD);
%         fprintf('Entropy Error Percentage on D = %d\n\n',q_difD);

        
        %% Save variables (SV)
        SV(1+(m-1)/w,1,1+(n-1)/w)=w; % window size
        
        SV(1+(m-1)/w,2,1+(n-1)/w)=m; % starting row
        SV(1+(m-1)/w,3,1+(n-1)/w)=m+w; % last row
        SV(1+(m-1)/w,4,1+(n-1)/w)=n; % starting column
        SV(1+(m-1)/w,5,1+(n-1)/w)=n+w; % last column
        
        %LL, H, V, D
        SV(1+(m-1)/w,6,1+(n-1)/w)=mA_r; % mean of A of ref 
        SV(1+(m-1)/w,7,1+(n-1)/w)=mA_t; % mean of A of test
        SV(1+(m-1)/w,8,1+(n-1)/w)=mH_r; % mean of H of ref 
        SV(1+(m-1)/w,9,1+(n-1)/w)=mH_t; % mean of H of test 
        SV(1+(m-1)/w,10,1+(n-1)/w)=mV_r; % mean of V of ref 
        SV(1+(m-1)/w,11,1+(n-1)/w)=mV_t; % mean of V of test
        SV(1+(m-1)/w,12,1+(n-1)/w)=mD_r; % mean of D of ref 
        SV(1+(m-1)/w,13,1+(n-1)/w)=mD_t; % mean of D of test
        SV(1+(m-1)/w,14,1+(n-1)/w)=m_difA; % mean error percentage of A 
        SV(1+(m-1)/w,15,1+(n-1)/w)=m_difH; % mean error percentage of H 
        SV(1+(m-1)/w,16,1+(n-1)/w)=m_difV; % mean error percentage of V 
        SV(1+(m-1)/w,17,1+(n-1)/w)=m_difD; % mean error percentage of D 
        
        SV(1+(m-1)/w,18,1+(n-1)/w)=eA_r; % energy of A of ref 
        SV(1+(m-1)/w,19,1+(n-1)/w)=eA_t; % energy of A of test
        SV(1+(m-1)/w,20,1+(n-1)/w)=eH_r; % energy of H of ref 
        SV(1+(m-1)/w,21,1+(n-1)/w)=eH_t; % energy of H of test
        SV(1+(m-1)/w,22,1+(n-1)/w)=eV_r; % energy of V of ref 
        SV(1+(m-1)/w,23,1+(n-1)/w)=eV_t; % energy of V of test
        SV(1+(m-1)/w,24,1+(n-1)/w)=eD_r; % energy of D of ref 
        SV(1+(m-1)/w,25,1+(n-1)/w)=eD_t; % energy of D of test
        SV(1+(m-1)/w,26,1+(n-1)/w)=e_difA; % energy error percentage of A
        SV(1+(m-1)/w,27,1+(n-1)/w)=e_difH; % energy error percentage of H
        SV(1+(m-1)/w,28,1+(n-1)/w)=e_difV; % energy error percentage of V
        SV(1+(m-1)/w,29,1+(n-1)/w)=e_difD; % energy error percentage of D
        
        SV(1+(m-1)/w,30,1+(n-1)/w)=sdA_r; % standard deviation of A of ref 
        SV(1+(m-1)/w,31,1+(n-1)/w)=sdA_t; % standard deviation of A of test
        SV(1+(m-1)/w,32,1+(n-1)/w)=sdH_r; % standard deviation of H of ref 
        SV(1+(m-1)/w,33,1+(n-1)/w)=sdH_t; % standard deviation of H of test
        SV(1+(m-1)/w,34,1+(n-1)/w)=sdV_r; % standard deviation of V of ref 
        SV(1+(m-1)/w,35,1+(n-1)/w)=sdV_t; % standard deviation of V of test
        SV(1+(m-1)/w,36,1+(n-1)/w)=sdD_r; % standard deviation of D of ref 
        SV(1+(m-1)/w,37,1+(n-1)/w)=sdD_t; % standard deviation of D of test
        SV(1+(m-1)/w,38,1+(n-1)/w)=sd_difA; % standard deviation error percentage of A 
        SV(1+(m-1)/w,39,1+(n-1)/w)=sd_difH; % standard deviation error percentage of H 
        SV(1+(m-1)/w,40,1+(n-1)/w)=sd_difV; % standard deviation error percentage of V 
        SV(1+(m-1)/w,41,1+(n-1)/w)=sd_difD; % standard deviation error percentage of D 
        
        SV(1+(m-1)/w,42,1+(n-1)/w)=qA_r; % entropy of A of ref 
        SV(1+(m-1)/w,43,1+(n-1)/w)=qA_t; % entropy of A of test
        SV(1+(m-1)/w,44,1+(n-1)/w)=qH_r; % entropy of H of ref 
        SV(1+(m-1)/w,45,1+(n-1)/w)=qH_t; % entropy of H of test
        SV(1+(m-1)/w,46,1+(n-1)/w)=qV_r; % entropy of V of ref 
        SV(1+(m-1)/w,47,1+(n-1)/w)=qV_t; % entropy of V of test
        SV(1+(m-1)/w,48,1+(n-1)/w)=qD_r; % entropy of D of ref 
        SV(1+(m-1)/w,49,1+(n-1)/w)=qD_t; % entropy of D of test
        SV(1+(m-1)/w,50,1+(n-1)/w)=q_difA; % entropy error percentage of A 
        SV(1+(m-1)/w,51,1+(n-1)/w)=q_difH; % entropy error percentage of H 
        SV(1+(m-1)/w,52,1+(n-1)/w)=q_difV; % entropy error percentage of V 
        SV(1+(m-1)/w,53,1+(n-1)/w)=q_difD; % entropy error percentage of D 
        
        
        %No LL, HD, VD
        SV(1+(m-1)/w,54,1+(n-1)/w)=mHD_r; % mean of HD of ref         
        SV(1+(m-1)/w,55,1+(n-1)/w)=mHD_t; % mean of HD of test 
        SV(1+(m-1)/w,56,1+(n-1)/w)=mVD_r; % mean of VD of ref 
        SV(1+(m-1)/w,57,1+(n-1)/w)=mVD_t; % mean of VD of test 
        SV(1+(m-1)/w,58,1+(n-1)/w)=m_difHD; % percentage error of HD 
        SV(1+(m-1)/w,59,1+(n-1)/w)=m_difVD; % percentage error of VD 
        
                
        SV(1+(m-1)/w,60,1+(n-1)/w)=eHD_r; % energy of HD of ref 
        SV(1+(m-1)/w,61,1+(n-1)/w)=eHD_t; % energy of HD of test
        SV(1+(m-1)/w,62,1+(n-1)/w)=eVD_r; % energy of VD of ref 
        SV(1+(m-1)/w,63,1+(n-1)/w)=eVD_t; % energy of VD of test
        SV(1+(m-1)/w,64,1+(n-1)/w)=e_difHD; % percentage energy of HD
        SV(1+(m-1)/w,65,1+(n-1)/w)=e_difVD; % percentage energy of VD
             
        SV(1+(m-1)/w,66,1+(n-1)/w)=sdHD_r; % standard deviation of HD of ref 
        SV(1+(m-1)/w,67,1+(n-1)/w)=sdHD_t; % standard deviation of HD of test
        SV(1+(m-1)/w,68,1+(n-1)/w)=sdVD_r; % standard deviation of VD of ref 
        SV(1+(m-1)/w,69,1+(n-1)/w)=sdVD_t; % standard deviation of VD of test
        SV(1+(m-1)/w,70,1+(n-1)/w)=sd_difHD; % percentage standard deviation of HD
        SV(1+(m-1)/w,71,1+(n-1)/w)=sd_difVD; % percentage standard deviation of VD
        
        SV(1+(m-1)/w,72,1+(n-1)/w)=qHD_r; % entropy of HD of ref 
        SV(1+(m-1)/w,73,1+(n-1)/w)=qHD_t; % entropy of HD of test
        SV(1+(m-1)/w,74,1+(n-1)/w)=qVD_r; % entropy of VD of ref 
        SV(1+(m-1)/w,75,1+(n-1)/w)=qVD_t; % entropy of VD of test
        SV(1+(m-1)/w,76,1+(n-1)/w)=q_difHD; % entropy error percentage of HD
        SV(1+(m-1)/w,77,1+(n-1)/w)=q_difVD; % entrop error percentage  of VD
                
%                
%         fprintf('\n\n');
        
        
  end
end