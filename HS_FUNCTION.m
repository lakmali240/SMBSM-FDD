function [im_0_r, im_0_t]=HS_FUNCTION(im_r,im_t)

% im_r=imread('p2.jpg');

if(size(im_r,3)~=1)
        im_r = rgb2gray(im_r);
        im_r=uint8(im_r);
end
    
im_0_r=histeq(im_r);
im_1_r=exact_histogram(im_r);

H_r=imhist(im_r);
H_0_r=imhist(im_0_r);
H_1_r=imhist(im_1_r);

% Original image
%--------------------------------------------------------------------------

figure('color',[1 1 1]) 
h_im_r=axes('units','normalized','position',[0.05 0.1 0.4 0.8]);
imshow(im_r)


h_h_r=axes('units','normalized','position',[0.55 0.1 0.4 0.8]);
bar(0:255,H_r,'b');
set(h_h_r,'xlim',[0 255],'FontSize',15,'FontWeight','bold')
set(get(h_h_r,'Title'),'String','Original Ref Image','FontSize',20,'FontWeight','bold')

Ylim_ref=get(h_h_r,'ylim');

% Histogram equalization example and comparison
%==========================================================================

% Classical histogram equalization
%--------------------------------------------------------------------------
figure('color',[1 1 1]) 
h_im_r=axes('units','normalized','position',[0.05 0.1 0.4 0.8]);
imshow(im_0_r)

subplot(2,2,4,'align');
h_h_r=axes('units','normalized','position',[0.55 0.1 0.4 0.8]);
bar(0:255,H_0_r,'b');
set(h_h_r,'xlim',[0 255],'ylim',Ylim_ref,'FontSize',15,'FontWeight','bold')
set(get(h_h_r,'Title'),'String','Histogram Specification on Ref Image','FontSize',20,'FontWeight','bold')

% % Exact histogram equalization
% %--------------------------------------------------------------------------
% figure('color',[1 1 1]) 
% h_im_r=axes('units','normalized','position',[0.05 0.1 0.4 0.8]);
% imshow(im_1_r)
% 
% h_h_r=axes('units','normalized','position',[0.55 0.1 0.4 0.8]);
% bar(0:255,H_1_r,'r');
% set(h_h_r,'xlim',[0 255],'ylim',Ylim_ref,'FontSize',15,'FontWeight','bold')
% set(get(h_h_r,'Title'),'String','Exact Histogram Equalization','FontSize',20,'FontWeight','bold')

%%
% im_t=imread('p2_test2.jpg');

if(size(im_t,3)~=1)
        im_t = rgb2gray(im_t);
        im_t=uint8(im_t);
end
    
im_0_t=histeq(im_t);
im_1_t=exact_histogram(im_t);

H_t=imhist(im_t);
H_0_t=imhist(im_0_t);
H_1_t=imhist(im_1_t);

% Original image
%--------------------------------------------------------------------------

figure('color',[1 1 1]) 
h_im_t=axes('units','normalized','position',[0.05 0.1 0.4 0.8]);
imshow(im_t)

h_h_t=axes('units','normalized','position',[0.55 0.1 0.4 0.8]);
bar(0:255,H_t,'b');
set(h_h_t,'xlim',[0 255],'FontSize',15,'FontWeight','bold')
set(get(h_h_t,'Title'),'String','Original Test Image','FontSize',20,'FontWeight','bold')

Ylim_ref=get(h_h_t,'ylim');

% Histogram equalization example and comparison
%==========================================================================

% Classical histogram equalization
%--------------------------------------------------------------------------
figure('color',[1 1 1]) 
h_im_t=axes('units','normalized','position',[0.05 0.1 0.4 0.8]);
imshow(im_0_t)


h_h_t=axes('units','normalized','position',[0.55 0.1 0.4 0.8]);
bar(0:255,H_0_t,'b');
set(h_h_t,'xlim',[0 255],'ylim',Ylim_ref,'FontSize',15,'FontWeight','bold')
set(get(h_h_t,'Title'),'String','Histogram Specification on Test image','FontSize',20,'FontWeight','bold')

% % Exact histogram equalization
% %--------------------------------------------------------------------------
% figure('color',[1 1 1]) 
% h_im_t=axes('units','normalized','position',[0.05 0.1 0.4 0.8]);
% imshow(im_1_t)
% 
% h_h_t=axes('units','normalized','position',[0.55 0.1 0.4 0.8]);
% bar(0:255,H_1_t,'r');
% set(h_h_t,'xlim',[0 255],'ylim',Ylim_ref,'FontSize',15,'FontWeight','bold')
% set(get(h_h_t,'Title'),'String','Exact Histogram Equalization','FontSize',20,'FontWeight','bold')