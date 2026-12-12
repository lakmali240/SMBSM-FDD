
%% Initiation
    clear all; close all; clc;
    tic % Start the stopwatch

%% Sub-window size
    w=6; % Sub-window size

%% Acceptable Error Percentages

    am_difHD=20 ; % Acceptable mean error percentage
    am_difVD=20 ; % Acceptable mean error percentage
    ae_difHD=15 ; % Acceptable energy error percentage 
    ae_difVD=15 ; % Acceptable energy error percentage
    asd_difHD=10 ; % Acceptable standard deviation error percentage
    asd_difVD=10 ; % Acceptable standard deviation error percentage
    aq_difHD=5 ; % Acceptable entropy error percentage
    aq_difVD=5 ; % Acceptable entropy error percentage

%% Notations, Histogram Specification, and Median-Mean Based Sub-Image-Clipped Histogram Equalization (MMSICHE)

    % r - reference image
    % t - test image
    % L - coarse details
    % H - horizontal details
    % V - vertical details
    % D - diagona details
    
    x_r_Original=imread('p6_r.jpg');
    x_t_Original=imread('p6_t.jpg');
        
    % RGB to Gray =========================================================
    if(size(x_r_Original,3)~=1)
        x_r_OriginalGray = rgb2gray(x_r_Original);
        x_r_OriginalGray=uint8(x_r_OriginalGray);
    end
    if(size(x_t_Original,3)~=1)
        x_t_OriginalGray = rgb2gray(x_t_Original);
        x_t_OriginalGray=uint8(x_t_OriginalGray);
    end  
     
    % Histogram Specification =============================================
    [x_r_HS,x_t_HS]=HS_FUNCTION(x_r_OriginalGray, x_t_OriginalGray);   
       
    % Median-Mean Based Sub-Image-Clipped Histogram Equalization (MMSICHE)=
    x_r=MMSICHE_FUNCTION(x_r_HS);
    x_t=MMSICHE_FUNCTION(x_t_HS);   
    
    
    % Hysteresis process ==================================================
%     [tri,x_r]=hysteresis3d(x_r,0.8,1,8);
%     [tri,x_t]=hysteresis3d(x_t,0.8,1,8);

    figure (05);
    subplot(2,2,1,'align');imshow(x_r_HS,[]);title('Ref HS');
    subplot(2,2,2,'align');imshow(x_r,[]);title('Ref MMSICHE');
    subplot(2,2,3,'align');imshow(x_t_HS,[]);title('Test HS');
    subplot(2,2,4,'align');imshow(x_t,[]);title('Test MMSICHE');
   
            
    fprintf('Dimension of ref image=%d * %d\n',size(x_r,1),size(x_r,2));
    fprintf('Dimension of test image=%d * %d\n',size(x_t,1),size(x_t,2));

%% Wavelet Decomposition Done Twice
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
    
     
    
    cAHD_r=cAH_r+cAD_r; % H + D of the ref image
    cAVD_r=cAV_r+cAD_r; % V + D of the ref image
    
    cAHD_t=cAH_t+cAD_t; % V + D of the test image
    cAVD_t=cAV_t+cAD_t; % V + D of the test image
    
    figure (06)
    imshow(Level2_r,'Colormap',gray);title('Wavelet Decomposition on Ref Image');
    figure (07)
    imshow(Level2_t,'Colormap',gray);title('Wavelet Decomposition on Test Image');

    fprintf('Dimension of cA_r=%d * %d\n',size(cA_r,1),size(cA_r,2));
    fprintf('Dimension of cAA_r=%d * %d\n',size(cAA_r,1),size(cAA_r,2));
    fprintf('Window Size=%d * %d\n\n',w,w);
    
%% Faults Detection NO L, HD, VD

    % Calculations on ref image ===========================================
    % (Mean, Energy, Standard deviation, and Entropy)
    [mean,energy,standardDev,entropy]= overallCal(x_r);
    % Window wise calculations on test image ==============================
    % (Mean, Energy, Standard deviation, and Entropy)
    SV =LL_H_V_DandNoLL_HD_VD(w,x_r,x_t);
    
