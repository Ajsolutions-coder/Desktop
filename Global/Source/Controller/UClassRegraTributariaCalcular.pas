unit UClassRegraTributariaCalcular;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  Classes, Controls, Forms, UClassRegraTributaria;
Type
  TRegraTributariaCalcular = Class
  Protected
    // Parametros de entrada
    FREGRA_PRODUTO          : Integer;
    FNAT_OP                 : Integer;
    FREGRA_NAT_OP           : Integer;
    FCIDADE                 : Integer;
    FREGIME_DEST            : String;
    FQTDE_TRIB              : Double;
    FENTE_GOV              : String;
    FREDUTOR                : Currency;
    FVALOR_TOTAL            : Currency;
    FVALOR_IMPOSTOS         : Currency;

    // Campos de saída
    FREGRA_APLICADA         : Integer;
    FIS_CST                 : String;
    FIS_CLASS_TRIB          : String;
    FIS_BC                  : Currency;
    FIS_ALIQ                : Currency;
    FIS_ESP_ALIQ            : Currency;
    FIS_VALOR               : Currency;
    FIBS_CBS_CST            : String;
    FIBS_CBS_CLASS_TRIB     : String;
    FIBS_CBS_BC             : Currency;
    FIBS_UF_ALIQ            : Currency;
    FIBS_UF_VALOR           : Currency;
    FIBS_UF_DIF_ALIQ        : Currency;
    FIBS_UF_DIF_VALOR       : Currency;
    FIBS_UF_RED             : Currency;
    FIBS_UF_EFET_ALIQ       : Currency;
    FIBS_UF_VALOR_DEV       : Currency;
    FIBS_MUN_ALIQ           : Currency;
    FIBS_MUN_VALOR          : Currency;
    FIBS_MUN_DIF_ALIQ       : Currency;
    FIBS_MUN_DIF_VALOR      : Currency;
    FIBS_MUN_RED            : Currency;
    FIBS_MUN_EFET_ALIQ      : Currency;
    FIBS_MUN_VALOR_DEV      : Currency;
    FIBS_VALOR              : Currency;
    FCBS_ALIQ               : Currency;
    FCBS_VALOR              : Currency;
    FCBS_DIF_ALIQ           : Currency;
    FCBS_DIF_VALOR          : Currency;
    FCBS_RED                : Currency;
    FCBS_EFET_ALIQ          : Currency;
    FCBS_VALOR_DEV          : Currency;
    FREG_CST                : String;
    FREG_CLASS_TRIB         : String;
    FREG_IBS_UF_ALIQ        : Currency;
    FREG_IBS_UF_VALOR       : Currency;
    FREG_IBS_MUN_ALIQ       : Currency;
    FREG_IBS_MUN_VALOR      : Currency;
    FREG_CBS_ALIQ           : Currency;
    FREG_CBS_VALOR          : Currency;
    FIBS_CPRES_ALIQ         : Currency;
    FIBS_CPRES_VALOR        : Currency;
    FIBS_CPRES_VALOR_SUSP   : Currency;
    FCPRES_COD              : Integer;
    FCBS_CPRES_ALIQ         : Currency;
    FCBS_CPRES_VALOR        : Currency;
    FCBS_CPRES_VALOR_SUSP   : Currency;
    FGOV_IBS_UF_ALIQ        : Currency;
    FGOV_IBS_UF_VALOR       : Currency;
    FGOV_IBS_MUN_ALIQ       : Currency;
    FGOV_IBS_MUN_VALOR      : Currency;
    FGOV_CBS_ALIQ           : Currency;
    FGOV_CBS_VALOR          : Currency;
    FMONO_BC_QTDE           : Currency;
    FMONO_IBS_ALIQ          : Currency;
    FMONO_IBS_VALOR         : Currency;
    FMONO_CBS_ALIQ          : Currency;
    FMONO_CBS_VALOR         : Currency;
    FMONO_RETEN_BC_QTDE     : Currency;
    FMONO_CBS_RETEN_ALIQ    : Currency;
    FMONO_CBS_RETEN_VALOR   : Currency;
    FMONO_IBS_RETEN_ALIQ    : Currency;
    FMONO_IBS_RETEN_VALOR   : Currency;
    FMONO_RET_BC_QTDE       : Currency;
    FMONO_CBS_RET_ALIQ      : Currency;
    FMONO_CBS_RET_VALOR     : Currency;
    FMONO_IBS_RET_ALIQ      : Currency;
    FMONO_IBS_RET_VALOR     : Currency;
    FMONO_CBS_DIF           : Currency;
    FMONO_CBS_DIF_VALOR     : Currency;
    FMONO_IBS_DIF           : Currency;
    FMONO_IBS_DIF_VALOR     : Currency;
    FMONO_CBS_TOTAL         : Currency;
    FMONO_IBS_TOTAL         : Currency;
    FTRANSF_CRED_IBS_VALOR  : Currency;
    FTRANSF_CRED_CBS_VALOR  : Currency;
    FCPRES_ZFM_IBS_TIPO     : String;
    FCPRES_ZFM_IBS_VALOR    : Currency;
    FREGRA_TRIBUTARIA       : TRegraTributaria;
  Published
    property REGRA_PRODUTO          : Integer   read FREGRA_PRODUTO      write  FREGRA_PRODUTO            ;
    property NAT_OP                 : Integer   read FNAT_OP             write  FNAT_OP           ;
    property REGRA_NAT_OP           : Integer   read FREGRA_NAT_OP       write  FREGRA_NAT_OP           ;
    property CIDADE                 : Integer   read FCIDADE             write  FCIDADE           ;
    property REGIME_DEST            : String    read FREGIME_DEST        write  FREGIME_DEST      ;
    property QTDE_TRIB              : Double    read FQTDE_TRIB          write  FQTDE_TRIB      ;
    property REDUTOR                : Currency  read FREDUTOR            write  FREDUTOR      ;
    property VALOR_TOTAL            : Currency  read FVALOR_TOTAL        write  FVALOR_TOTAL      ;
    property VALOR_IMPOSTOS         : Currency  read FVALOR_IMPOSTOS     write  FVALOR_IMPOSTOS   ;

    property REGRA_APLICADA         : Integer        read FREGRA_APLICADA               write  FREGRA_APLICADA            ;
    property IS_CST                 : String         read  FIS_CST                      write  FIS_CST               ;
    property IS_CLASS_TRIB          : String         read  FIS_CLASS_TRIB               write  FIS_CLASS_TRIB        ;
    property IS_BC                  : Currency       read  FIS_BC                       write  FIS_BC              ;
    property IS_ALIQ                : Currency       read  FIS_ALIQ                     write  FIS_ALIQ              ;
    property IS_ESP_ALIQ            : Currency       read  FIS_ESP_ALIQ                 write  FIS_ESP_ALIQ          ;
    property IS_VALOR               : Currency       read  FIS_VALOR                    write  FIS_VALOR             ;
    property IBS_CBS_CST            : String         read  FIBS_CBS_CST                 write  FIBS_CBS_CST          ;
    property IBS_CBS_CLASS_TRIB     : String         read  FIBS_CBS_CLASS_TRIB          write  FIBS_CBS_CLASS_TRIB   ;
    property IBS_CBS_BC             : Currency       read  FIBS_CBS_BC                  write  FIBS_CBS_BC           ;
    property IBS_UF_ALIQ            : Currency       read  FIBS_UF_ALIQ                 write  FIBS_UF_ALIQ          ;
    property IBS_UF_VALOR           : Currency       read  FIBS_UF_VALOR                write  FIBS_UF_VALOR         ;
    property IBS_UF_DIF_ALIQ        : Currency       read  FIBS_UF_DIF_ALIQ             write  FIBS_UF_DIF_ALIQ      ;
    property IBS_UF_DIF_VALOR       : Currency       read  FIBS_UF_DIF_VALOR            write  FIBS_UF_DIF_VALOR     ;
    property IBS_UF_RED             : Currency       read  FIBS_UF_RED                  write  FIBS_UF_RED           ;
    property IBS_UF_EFET_ALIQ       : Currency       read  FIBS_UF_EFET_ALIQ            write  FIBS_UF_EFET_ALIQ     ;
    property IBS_UF_VALOR_DEV       : Currency       read  FIBS_UF_VALOR_DEV            write  FIBS_UF_VALOR_DEV     ;
    property IBS_MUN_ALIQ           : Currency       read  FIBS_MUN_ALIQ                write  FIBS_MUN_ALIQ         ;
    property IBS_MUN_VALOR          : Currency       read  FIBS_MUN_VALOR               write  FIBS_MUN_VALOR        ;
    property IBS_MUN_DIF_ALIQ       : Currency       read  FIBS_MUN_DIF_ALIQ            write  FIBS_MUN_DIF_ALIQ     ;
    property IBS_MUN_DIF_VALOR      : Currency       read  FIBS_MUN_DIF_VALOR           write  FIBS_MUN_DIF_VALOR    ;
    property IBS_MUN_RED            : Currency       read  FIBS_MUN_RED                 write  FIBS_MUN_RED          ;
    property IBS_MUN_EFET_ALIQ      : Currency       read  FIBS_MUN_EFET_ALIQ           write  FIBS_MUN_EFET_ALIQ    ;
    property IBS_MUN_VALOR_DEV      : Currency       read  FIBS_MUN_VALOR_DEV           write  FIBS_MUN_VALOR_DEV    ;
    property IBS_VALOR              : Currency       read  FIBS_VALOR                   write  FIBS_VALOR            ;
    property CBS_ALIQ               : Currency       read  FCBS_ALIQ                    write  FCBS_ALIQ             ;
    property CBS_VALOR              : Currency       read  FCBS_VALOR                   write  FCBS_VALOR            ;
    property CBS_DIF_ALIQ           : Currency       read  FCBS_DIF_ALIQ                write  FCBS_DIF_ALIQ         ;
    property CBS_DIF_VALOR          : Currency       read  FCBS_DIF_VALOR               write  FCBS_DIF_VALOR        ;
    property CBS_RED                : Currency       read  FCBS_RED                     write  FCBS_RED              ;
    property CBS_EFET_ALIQ          : Currency       read  FCBS_EFET_ALIQ               write  FCBS_EFET_ALIQ        ;
    property CBS_VALOR_DEV          : Currency       read  FCBS_VALOR_DEV               write  FCBS_VALOR_DEV        ;
    property REG_CST                : String         read  FREG_CST                     write  FREG_CST              ;
    property REG_CLASS_TRIB         : String         read  FREG_CLASS_TRIB              write  FREG_CLASS_TRIB       ;
    property REG_IBS_UF_ALIQ        : Currency       read  FREG_IBS_UF_ALIQ             write  FREG_IBS_UF_ALIQ      ;
    property REG_IBS_UF_VALOR       : Currency       read  FREG_IBS_UF_VALOR            write  FREG_IBS_UF_VALOR     ;
    property REG_IBS_MUN_ALIQ       : Currency       read  FREG_IBS_MUN_ALIQ            write  FREG_IBS_MUN_ALIQ     ;
    property REG_IBS_MUN_VALOR      : Currency       read  FREG_IBS_MUN_VALOR           write  FREG_IBS_MUN_VALOR    ;
    property REG_CBS_ALIQ           : Currency       read  FREG_CBS_ALIQ                write  FREG_CBS_ALIQ         ;
    property REG_CBS_VALOR          : Currency       read  FREG_CBS_VALOR               write  FREG_CBS_VALOR        ;
    property CPRES_COD              : Integer        read  FCPRES_COD                   write  FCPRES_COD        ;
    property IBS_CPRES_ALIQ         : Currency       read  FIBS_CPRES_ALIQ              write  FIBS_CPRES_ALIQ       ;
    property IBS_CPRES_VALOR        : Currency       read  FIBS_CPRES_VALOR             write  FIBS_CPRES_VALOR      ;
    property IBS_CPRES_VALOR_SUSP   : Currency       read  FIBS_CPRES_VALOR_SUSP        write  FIBS_CPRES_VALOR_SUSP ;
    property CBS_CPRES_ALIQ         : Currency       read  FCBS_CPRES_ALIQ              write  FCBS_CPRES_ALIQ       ;
    property CBS_CPRES_VALOR        : Currency       read  FCBS_CPRES_VALOR             write  FCBS_CPRES_VALOR      ;
    property CBS_CPRES_VALOR_SUSP   : Currency       read  FCBS_CPRES_VALOR_SUSP        write  FCBS_CPRES_VALOR_SUSP ;
    property GOV_IBS_UF_ALIQ        : Currency       read  FGOV_IBS_UF_ALIQ             write  FGOV_IBS_UF_ALIQ      ;
    property GOV_IBS_UF_VALOR       : Currency       read  FGOV_IBS_UF_VALOR            write  FGOV_IBS_UF_VALOR     ;
    property GOV_IBS_MUN_ALIQ       : Currency       read  FGOV_IBS_MUN_ALIQ            write  FGOV_IBS_MUN_ALIQ     ;
    property GOV_IBS_MUN_VALOR      : Currency       read  FGOV_IBS_MUN_VALOR           write  FGOV_IBS_MUN_VALOR    ;
    property GOV_CBS_ALIQ           : Currency       read  FGOV_CBS_ALIQ                write  FGOV_CBS_ALIQ         ;
    property GOV_CBS_VALOR          : Currency       read  FGOV_CBS_VALOR               write  FGOV_CBS_VALOR        ;
    property MONO_BC_QTDE           : Currency       read  FMONO_BC_QTDE                write  FMONO_BC_QTDE         ;
    property MONO_IBS_ALIQ          : Currency       read  FMONO_IBS_ALIQ               write  FMONO_IBS_ALIQ        ;
    property MONO_IBS_VALOR         : Currency       read  FMONO_IBS_VALOR              write  FMONO_IBS_VALOR       ;
    property MONO_CBS_ALIQ          : Currency       read  FMONO_CBS_ALIQ               write  FMONO_CBS_ALIQ        ;
    property MONO_CBS_VALOR         : Currency       read  FMONO_CBS_VALOR              write  FMONO_CBS_VALOR       ;
    property MONO_RETEN_BC_QTDE     : Currency       read  FMONO_RETEN_BC_QTDE          write  FMONO_RETEN_BC_QTDE   ;
    property MONO_CBS_RETEN_ALIQ    : Currency       read  FMONO_CBS_RETEN_ALIQ         write  FMONO_CBS_RETEN_ALIQ  ;
    property MONO_CBS_RETEN_VALOR   : Currency       read  FMONO_CBS_RETEN_VALOR        write  FMONO_CBS_RETEN_VALOR ;
    property MONO_IBS_RETEN_ALIQ    : Currency       read  FMONO_IBS_RETEN_ALIQ         write  FMONO_IBS_RETEN_ALIQ  ;
    property MONO_IBS_RETEN_VALOR   : Currency       read  FMONO_IBS_RETEN_VALOR        write  FMONO_IBS_RETEN_VALOR ;
    property MONO_RET_BC_QTDE       : Currency       read  FMONO_RET_BC_QTDE            write  FMONO_RET_BC_QTDE     ;
    property MONO_CBS_RET_ALIQ      : Currency       read  FMONO_CBS_RET_ALIQ           write  FMONO_CBS_RET_ALIQ    ;
    property MONO_CBS_RET_VALOR     : Currency       read  FMONO_CBS_RET_VALOR          write  FMONO_CBS_RET_VALOR   ;
    property MONO_IBS_RET_ALIQ      : Currency       read  FMONO_IBS_RET_ALIQ           write  FMONO_IBS_RET_ALIQ    ;
    property MONO_IBS_RET_VALOR     : Currency       read  FMONO_IBS_RET_VALOR          write  FMONO_IBS_RET_VALOR   ;
    property MONO_CBS_DIF           : Currency       read  FMONO_CBS_DIF                write  FMONO_CBS_DIF         ;
    property MONO_CBS_DIF_VALOR     : Currency       read  FMONO_CBS_DIF_VALOR          write  FMONO_CBS_DIF_VALOR   ;
    property MONO_IBS_DIF           : Currency       read  FMONO_IBS_DIF                write  FMONO_IBS_DIF         ;
    property MONO_IBS_DIF_VALOR     : Currency       read  FMONO_IBS_DIF_VALOR          write  FMONO_IBS_DIF_VALOR   ;
    property MONO_CBS_TOTAL         : Currency       read  FMONO_CBS_TOTAL              write  FMONO_CBS_TOTAL       ;
    property MONO_IBS_TOTAL         : Currency       read  FMONO_IBS_TOTAL              write  FMONO_IBS_TOTAL       ;
    property TRANSF_CRED_IBS_VALOR  : Currency       read  FTRANSF_CRED_IBS_VALOR       write  FTRANSF_CRED_IBS_VALOR;
    property TRANSF_CRED_CBS_VALOR  : Currency       read  FTRANSF_CRED_CBS_VALOR       write  FTRANSF_CRED_CBS_VALOR;
    property CPRES_ZFM_IBS_TIPO     : String         read  FCPRES_ZFM_IBS_TIPO          write  FCPRES_ZFM_IBS_TIPO   ;
    property CPRES_ZFM_IBS_VALOR    : Currency       read  FCPRES_ZFM_IBS_VALOR         write  FCPRES_ZFM_IBS_VALOR  ;
    property RegraTributaria       : TRegraTributaria       read  FREGRA_TRIBUTARIA            write  FREGRA_TRIBUTARIA ;

    procedure BuscarRegra();
    procedure CalcularValores();

  private
    procedure ZerarValores();
    procedure CalcularIS();
    procedure CalcularIBSUF();
    procedure CalcularIBSMun();
    procedure CalcularCBS();
    procedure CalcularTribRegular();
    procedure CalcularCredPresumido();
    procedure CalcularCompraGov();
    procedure CalcularTribMonofasica();

    procedure CarregarIS();
    procedure CarregarIBSUF();
    procedure CarregarIBSMun();
    procedure CarregarCBS();
    procedure CarregarTribRegular();
    procedure CarregarCredPresumido();
    procedure CarregarCompraGov();
    procedure CarregarTribMonofasica();


  End;

