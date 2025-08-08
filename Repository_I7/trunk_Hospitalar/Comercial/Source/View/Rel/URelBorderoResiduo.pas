unit URelBorderoResiduo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit, JvExStdCtrls,
  JvCombobox, cxTextEdit, Vcl.Mask, JvExMask, System.DateUtils;

type
  TfrmRelBorderoResiduo = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    pnl2: TPanel;
    grpDataEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelBorderoResiduo: TfrmRelBorderoResiduo;
  vStatus, vTipo, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UDMBorderoResiduo, UClassGlobal, UClassBorderoResiduo;

procedure TfrmRelBorderoResiduo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      UClassBorderoResiduo.AbrirQueryRelatorioBorderoResiduoRcbto(vStatus, vTipo, vDataInicial, vDataFinal);
      GerarRelatorio;
      //ImprimirRelatorio;
    finally
      UClassBorderoResiduo.FecharQueryRelatorioBorderoResiduoRcbto;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelBorderoResiduo.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  vStatus   := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;
  cbbStatus.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelBorderoResiduo.GerarRelatorio;
begin
  try
    DMBorderoResiduo.frxrprtREL_RESIDUO_RCBTO.variables['vTituloRelatorio'] := QuotedStr('Listagem de Resíduos RECEBIDOS');
    DMBorderoResiduo.frxrprtREL_RESIDUO_RCBTO.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMBorderoResiduo.frxrprtREL_RESIDUO_RCBTO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMBorderoResiduo.frxrprtREL_RESIDUO_RCBTO.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
    DMBorderoResiduo.frxrprtREL_RESIDUO_RCBTO.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                      '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                      '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
    DMBorderoResiduo.frxrprtREL_RESIDUO_RCBTO.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelBorderoResiduo.PreencherFiltros;
begin
  case cbbStatus.ItemIndex of
    0 : vStatus := 'A';
    1 : vStatus := 'C';
  end;

  case cbbTipo.ItemIndex of
    0 : vTipo := EmptyStr;
    1 : vTipo := 'DP';
    2 : vTipo := 'CR';
    3 : vTipo := 'JR';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbStatus.Text;

  if cbbTipo.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Tipo: TODOS'
  else
    vFiltro := vFiltro + ' \ Tipo: ' + cbbTipo.Text;
end;

end.
