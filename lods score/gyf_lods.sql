-- ================================================
-- 2025.11.01
-- by Evan Gao
-- LODS v0.1
-- 入ICU首次结果

-- Title: 器官功能障碍逻辑性评价系统 (LODS评分)
-- This query extracts the Oxford acute severity of illness score in the eICU database.
-- This score is a measure of severity of illness for patients in the ICU.
-- The score is calculated on the first day of each ICU patients' stay.
-- ================================================


DROP TABLE IF EXISTS gyf_lods;
CREATE TABLE gyf_lods AS
with cohort as
(
select pt.patientunitstayid
  -- hospital admit offset is negative, as it is time from hosp admit to ICU admit
--   , -pt.hospitaladmitoffset/60.0 as preiculos
 
  , CASE
      WHEN aav.verbal = -1 OR aav.motor = -1 OR aav.eyes = -1 THEN NULL
      ELSE aav.verbal + aav.motor + aav.eyes
    end as gcs
  -- vitals
  , CASE WHEN aav.intubated = 0 and aav.vent = 0 THEN 0 ELSE 1 END AS resprate_mv
	, CASE WHEN  aav.pao2= -1  and aav.fio2 = -1 THEN NULL ELSE (aav.pao2/aav.fio2::numeric) END AS pao2fio2_vent_min
  , lb.platelets_min AS platelet_min
	, lb.wbc_max AS wbc_max
	, lb.wbc_min AS wbc_min
	, lb.pt_max as pt_max 
	, lb.pt_min as pt_min
	, lb.bilirubin_max as bilirubin_max 
	, vt.systolic_max as sbp_max
	,  vt.systolic_min as sbp_min
	, vt.heartrate_max as heart_rate_max
	, vt.heartrate_min as heart_rate_min
	, lb.creatinine_max AS creatinine_max
	, lb.bun_max as bun_max
	, lb.bun_min as bun_min
	

  , CASE WHEN aav.urine = -1 THEN NULL ELSE aav.urine END AS urineoutput
  -- binary flags
--   , apv.oOBVentDay1 as mechvent
--   , apv.electivesurgery
from patient pt
LEFT JOIN apacheapsvar aav
  ON pt.patientunitstayid = aav.patientunitstayid
LEFT JOIN apachepredvar apv
  ON pt.patientunitstayid = apv.patientunitstayid
LEFT JOIN gyf_first_day_lab_0 lb 
  ON pt.patientunitstayid = lb.patientunitstayid
LEFT JOIN gyf_first_day_vital vt
  ON pt.patientunitstayid = vt.patientunitstayid
)

, scorecomp AS (
  SELECT
    cohort.*, /* Below code calculates the component scores needed for SAPS */ /* neurologic */
    CASE
      WHEN gcs IS NULL
      THEN NULL
      WHEN gcs < 3
      THEN NULL /* erroneous value/on trach */
      WHEN gcs <= 5
      THEN 5
      WHEN gcs <= 8
      THEN 3
      WHEN gcs <= 13
      THEN 1
      ELSE 0
    END AS neurologic, /* cardiovascular */
    CASE
      WHEN heart_rate_max IS NULL AND sbp_min IS NULL
      THEN NULL
      WHEN heart_rate_min < 30
      THEN 5
      WHEN sbp_min < 40
      THEN 5
      WHEN sbp_min < 70
      THEN 3
      WHEN sbp_max >= 270
      THEN 3
      WHEN heart_rate_max >= 140
      THEN 1
      WHEN sbp_max >= 240
      THEN 1
      WHEN sbp_min < 90
      THEN 1
      ELSE 0
    END AS cardiovascular, /* renal */
    CASE
      WHEN bun_max IS NULL OR urineoutput IS NULL OR creatinine_max IS NULL
      THEN NULL
      WHEN urineoutput < 500.0
      THEN 5
      WHEN bun_max >= 56.0
      THEN 5
      WHEN creatinine_max >= 1.60
      THEN 3
      WHEN urineoutput < 750.0
      THEN 3
      WHEN bun_max >= 28.0
      THEN 3
      WHEN urineoutput >= 10000.0
      THEN 3
      WHEN creatinine_max >= 1.20
      THEN 1
      WHEN bun_max >= 17.0
      THEN 1
      WHEN bun_max >= 7.50
      THEN 1
      ELSE 0
    END AS renal, /* pulmonary */
    CASE
      WHEN pao2fio2_vent_min IS NULL
      THEN 0
      WHEN pao2fio2_vent_min >= 150
      THEN 1
      WHEN pao2fio2_vent_min < 150
      THEN 3
      ELSE NULL
    END AS pulmonary, /* hematologic */
    CASE
      WHEN wbc_max IS NULL AND platelet_min IS NULL
      THEN NULL
      WHEN wbc_min < 1.0
      THEN 3
      WHEN wbc_min < 2.5
      THEN 1
      WHEN platelet_min < 50.0
      THEN 1
      WHEN wbc_max >= 50.0
      THEN 1
      ELSE 0
    END AS hematologic, /* hepatic */ /* We have defined the "standard" PT as 12 seconds. */ /* This is an assumption and subsequent analyses may be */ /* affected by this assumption. */
    CASE
      WHEN pt_max IS NULL AND bilirubin_max IS NULL
      THEN NULL
      WHEN bilirubin_max >= 2.0
      THEN 1
      WHEN pt_max > (
        12 + 3
      )
      THEN 1
      WHEN pt_min < (
        12 * 0.25
      )
      THEN 1
      ELSE 0
    END AS hepatic
  FROM cohort
)


SELECT
s.patientunitstayid,
  COALESCE(neurologic, 0) + COALESCE(cardiovascular, 0) + COALESCE(renal, 0) + COALESCE(pulmonary, 0) + COALESCE(hematologic, 0) + COALESCE(hepatic, 0) AS lods,
  neurologic,
  cardiovascular,
  renal,
  pulmonary,
  hematologic,
  hepatic
FROM scorecomp AS s