implementation

{ TNotaFiscalRegraTributaria }

procedure TRegraTributariaCalcular.BuscarRegra;
begin
  ZerarValores;

  if not(REGRA_PRODUTO > 0) then
  begin
    raise Exception.Create('Nenhuma Regra Tributária informada');
  end;

  RegraTributaria := TRegraTRibutariaController.BuscarRegraTributaria(REGRA_PRODUTO, NAT_OP, CIDADE, REGIME_DEST);

  if (REGRA_NAT_OP > 0) then
  begin
    if (RegraTributaria.RtbNaturezaOperacao <> NAT_OP) then
    begin
      RegraTributaria := TRegraTRibutariaController.RetornarDadosRegraTributaria(REGRA_NAT_OP);
    end;
  end;

  if not(RegraTributaria.RtbId > 0) then
  begin
    raise Exception.Create('Nenhuma Regra Tributária encontrada');
  end;

  REGRA_APLICADA := RegraTributaria.RtbId;
    // CBS IBS
  IBS_CBS_CST        := RegraTributaria.RtbCSTCBSIBS;
  IBS_CBS_CLASS_TRIB := RegraTributaria.RtbClassTrib;

  if ((REGIME_DEST = 'OM') or (REGIME_DEST = 'OE') or (REGIME_DEST = 'ON')) then
  begin
    FENTE_GOV := 'S';
    CarregarCompraGov();
  end;

  if (RegraTributaria.ClassTrib.CtrbCreditoPresumido = 'S') then
    CarregarCredPresumido();

  if (RegraTributaria.CST.CstExigeTributacao = 'S') then
  begin
    CarregarIBSUF();
    CarregarIBSMun();
    CarregarCBS();
  end;

  if (RegraTributaria.ClassTrib.CtrbTributacaoRegular = 'S') then
    CarregarTribRegular();


  if (RegraTributaria.CST.CstMonofasica = 'S') then
    CarregarTribMonofasica();


  if (RegraTributaria.CST.CstTransferenciaCredito = 'S') then
  begin
    TRANSF_CRED_IBS_VALOR := 0;
    TRANSF_CRED_CBS_VALOR := 0;
  end;

  // Se for nota de crédito pNFCredito = 02
  CPRES_ZFM_IBS_TIPO    := '';
  CPRES_ZFM_IBS_VALOR   := 0;

  CarregarIS();
