

-- ============================================================================
-- need table: pivoted_lab
-- create data 2025.11.04
-- by Evan gao
-- v0.1
-- ============================================================================


DROP TABLE IF EXISTS gyf_first_day_lab_0; CREATE TABLE gyf_first_day_lab_0 AS
select 
patientunitstayid

-- 首次 
,(array_agg(albumin order by chartoffset ) FILTER (where albumin is not null))[1] as albumin_first
,(array_agg(bilirubin order by chartoffset ) FILTER (where bilirubin is not null))[1] as bilirubin_first
,(array_agg(bun order by chartoffset ) FILTER (where bun is not null))[1] as bun_first
,(array_agg(calcium order by chartoffset ) FILTER (where calcium is not null))[1] as calcium_first
,(array_agg(chloride order by chartoffset ) FILTER (where chloride is not null))[1] as chloride_first
,(array_agg(creatinine order by chartoffset ) FILTER (where creatinine is not null))[1] as creatinine_first
,(array_agg(glucose order by chartoffset ) FILTER (where glucose is not null))[1] as glucose_first
,(array_agg(bicarbonate order by chartoffset ) FILTER (where bicarbonate is not null))[1] as bicarbonate_first
,(array_agg(totalco2 order by chartoffset ) FILTER (where totalco2 is not null))[1] as totalco2_first
,(array_agg(hematocrit order by chartoffset ) FILTER (where hematocrit is not null))[1] as hematocrit_first
,(array_agg(hemoglobin order by chartoffset ) FILTER (where hemoglobin is not null))[1] as hemoglobin_first
,(array_agg(inr order by chartoffset ) FILTER (where inr is not null))[1] as inr_first
,(array_agg(lactate order by chartoffset ) FILTER (where lactate is not null))[1] as lactate_first
,(array_agg(platelets order by chartoffset ) FILTER (where platelets is not null))[1] as platelets_first
,(array_agg(potassium order by chartoffset ) FILTER (where potassium is not null))[1] as potassium_first
,(array_agg(ptt order by chartoffset ) FILTER (where ptt is not null))[1] as ptt_first
,(array_agg(sodium order by chartoffset ) FILTER (where sodium is not null))[1] as sodium_first
,(array_agg(wbc order by chartoffset ) FILTER (where wbc is not null))[1] as wbc_first
,(array_agg(bands order by chartoffset ) FILTER (where bands is not null))[1] as bands_first
,(array_agg(alt order by chartoffset ) FILTER (where alt is not null))[1] as alt_first
,(array_agg(ast order by chartoffset ) FILTER (where ast is not null))[1] as ast_first
,(array_agg(alp order by chartoffset ) FILTER (where alp is not null))[1] as alp_first
,(array_agg(aniongap order by chartoffset ) FILTER (where aniongap is not null))[1] as aniongap_first
,(array_agg(crp order by chartoffset ) FILTER (where crp is not null))[1] as crp_first
,(array_agg(ldh order by chartoffset ) FILTER (where ldh is not null))[1] as ldh_first
,(array_agg(mcv order by chartoffset ) FILTER (where mcv is not null))[1] as mcv_first
,(array_agg(pt order by chartoffset ) FILTER (where pt is not null))[1] as pt_first
,(array_agg(rdw order by chartoffset ) FILTER (where rdw is not null))[1] as rdw_first
,(array_agg(triglycerides order by chartoffset ) FILTER (where triglycerides is not null))[1] as triglycerides_first

-- 均值

,avg(albumin) as albumin_avg
,avg(bilirubin) as bilirubin_avg
,avg(bun) as bun_avg
,avg(calcium) as calcium_avg
,avg(chloride) as chloride_avg
,avg(creatinine) as creatinine_avg
,avg(glucose) as glucose_avg
,avg(bicarbonate) as bicarbonate_avg
,avg(totalco2) as totalco2_avg
,avg(hematocrit) as hematocrit_avg
,avg(hemoglobin) as hemoglobin_avg
,avg(inr) as inr_avg
,avg(lactate) as lactate_avg
,avg(platelets) as platelets_avg
,avg(potassium) as potassium_avg
,avg(ptt) as ptt_avg
,avg(sodium) as sodium_avg
,avg(wbc) as wbc_avg
,avg(bands) as bands_avg
,avg(alt) as alt_avg
,avg(ast) as ast_avg
,avg(alp) as alp_avg
,avg(aniongap) as aniongap_avg
,avg(crp) as crp_avg
,avg(ldh) as ldh_avg
,avg(mcv) as mcv_avg
,avg(pt) as pt_avg
,avg(rdw) as rdw_avg
,avg(triglycerides) as triglycerides_avg

-- 最大值
,max(albumin) as albumin_max
,max(bilirubin) as bilirubin_max
,max(bun) as bun_max
,max(calcium) as calcium_max
,max(chloride) as chloride_max
,max(creatinine) as creatinine_max
,max(glucose) as glucose_max
,max(bicarbonate) as bicarbonate_max
,max(totalco2) as totalco2_max
,max(hematocrit) as hematocrit_max
,max(hemoglobin) as hemoglobin_max
,max(inr) as inr_max
,max(lactate) as lactate_max
,max(platelets) as platelets_max
,max(potassium) as potassium_max
,max(ptt) as ptt_max
,max(sodium) as sodium_max
,max(wbc) as wbc_max
,max(bands) as bands_max
,max(alt) as alt_max
,max(ast) as ast_max
,max(alp) as alp_max
,max(aniongap) as aniongap_max
,max(crp) as crp_max
,max(ldh) as ldh_max
,max(mcv) as mcv_max
,max(pt) as pt_max
,max(rdw) as rdw_max
,max(triglycerides) as triglycerides_max

-- 最小值
,min(albumin) as albumin_min
,min(bilirubin) as bilirubin_min
,min(bun) as bun_min
,min(calcium) as calcium_min
,min(chloride) as chloride_min
,min(creatinine) as creatinine_min
,min(glucose) as glucose_min
,min(bicarbonate) as bicarbonate_min
,min(totalco2) as totalco2_min
,min(hematocrit) as hematocrit_min
,min(hemoglobin) as hemoglobin_min
,min(inr) as inr_min
,min(lactate) as lactate_min
,min(platelets) as platelets_min
,min(potassium) as potassium_min
,min(ptt) as ptt_min
,min(sodium) as sodium_min
,min(wbc) as wbc_min
,min(bands) as bands_min
,min(alt) as alt_min
,min(ast) as ast_min
,min(alp) as alp_min
,min(aniongap) as aniongap_min
,min(crp) as crp_min
,min(ldh) as ldh_min
,min(mcv) as mcv_min
,min(pt) as pt_min
,min(rdw) as rdw_min
,min(triglycerides) as triglycerides_min


from pivoted_lab
where pivoted_lab.chartoffset>=0 and pivoted_lab.chartoffset<=1440
group by patientunitstayid