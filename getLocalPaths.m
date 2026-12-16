function localPaths = getLocalPaths

% This file isn't tracked by git, because it will vary per user/OS.
% Fill it in, and remove the error line.
% It's ignored using this technique: https://stackoverflow.com/a/39776107/6464224
% To set it to be ignored run `git update-index --skip-worktree getLocalPaths.m`
% To unignore it run `git update-index --no-skip-worktree getLocalPaths.m`

localPaths.GoProRawData = '';
localPaths.GoProProcessedData = '';
localPaths.GoProProcessedData_whiteSniffer = '';

localPaths.NLRawData = '';
localPaths.NLProcessedData = 'C:\Users\Dr John Maule\GitHub\arc_whitePaper\data\processed\nanoLambda\NL_sub.csv';

localPaths.HSRawData = '';
localPaths.HSLMSImages = '';
localPaths.HSProcessedData = '';

localPaths.PPRawData = '';
localPaths.PPProcessedData = 'C:\Users\Dr John Maule\GitHub\arc_whitePaper\data\processed\psychophysics\resultsTable.csv';

localPaths.QuestionnaireRawData = '';

end