end;

procedure TRegraTributariaCalcular.CalcularCBS;
var
  vAliq: Currency;
begin
  vAliq := CBS_ALIQ;
  // DIF
  if (CBS_DIF_ALIQ > 0) then
  begin
    CBS_DIF_VALOR      := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (CBS_ALIQ / 100) * (CBS_DIF_ALIQ / 100), 2);
  end;

  // Redução
  if (CBS_RED > 0) or (REDUTOR > 0) or (FENTE_GOV = 'S') then
  begin
    CBS_EFET_ALIQ      := CBS_ALIQ * (1 - (CBS_RED / 100))  *  (1 - (REDUTOR / 100));
    vAliq := CBS_EFET_ALIQ;
  end;

  // CBS Devolução Cashback
  CBS_VALOR_DEV      := 0;

  CBS_VALOR          := TGlobal.getinstance.Arredondar(((IBS_CBS_BC * (vAliq / 100))
                                                          - CBS_VALOR_DEV
                                                          - CBS_DIF_VALOR
                                                          - CBS_CPRES_VALOR), 2);
end;

procedure TRegraTributariaCalcular.CalcularCompraGov;
begin
  if (GOV_IBS_UF_ALIQ > 0) then
  begin
    GOV_IBS_UF_VALOR      := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (GOV_IBS_UF_ALIQ / 100), 2);
  end;
  if (GOV_IBS_MUN_ALIQ > 0) then
  begin
    GOV_IBS_MUN_VALOR     := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (GOV_IBS_MUN_ALIQ / 100), 2);
  end;
  if (GOV_CBS_ALIQ > 0) then
  begin
    GOV_CBS_VALOR         := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (GOV_CBS_ALIQ / 100), 2);
  end;
