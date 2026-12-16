% script to separate the NL data into arrays for bootstrapping.
% J Maule - 16th Dec 2026
clear
%% load in whole data set
NLProcessedData = 'C:\Users\Dr John Maule\GitHub\arc_whitePaper\data\processed\nanoLambda\NL_sub.csv';
% ^^ the NL_sub.csv file appears to come from script preProcessNL

% use lines from generateFigures. This includes filtering to remove dark
% noise, based on lowest 10% of readings across all data (regardless of
% season/location)
data.NL = readmatrix(NLProcessedData)'; % order: LLM, SLM, L+M, season, location, CL (`sussex_nanolambda/arc_plotMB.m`)
data.NL_denoised = removeNLdarknoise(data.NL,10);

%% split NL data by location & season, then recombine
% lines as originally written for generateFigures.m
% this is to allow us to evaluate the brightest per season/location, rather
% than across the whole data set - 16th Dec 2026 JMaule

for L = 0:1 % location
    for S = 1:4 % season
        NL_Split_Cell{L+1,S} = data.NL_denoised(:,data.NL_denoised(5,:)==L & data.NL_denoised(4,:)==S);
    end
end

data.NL_denoised_brightest1pc = [];
for L = 0:1
    for S = 1:4
        % get top 1% per location and season, assemble in one array
        data.NL_denoised_brightest1pc = [data.NL_denoised_brightest1pc removeNLdarknoise(NL_Split_Cell{L+1,S},99)];
    end
end

% NL arrays are now in NL_Split_Cell, arranged such that the top row of
% cells is for location 0 (Tromso, I think) and the bottom row is location 
% 1 (Oslo, I think). Columns correspond to seasons 1-4 ('Summer','Autumn',
% 'Winter','Spring', I think). The decoding is based on lines 15 and 16 in
% generateFigures

% Note that arrays themselves are already filtered for "dark noise" - if we
% are happy with the 10% criterion. AND, they are arranged with a reading
% per COLUMN and the LLM, SLM, LUM, season, location, CL in the ROWS.

% example - to get the array for Oslo in the Spring use :
% oslo_spring = NL_Split_Cell{1,4};

%% grabbing the psychophysics means for easy bootstrap comparisons
PPProcessedData = 'C:\Users\Dr John Maule\GitHub\arc_whitePaper\data\processed\psychophysics\resultsTable.csv';

% use lines from generateFigures
data.PP = readtable(PPProcessedData);
[data.PP,data.PP_pptCodes] = transformPPData(data.PP);
data.PP_excludeRecentTravellers = false;
data.PP_pptsToExclude = getExclusions(data.PP_excludeRecentTravellers);
[data.PP,data.PP_pptCodes] = excludePpts(data.PP,data.PP_pptCodes,data.PP_pptsToExclude);

% and the means as calculated in ppVsEnvironment
data_PP = data.PP; % renaming as happens in transfer to the function
% this block modified from the block starting at line 135
for location = [0,1]
    for season = 1:4
        LLM_PP_mean(location+1, season) = mean(data_PP(1,data_PP(5,:) == location & data_PP(4,:) == season),"omitnan");
        SLM_PP_mean(location+1, season) = mean(data_PP(2,data_PP(5,:) == location & data_PP(4,:) == season),"omitnan");
    end
end

% I have checked these means against those plotted (using the data pointer)
% by generateFigures, and they are the same, so any bootstrapping done here 
% is based on the same data as being plotted in that script as of 16th Dec

% as with the cell arrays above, for LLM_PP_mean and SLM_PP_mean location 
% and season are organised into rows and columns, respectively, in the same 
% order as in the cell arrays.