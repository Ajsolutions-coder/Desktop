unit UManCargaImprimir;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxGroupBox,
  cxRadioGroup, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxCheckBox, System.StrUtils;

type
  TFrmManCargaImprimir = class(TFrmManPadrao)
    grp2: TGroupBox;
    rdgrpOpcoes: TcxRadioGroup;
    chkValorTotal: TcxCheckBox;
    chkItens: TcxCheckBox;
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
begin
  inherited;
  try
    try
      //Abrir configuração
      UClassCarga.AbrirQueryConf;
      UClassPedidoVenda.AbrirQueryConf;
      //Verifica as opções
      if (rdgrpOpcoes.ItemIndex = 0) then
      begin
        ParametroAbertura.pInteger01 := DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger;
        ParametroAbertura.pString01 := ifthen(chkValorTotal.Checked, 'S', 'N');
        ParametroAbertura.pString02 := ifthen(chkItens.Checked, 'S', 'N');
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
        UClassCarga.ImprimirCarregamentoCarga(ParametroAbertura);
      end
      else
      if (rdgrpOpcoes.ItemIndex = 2) then
      begin
        //Verifico o tipo de impressão
        if (DMCarga.fdqryCARGA_CONFIGCARGC_TIPO_IMPRESSAO.AsString = 'R')then
          UClassPedidoVenda.ImprimirPedido(DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger, 0, 0)
        else
          UClassPedidoVenda.ImprimePedidoFast(0, 0, DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger);
      end;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
      end;
    end;
  finally
    UClassCarga.FecharQueryConf;
    UClassPedidoVenda.FecharQueryConf;
  end;
end;

procedure TFrmManCargaImprimir.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  rdgrpOpcoes.SetFocus;
end;

end.