end;

procedure TRegraTributariaCalcular.CalcularCredPresumido;
begin
  if (IBS_CPRES_ALIQ > 0) then
  begin
    IBS_CPRES_VALOR       := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (IBS_CPRES_ALIQ / 100), 2);
  end;
  IBS_CPRES_VALOR_SUSP  := 0;

  if (CBS_CPRES_ALIQ > 0) then
  begin
    CBS_CPRES_VALOR       := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (CBS_CPRES_ALIQ / 100), 2);
  end;
  CBS_CPRES_VALOR_SUSP  := 0;
end;

procedure TRegraTributariaCalcular.CalcularIBSMun;
var
  vAliq: Currency;
begin
  vAliq := IBS_MUN_ALIQ;
  // IBS UF DIF
  if (IBS_MUN_DIF_ALIQ > 0) then
  begin
    IBS_MUN_DIF_VALOR      := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (IBS_MUN_ALIQ / 100) * (IBS_MUN_DIF_ALIQ / 100), 2);
  end;

  // IBS UF Redução
  if (IBS_MUN_RED > 0) or (REDUTOR > 0) or (FENTE_GOV = 'S') then
  begin
    IBS_MUN_EFET_ALIQ      := IBS_MUN_ALIQ * (1 - (IBS_MUN_RED / 100)) *  (1 - (REDUTOR / 100));
    vAliq := IBS_MUN_EFET_ALIQ;
  end;

  // IBS UF Devolução Cashback
  IBS_MUN_VALOR_DEV      := 0;

  IBS_MUN_VALOR          := TGlobal.getinstance.Arredondar(((IBS_CBS_BC * (vAliq / 100))
                                                          - IBS_MUN_VALOR_DEV
                                                          - IBS_MUN_DIF_VALOR
                                                          - IBS_CPRES_VALOR), 2);