%     % Faults detection based on mean ======================================
%     for p=1:w:(size(cAA_r,1)-w)
%       for q=1:w:(size(cAA_r,2)-w)  
% 
%           if abs(SV(1+(p-1)/w,58,1+(q-1)/w))>am_difHD 
%               cAHD_t(SV(1+(p-1)/w,2,1+(q-1)/w):SV(1+(p-1)/w,3,1+(q-1)/w),SV(1+(p-1)/w,4,1+(q-1)/w):SV(1+(p-1)/w,5,1+(q-1)/w))=255;
%           end
%           if abs(SV(1+(p-1)/w,59,1+(q-1)/w))>am_difVD 
%               cAVD_t(SV(1+(p-1)/w,2,1+(q-1)/w):SV(1+(p-1)/w,3,1+(q-1)/w),SV(1+(p-1)/w,4,1+(q-1)/w):SV(1+(p-1)/w,5,1+(q-1)/w))=255;
%           end   
% 
%       end
%     end
%     
%     % Hysteresis process is done on the faults found using mean ===========
%     [tri,cAHD_t]=hysteresis3d(cAHD_t,0.1,0.3,8);
%     [tri,cAVD_t]=hysteresis3d(cAVD_t,0.1,0.3,8);
%     
%     Level2_t=[cAA_t,cAHD_t; cAVD_t,cAD_t];
%     figure (08)
%     imshow(Level2_t,'Colormap',gray); title('Faults Detection based on Mean');
%     
    % Faults detection based on energ and standard deviation ==============
%     [cAA_t,cAH_t,cAV_t,cAD_t] = dwt2(cA_t,wavename); 
%     cAHD_t=cAH_t+cAD_t;
%     cAVD_t=cAV_t+cAD_t;
    
     for p=1:w:(size(cAA_r,1)-w)
      for q=1:w:(size(cAA_r,2)-w)  

          if abs(SV(1+(p-1)/w,64,1+(q-1)/w))>ae_difHD && abs(SV(1+(p-1)/w,70,1+(q-1)/w))>asd_difHD && abs(SV(1+(p-1)/w,58,1+(q-1)/w))>am_difHD 
              cAHD_t(SV(1+(p-1)/w,2,1+(q-1)/w):SV(1+(p-1)/w,3,1+(q-1)/w),SV(1+(p-1)/w,4,1+(q-1)/w):SV(1+(p-1)/w,5,1+(q-1)/w))=255; 
          else
              cAHD_t(SV(1+(p-1)/w,2,1+(q-1)/w):SV(1+(p-1)/w,3,1+(q-1)/w),SV(1+(p-1)/w,4,1+(q-1)/w):SV(1+(p-1)/w,5,1+(q-1)/w))=0; 
          end 
          if abs(SV(1+(p-1)/w,65,1+(q-1)/w))>ae_difVD && abs(SV(1+(p-1)/w,71,1+(q-1)/w))>asd_difVD && abs(SV(1+(p-1)/w,59,1+(q-1)/w))>am_difVD 
              cAVD_t(SV(1+(p-1)/w,2,1+(q-1)/w):SV(1+(p-1)/w,3,1+(q-1)/w),SV(1+(p-1)/w,4,1+(q-1)/w):SV(1+(p-1)/w,5,1+(q-1)/w))=255;
          else
              cAVD_t(SV(1+(p-1)/w,2,1+(q-1)/w):SV(1+(p-1)/w,3,1+(q-1)/w),SV(1+(p-1)/w,4,1+(q-1)/w):SV(1+(p-1)/w,5,1+(q-1)/w))=0;
          end     

      end
     end
       
    Level2_t=[cAA_t,cAHD_t; cAVD_t,cAD_t]; 
    figure (09)
    imshow(Level2_t,'Colormap',gray); title('Faults Detection based on Energ and Standard Deviation');   
    
     % Hysteresis process =================================================
     [tri,cAHD_t]=hysteresis3d(cAHD_t,0.1,0.5,8);
     [tri,cAVD_t]=hysteresis3d(cAVD_t,0.1,0.5,8);
 
     % Displaying faults
    FaultsDet=cAHD_t+cAVD_t;
    figure (10)
    imshow(FaultsDet,'Colormap',gray); title('Faults Detection');   
        

toc % Stop the stopwatch
fprintf('End\n');

