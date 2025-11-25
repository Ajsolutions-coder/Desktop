unit UManProdutoTributos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, JvExStdCtrls, JvCombobox, JvDBCombobox,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls;

type
  TFrmManProdutoTributos = class(TFrmManPadrao)
    lbl11: TLabel;
    dbcbbPTUF_ICMS_CST: TJvDBComboBox;
    lbl1: TLabel;
    dbcbbPTUF_ESTADO: TcxDBLookupComboBox;
    lbl2: TLabel;
    pnl1: TPanel;
    grp1: TGroupBox;
    grpICMS: TGroupBox;
    lbl12: TLabel;
    lbl18: TLabel;
    dbedtPTUF_ICMS_ALIQ: TJvDBCalcEdit;
    dbedtPTUF_ICMS_RED_BC: TJvDBCalcEdit;
    lbl5: TLabel;
    dbcbbPTUF_ICMS_MOD_BC: TJvDBComboBox;
    lbl3: TLabel;
    lbl4: TLabel;
    dbedtPTUF_ICMS_ST_ALIQ: TJvDBCalcEdit;
    dbedtPTUF_ICMS_ST_RED_BC: TJvDBCalcEdit;
    lbl6: TLabel;
    dbcbbPTUF_ICMS_ST_MOD_BC: TJvDBComboBox;
    lbl7: TLabel;
    dbedtPTUF_ICMS_ST_MVA: TJvDBCalcEdit;
    edtUF: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  FrmManProdutoTributos: TFrmManProdutoTributos;

implementation

{$R *.dfm}

uses UDMProduto, UDMCidade, UClassProduto, UClassGlobal;

procedure TFrmManProdutoTributos.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Tributação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroTributoUF('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoTributos.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Grade do produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroTributoUF('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoTributos.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.IniciarCadastroTributoUF(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTO_GRADEPRDG_PRODUTO.AsInteger;
    //  AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdutoTributos.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ESTADO', DMProduto.fdqryTB_PRODUTO_TRIBUTO_UFPTUF_ESTADO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPTUF_ESTADO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := False;
end;

end.