end;

procedure TRegraTributariaCalcular.CalcularIBSUF;
var
  vAliq: Currency;
begin
  vAliq := IBS_UF_ALIQ;
  // IBS UF DIF
  if (IBS_UF_DIF_ALIQ > 0) then
  begin
    IBS_UF_DIF_VALOR      := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (IBS_UF_ALIQ / 100) * (IBS_UF_DIF_ALIQ / 100), 2);
  end;

  // IBS UF Redução
  if (IBS_UF_RED > 0) or (REDUTOR > 0) or (FENTE_GOV = 'S') then
  begin
    IBS_UF_EFET_ALIQ      := IBS_UF_ALIQ * (1 - (IBS_UF_RED / 100)) *  (1 - (REDUTOR / 100));
    vAliq := IBS_UF_EFET_ALIQ;
  end;

  // IBS UF Devolução Cashback
  IBS_UF_VALOR_DEV      := 0;

  IBS_UF_VALOR          := TGlobal.getinstance.Arredondar(((IBS_CBS_BC * (vAliq / 100))
                                                          - IBS_UF_VALOR_DEV
                                                          - IBS_UF_DIF_VALOR
                                                          - IBS_CPRES_VALOR), 2);
end;

procedure TRegraTributariaCalcular.CalcularIS;
begin
  if (IS_ALIQ > 0) then
  begin
    IS_VALOR               := TGlobal.getinstance.Arredondar(IS_BC * (IS_ALIQ / 100), 2);
  end;

  if (IS_ESP_ALIQ > 0) then
  begin
    IS_VALOR               := TGlobal.getinstance.Arredondar(IS_BC * (IS_ESP_ALIQ / 100), 2);
  end;
