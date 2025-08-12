The metrics available within WRES are listed below. They are organized by input data type and output data type. Transformations between data types are possible. For example, an ensemble forecast may be transformed into a single-valued forecast by calculating an ensemble average (e.g., mean). Similarly, a single-valued prediction may be transformed into a dichotomous prediction using an event threshold. 

When declaring use of the metric in a YAML file, use the name provided in the table below in lower case and replace any dashes, '-', with spaces, ' ', so that, for example, "Time-to-Peak Error" is declared as "time to peak error".		

\* To calculate the difference between a `predicted` and `baseline` dataset for this metric, simply add the word `difference` to the metric name.

\+ When the Mean Square Error Skill Score is declared without an explicit `baseline`, a default baseline of climatology is used (i.e., the variance of the observations). In this case, the score is equivalent to the Nash-Sutcliffe Efficiency.

ǂ These metrics reveal the paired values directly, rather than summarizing the paired values with statistics. As such, these metrics generate voluminous outputs and should be used with caution, particularly when the evaluation contains a large number of paired values. In such cases, it is not recommended to generate `svg` graphics, as these graphics are encoded with uncompressed text, which will be extremely large. The `spaghetti plot` contains the paired values from all ensemble forecast traces, so the outputs associated with this metric are particularly large.

<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<link type="text/css" rel="stylesheet" href="resources/sheet.css" >
<div class="ritz grid-container" dir="ltr">
   <table class="waffle" cellspacing="0" cellpadding="0">
      <tbody>
      <thead>
         <tr>
            <th class="row-header freezebar-origin-ltr"></th>
            <th id="2047196827C0" style="width:228px;" class="column-headers-background">A</th>
            <th id="2047196827C1" style="width:295px;" class="column-headers-background">B</th>
            <th id="2047196827C2" style="width:134px;" class="column-headers-background">C</th>
         </tr>
      </thead>
         <tr style="height: 19px">
            <th id="2047196827R0" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">1</div>
            </th>
            <td class="s0" dir="ltr">INPUT TYPE (PAIRED VALUES)</td>
            <td class="s0" dir="ltr">METRIC NAME</td>
            <td class="s0" dir="ltr">OUTPUT TYPE</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R1" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">2</div>
            </th>
            <td class="s1" dir="ltr" rowspan="19">SINGLE VALUED</td>
            <td class="s2" dir="ltr">Bias Fraction*</td>
            <td class="s3" dir="ltr" rowspan="15">SCORE</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R2" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">3</div>
            </th>
            <td class="s2" dir="ltr">Coefficient of Determination*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R3" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">4</div>
            </th>
            <td class="s2" dir="ltr">Pearson Correlation Coefficient*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R4" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">5</div>
            </th>
            <td class="s2" dir="ltr">Index of Agreement*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R5" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">6</div>
            </th>
            <td class="s2" dir="ltr">Mean Absolute Error*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R6" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">7</div>
            </th>
            <td class="s2" dir="ltr">Mean Error*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R6" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">8</div>
            </th>
            <td class="s2" dir="ltr">Median Error*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R7" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">9</div>
            </th>
            <td class="s2" dir="ltr">Root Mean Square Error*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R7" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">10</div>
            </th>
            <td class="s2" dir="ltr">Root Mean Square Error Normalized*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R7" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">11</div>
            </th>
            <td class="s2" dir="ltr">Sum Square Error*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R8" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">12</div>
            </th>
            <td class="s2" dir="ltr">Volumetric Efficiency*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R9" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">13</div>
            </th>
            <td class="s2" dir="ltr">Sample Size*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R10" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">14</div>
            </th>
            <td class="s2" dir="ltr">Kling Gupta Efficiency*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R11" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">15</div>
            </th>
            <td class="s2" dir="ltr">Mean Square Error*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R12" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">16</div>
            </th>
            <td class="s2" dir="ltr">Mean Square Error Skill Score+</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R13" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">17</div>
            </th>
            <td class="s4" dir="ltr">Quantile-Quantile Diagram</td>
            <td class="s5" dir="ltr" rowspan="4">DIAGRAM</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R14" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">18</div>
            </th>
            <td class="s4" dir="ltr">Box Plot of Errors</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R15" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">19</div>
            </th>
            <td class="s4" dir="ltr">Box Plot of Percentage Errors</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R15" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">20</div>
            </th>
            <td class="s4" dir="ltr">Scatter plotǂ</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R16" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">21</div>
            </th>
            <td class="s1" dir="ltr" rowspan="5">SINGLE VALUED TIME-SERIES</td>
            <td class="s2" dir="ltr">Time-To-Peak Error Summary Statistics</td>
            <td class="s3" dir="ltr" rowspan="2">SCORE</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R17" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">22</div>
            </th>
            <td class="s2 softmerge" dir="ltr">
               <div class="softmerge-inner" style="width:292px;left:-1px">Time-To-Peak Relative Error Summary Statistics</div>
            </td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R18" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">23</div>
            </th>
            <td class="s2" dir="ltr">Time-To-Peak Error</td>
            <td class="s6" dir="ltr" rowspan="3">PAIRED VALUES</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R19" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">24</div>
            </th>
            <td class="s4" dir="ltr">Time-To-Peak Relative Error</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R19" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">25</div>
            </th>
            <td class="s4" dir="ltr">Time Series Plotǂ </td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R20" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">26</div>
            </th>
            <td class="s1" dir="ltr" rowspan="5">DISCRETE PROBABILITY</td>
            <td class="s2" dir="ltr">Brier Score*</td>
            <td class="s3" dir="ltr" rowspan="3">SCORE</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R21" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">27</div>
            </th>
            <td class="s2" dir="ltr">Brier Skill Score</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R22" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">28</div>
            </th>
            <td class="s2" dir="ltr">Relative Operating Characteristic Score*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R23" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">29</div>
            </th>
            <td class="s2" dir="ltr">Reliability Diagram</td>
            <td class="s7" dir="ltr" rowspan="2">DIAGRAM</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R24" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">30</div>
            </th>
            <td class="s4" dir="ltr">Relative Operating Characteristic Diagram</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R25" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">31</div>
            </th>
            <td class="s1" dir="ltr" rowspan="7">DICHOTOMOUS</td>
            <td class="s2" dir="ltr">Critical Success Index*</td>
            <td class="s8" dir="ltr" rowspan="7">SCORE</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R26" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">32</div>
            </th>
            <td class="s2" dir="ltr">Threat Score*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R27" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">33</div>
            </th>
            <td class="s2" dir="ltr">Equitable Threat Score*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R28" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">34</div>
            </th>
            <td class="s2" dir="ltr">Frequency Bias*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R29" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">35</div>
            </th>
            <td class="s2" dir="ltr">Peirce Skill Score*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R30" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">36</div>
            </th>
            <td class="s2" dir="ltr">Probability of Detection*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R31" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">37</div>
            </th>
            <td class="s4" dir="ltr">Probability of False Detection*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R32" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">38</div>
            </th>
            <td class="s1" dir="ltr" rowspan="2">MULTICATEGORY</td>
            <td class="s2" dir="ltr">Contingency Table (2x2)</td>
            <td class="s9" dir="ltr" rowspan="1">TABLE</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R34" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">39</div>
            </th>
            <td class="s4" dir="ltr">Peirce Skill Score</td>
            <td class="s10" dir="ltr">SCORE</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R35" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">40</div>
            </th>
            <td class="s1" dir="ltr" rowspan="6">ENSEMBLE FORECAST</td>
            <td class="s2" dir="ltr">Sample Size</td>
            <td class="s3" dir="ltr" rowspan="3">SCORE</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R36" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">41</div>
            </th>
            <td class="s2" dir="ltr">Continuous Ranked Probability Score*</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R37" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">42</div>
            </th>
            <td class="s2" dir="ltr">Continuous Ranked Probability Skill Score</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R38" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">43</div>
            </th>
            <td class="s2" dir="ltr">Rank Histogram</td>
            <td class="s11" dir="ltr">DIAGRAM</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R39" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">44</div>
            </th>
            <td class="s2" dir="ltr">Box Plot of Errors by Observed Value</td>
            <td class="s12" dir="ltr" rowspan="2">BOXPLOT</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R40" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">45</div>
            </th>
            <td class="s4" dir="ltr">Box Plot of Errors by Forecast Value</td>
         </tr>
         <tr style="height: 19px">
            <th id="2047196827R35" style="height: 19px;" class="row-headers-background">
               <div class="row-header-wrapper" style="line-height: 19px">46</div>
            </th>
            <td class="s1" dir="ltr" rowspan="1">ENSEMBLE FORECAST TIME SERIES</td>
            <td class="s2" dir="ltr">Spaghetti Plotǂ</td>
            <td class="s3" dir="ltr" rowspan="1">PAIRED VALUES</td>
         </tr>
      </tbody>
   </table>
</div>

