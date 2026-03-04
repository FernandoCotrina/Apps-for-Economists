// ========================================
// Topic: Basics of EViews
// Description: Basic use of Commands
// Date saved: 2026-02-05
// ========================================

# ========================================
# Creating Workfile
# ========================================

# To create a Dated Workfile:
wfcreate(wf=monthly, page=dated) m 1950 2012
-> The new Workfile is named MONTHLY containing a single page
 > named DATED, structured as a monthly from 1950 to 2012.

# To create an Undated Workfile:
wfcreate(wf=undated, page=state) u 50
-> The new Workfile is named UNDATED containing a single page
 > named State, structured as undated workfile with 50 observations.

# To create a Balanced Panel:
wfcreate(wf=panel, page=country) q 1950 2010 100
-> The new Workfile is named PANEL containing a single page
 > named Country, structured as a panel workfile with 100
 > cross-sections of quaterly data from 1950 to 2010.

# ========================================
# Creating Workfile from a Foreign Data Source
# ========================================

# Import data using commands:
wfopen(page=panel) "c:\panel.xlsx"
-> This creates a new workfile page named PANEL.

# Transposing Data from Foreign Files:
-> Example: Bureau of Economics Analysis.
 > Columns show dates.
 > Rows show the percent change.
[Check] Read Series by row (transpose incoming data)
wfopen(page=transpose) "c:\transpose.xlsx" byrow

# ========================================
# Workfile Pages
# ========================================

# Specify by Frequency/Range:
-> To create a new page is by describing its structure.

# Load/Import Workfile Page:
-> To create a new page is by loading existing data.

# Paste from Clipboard as Page:
-> To creat a new page is by Copy/Paste from Clipboard.

# Copy/Extract from Current Page:
-> By Link to New Page: The new page to be linked to the source page.
-> By Value to New Page or Workile: The new page is a copy of the data

# Specify by Identifier Series:
-> To create a new page based on the original structure of the existing page.

// ========================================
// Topic: Samples
// Description: Basic use of Commands
// Date saved: 2026-02-07
// ========================================

# Command:
smpl

# Changing the Sample in Time Series Data:
-> Monthly: 1900m1 2014m6
-> Quaterly: 1900q1 2014q3
-> Annualy: 1900 2014
-> Date pairs: 1900m1 1950m12 1970m1 2020m12

# Changing the Sample in Cross-Section Data:
-> Range: 3 11
-> Non-consecutive pairs: 3 3 11 11 16 24

# Sample Keywords:
-> All observations: @all
-> First to Last: @first @last
-> First only: @first @first
-> Last only: @last @last
# Mathematical Expressions:
-> @first+12 @last
-> @first @first+14
-> @first @last-17
-> @last-14 @last
-> 1960m3 1960m3+11

# "If" Condition:
-> Example 1:
var-var(-1)>0
-> Example 2:
(unemployment>4 and unemployment<6) or var=var(-1)

# Sample Objects:
-> If you need to work with a number of different samples, 
    it may be useful to define these samples as Objects.