end;

procedure TRegraTributariaCalcular.CalcularTribMonofasica;
begin
  if (RegraTributaria.CST.CstMonofasica = 'S') then
  begin
    MONO_BC_QTDE := QTDE_TRIB;
  end
  else
    MONO_BC_QTDE := 0;

  // Normal
  if (MONO_IBS_ALIQ > 0) then
  begin
    MONO_IBS_VALOR := TGlobal.GetInstance.Arredondar(MONO_BC_QTDE * MONO_IBS_ALIQ, 2);
  end;
  if (MONO_CBS_ALIQ > 0) then
  begin

    MONO_CBS_VALOR := TGlobal.GetInstance.Arredondar(MONO_BC_QTDE * MONO_CBS_ALIQ, 2);
  end;

  // Retenção
  if (MONO_IBS_RETEN_ALIQ > 0) then
  begin
    MONO_RETEN_BC_QTDE          := QTDE_TRIB;
    MONO_IBS_RETEN_VALOR := TGlobal.GetInstance.Arredondar(MONO_RETEN_BC_QTDE * MONO_IBS_RETEN_ALIQ, 2);
  end;

  if (MONO_CBS_RETEN_ALIQ > 0) then
  begin
    MONO_RETEN_BC_QTDE          := QTDE_TRIB;
    MONO_CBS_RETEN_VALOR := TGlobal.GetInstance.Arredondar(MONO_RETEN_BC_QTDE * MONO_CBS_RETEN_ALIQ, 2);
  end;

  // Retido
  if (MONO_IBS_RET_ALIQ > 0) then
  begin
    MONO_RET_BC_QTDE          := QTDE_TRIB;
    MONO_IBS_RET_VALOR := TGlobal.GetInstance.Arredondar(MONO_RET_BC_QTDE * MONO_IBS_RET_ALIQ, 2);
  end;

  if (MONO_CBS_RET_ALIQ > 0) then
  begin
    MONO_RET_BC_QTDE          := QTDE_TRIB;
    MONO_CBS_RET_VALOR := TGlobal.GetInstance.Arredondar(MONO_RET_BC_QTDE * MONO_CBS_RET_ALIQ, 2);
  end;

  // Diferido
  if (MONO_IBS_DIF > 0) then
  begin
    MONO_IBS_DIF_VALOR := TGlobal.GetInstance.Arredondar(MONO_IBS_VALOR * MONO_IBS_DIF / 100, 2);
  end;
  if (MONO_CBS_DIF > 0) then
  begin
    MONO_CBS_DIF_VALOR := TGlobal.GetInstance.Arredondar(MONO_CBS_VALOR * MONO_CBS_DIF / 100, 2);
  end;

  if (MONO_CBS_RET_ALIQ > 0) then
  begin
    MONO_RET_BC_QTDE          := QTDE_TRIB;
    MONO_CBS_RET_VALOR := TGlobal.GetInstance.Arredondar(MONO_RET_BC_QTDE * MONO_CBS_RET_ALIQ, 2);
  end;


  MONO_CBS_TOTAL        := MONO_CBS_VALOR + MONO_CBS_RETEN_VALOR - MONO_CBS_DIF_VALOR ;
  MONO_IBS_TOTAL        := MONO_IBS_VALOR + MONO_IBS_RETEN_VALOR - MONO_IBS_DIF_VALOR ;
end;

procedure TRegraTributariaCalcular.CalcularTribRegular;
begin
  if (REG_IBS_UF_ALIQ > 0) then
  begin
    REG_IBS_UF_VALOR      := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (REG_IBS_UF_ALIQ / 100), 2);
  end;
  if (REG_IBS_MUN_ALIQ > 0) then
  begin
    REG_IBS_MUN_VALOR     := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (REG_IBS_MUN_ALIQ / 100), 2);
  end;
  if (REG_CBS_ALIQ > 0) then
  begin
    REG_CBS_VALOR         := TGlobal.getinstance.Arredondar(IBS_CBS_BC * (REG_CBS_ALIQ / 100), 2);
  end;
