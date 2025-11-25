unit UManCargaImprimir;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxGroupBox,
  cxRadioGroup, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxCheckBox, System.StrUtils,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmManCargaImprimir = class(TFrmManPadrao)
    grp2: TGroupBox;
    rdgrpOpcoes: TcxRadioGroup;
    chkValorTotal: TcxCheckBox;
    chkItens: TcxCheckBox;
    edtAjuste: TJvCalcEdit;
    chkAjuste: TcxCheckBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManCargaImprimir: TFrmManCargaImprimir;

implementation

{$R *.dfm}

uses UDMCarga, UClassCarga, UClassGlobal, UClassPedidoVenda;

procedure TFrmManCargaImprimir.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManCargaImprimir.btnConfirmarClick(Sender: TObject);
var
  vAjuste: currency;
begin
  inherited;
  try
//    try
      //Abrir configuração
      UClassCarga.AbrirQueryConf;
      UClassPedidoVenda.AbrirQueryConf;
      //Verifica as opções
      if (rdgrpOpcoes.ItemIndex = 0) then
      begin
        ParametroAbertura.pInteger01 := DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger;
        ParametroAbertura.pString01 := ifthen(chkValorTotal.Checked, 'S', 'N');
        ParametroAbertura.pString02 := ifthen(chkItens.Checked, 'S', 'N');
        ParametroAbertura.pString03 := DMCarga.fdqryCARGA_CONFIGCARGC_ORDEM_ROMANEIO.AsString;
        //Verifico o tipo de impressão
        if (DMCarga.fdqryCARGA_CONFIGCARGC_TIPO_IMPRESSAO.AsString = 'R')then
          UClassCarga.imprimirCarga(ParametroAbertura)
        else
          UClassCarga.ImprimirCargaFast(ParametroAbertura);
      end
      else
      if (rdgrpOpcoes.ItemIndex = 1) then
      begin
        ParametroAbertura.pInteger01 := DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger;
        ParametroAbertura.pString01 := 'S';
        UClassCarga.ImprimirCarregamentoCarga(ParametroAbertura);
      end
      else
      if (rdgrpOpcoes.ItemIndex = 2) then
      begin
        vAjuste := -1;
        if (chkAjuste.Checked) then
          vAjuste := edtAjuste.Value;

        //Verifico o tipo de impressão
        if (DMCarga.fdqryCARGA_CONFIGCARGC_TIPO_IMPRESSAO.AsString = 'R')then
          UClassPedidoVenda.ImprimirPedido(DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger, 0, 0, vAjuste)
        else
          UClassPedidoVenda.ImprimePedidoFast(0, 0, DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger, vAjuste);
      end;
      if (rdgrpOpcoes.ItemIndex = 3) then
      begin
        try
          //Acerto de carga
          ParametroAbertura.pInteger01 := DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger;
          UClassCarga.AbrirQueryImpressaoRomaneio(ParametroAbertura);
          UClassCarga.AbrirQueryMovCaixa(DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger);
          UClassCarga.AbrirQueryPagamentos(DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger);
          DMCarga.frxREL_ACERTO_CARGA.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                                                   TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero + sLineBreak +
                                                                   TGlobal.GetInstance.EmpBairro + ' - ' + TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla + ' -' +  TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                   TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
          DMCarga.frxREL_ACERTO_CARGA.PrepareReport();
          DMCarga.frxREL_ACERTO_CARGA.ShowReport();
        finally
          FecharQueryMovCaixa;
          FecharQueryPagamentos;
          FecharQueryImpressao;
        end;
      end;
//    except
//      on E : Exception do
//      begin
//        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
//      end;
//    end;
  finally
    UClassCarga.FecharQueryConf;
    UClassPedidoVenda.FecharQueryConf;
  end;
end;

procedure TFrmManCargaImprimir.FormShow(Sender: TObject);
begin
  inherited;
  UClassCarga.AbrirQueryConf;

  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  rdgrpOpcoes.SetFocus;

  chkItens.Visible := True;

  if (DMCarga.fdqryCARGA_CONFIGCARGC_TIPO_IMPRESSAO.AsString = 'R') then
    chkValorTotal.Visible := (DMCarga.fdqryCARGA_CONFIGCARGC_TIPO_IMPRESSAO.AsString = 'R')
  else
    chkValorTotal.Visible := False;
end;

end.
