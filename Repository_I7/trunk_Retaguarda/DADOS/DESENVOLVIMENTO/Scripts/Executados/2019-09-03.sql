/******************************************************************************/
/****                           Altering tables                            ****/
/******************************************************************************/
ALTER TABLE TB_NCM_TRIBUTO
  ADD NCMT_COD_BENEF VARCHAR(10);

ALTER TABLE TB_NCM_TRIBUTO
  ADD NCMT_MOT_DESON INTEGER;

ALTER TABLE TB_NCM_TRIBUTO
  ADD NCMT_DIF_ALIQ NUMERIC(15,2);

ALTER TABLE TB_NOTA_FISCAL_ITEM
  ADD NFI_ICMS_DIF_ALIQ NUMERIC(15,2);

ALTER TABLE TB_NOTA_FISCAL_ITEM
  ADD NFI_ICMS_VALOR_OP NUMERIC(15,2);

ALTER TABLE TB_NOTA_FISCAL_ITEM
  ADD NFI_ICMS_DIF_VALOR NUMERIC(15,2);