end;

procedure TRegraTributariaCalcular.CalcularValores;
begin
  RegraTributaria := TRegraTRibutariaController.RetornarDadosRegraTributaria(REGRA_APLICADA);

  if ((REGIME_DEST = 'OM') or (REGIME_DEST = 'OE') or (REGIME_DEST = 'ON')) then
  begin
    FENTE_GOV := 'S';
  end;
    // IS
  CalcularIS();
  // CBS IBS
  if (RegraTributaria.CST.CstExigeTributacao = 'S') then
  begin
    IBS_CBS_BC         := VALOR_TOTAL - VALOR_IMPOSTOS + IS_VALOR;
    CalcularCredPresumido();
    CalcularIBSUF();
    CalcularIBSMun();
    IBS_VALOR := IBS_UF_VALOR + IBS_MUN_VALOR;
    CalcularCBS();
  end
  else
  begin
    IBS_CBS_BC :=  0;
  end;

  CalcularTribRegular();
  CalcularCompraGov();
  CalcularTribMonofasica();
  TRANSF_CRED_IBS_VALOR := 0;
  TRANSF_CRED_CBS_VALOR := 0;

  // Se for nota de crédito pNFCredito = 02
  CPRES_ZFM_IBS_TIPO    := '';
  CPRES_ZFM_IBS_VALOR   := 0;
end;

procedure TRegraTributariaCalcular.CarregarCBS;
begin
  CBS_ALIQ          := RegraTributaria.RtbCBSAliq;
  // DIF
  if (RegraTributaria.CST.CstDiferimento = 'S') then
  begin
    CBS_DIF_ALIQ       := RegraTributaria.RtbCBSDif;
  end;

  // Redução
  if (RegraTributaria.CST.CstReducaoAliquota = 'S') then
  begin
    CBS_RED            := RegraTributaria.RtbCBSRed;
  end;
end;

procedure TRegraTributariaCalcular.CarregarCompraGov;
begin
  GOV_IBS_UF_ALIQ       := RegraTributaria.RtbIBSUFAliq;
  GOV_IBS_MUN_ALIQ      := RegraTributaria.RtbIBSMunAliq;
  GOV_CBS_ALIQ          := RegraTributaria.RtbCBSAliq;
end;

procedure TRegraTributariaCalcular.CarregarCredPresumido;
begin
  CPRES_COD         := RegraTributaria.RtbCpresCod;
  IBS_CPRES_ALIQ        := RegraTributaria.RtbIBSCpresAliq;
  CBS_CPRES_ALIQ        := RegraTributaria.RtbCBSCpresAliq;
end;

procedure TRegraTributariaCalcular.CarregarIBSMun;
begin
  // IBS Mun
  IBS_MUN_ALIQ          := RegraTributaria.RtbIBSMunAliq;
  // IBS UF DIF
  if (RegraTributaria.CST.CstDiferimento = 'S') then
  begin
    IBS_MUN_DIF_ALIQ       := RegraTributaria.RtbIBSMunDif;
  end;

  // IBS UF Redução
  if (RegraTributaria.CST.CstReducaoAliquota = 'S') then
  begin
    IBS_MUN_RED            := RegraTributaria.RtbIBSMunRed;
  end;
end;

procedure TRegraTributariaCalcular.CarregarIBSUF;
begin
  // IBS UF
  IBS_UF_ALIQ           := RegraTributaria.RtbIBSUFAliq;
  // IBS UF DIF
  if (RegraTributaria.CST.CstDiferimento = 'S') then
  begin
    IBS_UF_DIF_ALIQ       := RegraTributaria.RtbIBSUFDif;
  end;

  // IBS UF Redução
  if (RegraTributaria.CST.CstReducaoAliquota = 'S') then
  begin
    IBS_UF_RED            := RegraTributaria.RtbIBSUFRed;
  end;
end;

procedure TRegraTributariaCalcular.CarregarIS;
begin
  IS_CST                 := RegraTributaria.RtbISCST;
  IS_CLASS_TRIB          := RegraTributaria.RtbISClassTrib;
  IS_ALIQ                := RegraTributaria.RtbISAliq;
  IS_ESP_ALIQ            := RegraTributaria.RtbISEspAliq;
end;

procedure TRegraTributariaCalcular.CarregarTribMonofasica;
begin
  MONO_IBS_ALIQ         := RegraTributaria.RtbMonoIBSAliq;
  MONO_CBS_ALIQ         := RegraTributaria.RtbMonoCBSAliq;
  MONO_CBS_RETEN_ALIQ   := RegraTributaria.RtbMonoCBSReten;
  MONO_IBS_RETEN_ALIQ   := RegraTributaria.RtbMonoIBSReten;
  MONO_CBS_RET_ALIQ     := RegraTributaria.RtbMonoCBSRet;
  MONO_IBS_RET_ALIQ     := RegraTributaria.RtbMonoIBSRet;
  MONO_CBS_DIF          := RegraTributaria.RtbMonoCBSDif;
  MONO_IBS_DIF          := RegraTributaria.RtbMonoIBSDif;
end;


procedure TRegraTributariaCalcular.CarregarTribRegular;
begin
  REG_CST               := RegraTributaria.RtbRegCST;
  REG_CLASS_TRIB        := RegraTributaria.RtbRegClassTrib;
  REG_IBS_UF_ALIQ       := RegraTributaria.RtbRegIBSUFAliq;
  REG_IBS_MUN_ALIQ      := RegraTributaria.RtbRegIBSMunAliq;
  REG_CBS_ALIQ          := RegraTributaria.RtbRegCBSAliq;
end;


procedure TRegraTributariaCalcular.ZerarValores;
begin
  IS_ALIQ                     := 0;
  IS_ESP_ALIQ                 := 0;
  IS_VALOR                    := 0;
//  IBS_CBS_CST                 := 0;
//  IBS_CBS_CLASS_TRIB          := 0;
  IBS_CBS_BC                  := 0;
  IBS_UF_ALIQ                 := 0;
  IBS_UF_VALOR                := 0;
  IBS_UF_DIF_ALIQ             := 0;
  IBS_UF_DIF_VALOR            := 0;
  IBS_UF_RED                  := 0;
  IBS_UF_EFET_ALIQ            := 0;
  IBS_UF_VALOR_DEV            := 0;
  IBS_MUN_ALIQ                := 0;
  IBS_MUN_VALOR               := 0;
  IBS_MUN_DIF_ALIQ            := 0;
  IBS_MUN_DIF_VALOR           := 0;
  IBS_MUN_RED                 := 0;
  IBS_MUN_EFET_ALIQ           := 0;
  IBS_MUN_VALOR_DEV           := 0;
  IBS_VALOR                   := 0;
  CBS_ALIQ                    := 0;
  CBS_VALOR                   := 0;
  CBS_DIF_ALIQ                := 0;
  CBS_DIF_VALOR               := 0;
  CBS_RED                     := 0;
  CBS_EFET_ALIQ               := 0;
  CBS_VALOR_DEV               := 0;
//  REG_CST                     := 0;
//  REG_CLASS_TRIB              := 0;
  REG_IBS_UF_ALIQ             := 0;
  REG_IBS_UF_VALOR            := 0;
  REG_IBS_MUN_ALIQ            := 0;
  REG_IBS_MUN_VALOR           := 0;
  REG_CBS_ALIQ                := 0;
  REG_CBS_VALOR               := 0;
//  IBS_CPRES_COD               := 0;
  IBS_CPRES_ALIQ              := 0;
  IBS_CPRES_VALOR             := 0;
  IBS_CPRES_VALOR_SUSP        := 0;
//  CBS_CPRES_COD               := 0;
  CBS_CPRES_ALIQ              := 0;
  CBS_CPRES_VALOR             := 0;
  CBS_CPRES_VALOR_SUSP        := 0;
  GOV_IBS_UF_ALIQ             := 0;
  GOV_IBS_UF_VALOR            := 0;
  GOV_IBS_MUN_ALIQ            := 0;
  GOV_IBS_MUN_VALOR           := 0;
  GOV_CBS_ALIQ                := 0;
  GOV_CBS_VALOR               := 0;
  MONO_BC_QTDE                := 0;
  MONO_IBS_ALIQ               := 0;
  MONO_IBS_VALOR              := 0;
  MONO_CBS_ALIQ               := 0;
  MONO_CBS_VALOR              := 0;
  MONO_RETEN_BC_QTDE          := 0;
  MONO_CBS_RETEN_ALIQ         := 0;
  MONO_CBS_RETEN_VALOR        := 0;
  MONO_IBS_RETEN_ALIQ         := 0;
  MONO_IBS_RETEN_VALOR        := 0;
  MONO_RET_BC_QTDE            := 0;
  MONO_CBS_RET_ALIQ           := 0;
  MONO_CBS_RET_VALOR          := 0;
  MONO_IBS_RET_ALIQ           := 0;
  MONO_IBS_RET_VALOR          := 0;
  MONO_CBS_DIF                := 0;
  MONO_CBS_DIF_VALOR          := 0;
  MONO_IBS_DIF                := 0;
  MONO_IBS_DIF_VALOR          := 0;
  MONO_CBS_TOTAL              := 0;
  MONO_IBS_TOTAL              := 0;
  TRANSF_CRED_IBS_VALOR       := 0;
  TRANSF_CRED_CBS_VALOR       := 0;
//  CPRES_ZFM_IBS_TIPO          := 0;
  CPRES_ZFM_IBS_VALOR         := 0;
end;

end.

