unit UManExcluindoDadosOrcamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, db, FireDAC.Comp.Client, UClassGlobal, UDMBase,
  Vcl.Samples.Gauges;

type
  TfrmManExcluirDadosOrcamento = class(TFrmManPadrao)
    lblStatus: TLabel;
    gStatus: TGauge;
    btn180: TBitBtn;
    btn365: TBitBtn;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btn180Click(Sender: TObject);
    procedure btn365Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManExcluirDadosOrcamento: TfrmManExcluirDadosOrcamento;

implementation

uses
  UDMOrcamento;

{$R *.dfm}

procedure TfrmManExcluirDadosOrcamento.btn180Click(Sender: TObject);
var
  Query: TFDQuery;
  vTotalReg: Integer;
begin
  vTotalReg := 0;
  gStatus.MinValue := 1;
  gStatus.MaxValue := 4;

  Query := TFDQuery.Create(nil);

  if (MessageDlg('Excluir todas as vendas até o dia ' +
                 FormatDateTime('DD/MM/YYYY', (getDate - 180)) +
                 '. Deseja prosseguir?'
     , mtConfirmation, mbYesNo, 0) = mrNo)
  then
    Exit;

  try
    try
      lblStatus.Caption := 'Aguarde... Excluindo parcelas.';
      lblStatus.Refresh;
      vTotalReg := vTotalReg + 1;

      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMOrcamento.fdtrnsOrcamento;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' delete from tb_orcamento_parcela                                                    ');
      Query.SQL.Add(' where                                                                               ');
      Query.SQL.Add('     (tb_orcamento_parcela.orcp_empresa = :orc_empresa)                              ');
      Query.SQL.Add('   and                                                                               ');
      Query.SQL.Add('     (exists (select tb_orcamento.orc_id                                             ');
      Query.SQL.Add('              from tb_orcamento                                                      ');
      Query.SQL.Add('              where                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_empresa = tb_orcamento_parcela.orcp_empresa)     ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_id = tb_orcamento_parcela.orcp_orcamento)        ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_dt_emissao < (current_date - 180))))             ');
      Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ExecSQL;
      Query.Close;
      gStatus.Progress := vTotalReg;

      //******************************************************************************************************************
      lblStatus.Caption := 'Aguarde... Excluindo Complemento.';
      lblStatus.Refresh;
      vTotalReg := vTotalReg + 1;

      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' delete from tb_orcamento_complemento                                                ');
      Query.SQL.Add(' where                                                                               ');
      Query.SQL.Add('     (tb_orcamento_complemento.ocom_empresa = :orc_empresa)                          ');
      Query.SQL.Add('   and                                                                               ');
      Query.SQL.Add('     (exists (select tb_orcamento.orc_id                                             ');
      Query.SQL.Add('              from tb_orcamento                                                      ');
      Query.SQL.Add('              where                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_empresa = tb_orcamento_complemento.ocom_empresa) ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_id = tb_orcamento_complemento.ocom_orcamento)    ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_dt_emissao < (current_date - 180))))             ');
      Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ExecSQL;
      Query.Close;
      gStatus.Progress := vTotalReg;

      //******************************************************************************************************************
      lblStatus.Caption := 'Aguarde... Excluindo Itens.';
      lblStatus.Refresh;
      vTotalReg := vTotalReg + 1;

      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' delete from tb_orcamento_item                                                       ');
      Query.SQL.Add(' where                                                                               ');
      Query.SQL.Add('     (tb_orcamento_item.orci_empresa = :orc_empresa)                                 ');
      Query.SQL.Add('   and                                                                               ');
      Query.SQL.Add('     (exists (select tb_orcamento.orc_id                                             ');
      Query.SQL.Add('              from tb_orcamento                                                      ');
      Query.SQL.Add('              where                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_empresa = tb_orcamento_item.orci_empresa)        ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_id = tb_orcamento_item.orci_orcamento)           ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_dt_emissao < (current_date - 180))))             ');
      Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ExecSQL;
      Query.Close;
      gStatus.Progress := vTotalReg;

      //******************************************************************************************************************
      lblStatus.Caption := 'Aguarde... Excluindo Vendas.';
      lblStatus.Refresh;
      vTotalReg := vTotalReg + 1;

      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' delete from tb_orcamento                                               ');
      Query.SQL.Add(' where                                                                  ');
      Query.SQL.Add('     (tb_orcamento.orc_empresa = :orc_empresa)                          ');
      Query.SQL.Add('   and                                                                  ');
      Query.SQL.Add('     (tb_orcamento.orc_dt_emissao < (current_date - 180))               ');
      Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ExecSQL;
      Query.Close;

      gStatus.Progress := vTotalReg;

    except
      //except silencioso
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TfrmManExcluirDadosOrcamento.btn365Click(Sender: TObject);
var
  Query: TFDQuery;
  vTotalReg: Integer;
begin
  vTotalReg := 0;
  gStatus.MinValue := 1;
  gStatus.MaxValue := 4;

  Query := TFDQuery.Create(nil);

  if (MessageDlg('Excluir todas as vendas até o dia ' +
                 FormatDateTime('DD/MM/YYYY', (getDate - 365)) +
                 '. Deseja prosseguir?'
     , mtConfirmation, mbYesNo, 0) = mrNo)
  then
    Exit;

  try
    try
      lblStatus.Caption := 'Aguarde... Excluindo parcelas.';
      lblStatus.Refresh;
      vTotalReg := vTotalReg + 1;

      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMOrcamento.fdtrnsOrcamento;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' delete from tb_orcamento_parcela                                                    ');
      Query.SQL.Add(' where                                                                               ');
      Query.SQL.Add('     (tb_orcamento_parcela.orcp_empresa = :orc_empresa)                              ');
      Query.SQL.Add('   and                                                                               ');
      Query.SQL.Add('     (exists (select tb_orcamento.orc_id                                             ');
      Query.SQL.Add('              from tb_orcamento                                                      ');
      Query.SQL.Add('              where                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_empresa = tb_orcamento_parcela.orcp_empresa)     ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_id = tb_orcamento_parcela.orcp_orcamento)        ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_dt_emissao < (current_date - 365))))             ');
      Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ExecSQL;
      Query.Close;
      gStatus.Progress := vTotalReg;

      //******************************************************************************************************************
      lblStatus.Caption := 'Aguarde... Excluindo Complemento.';
      lblStatus.Refresh;
      vTotalReg := vTotalReg + 1;

      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' delete from tb_orcamento_complemento                                                ');
      Query.SQL.Add(' where                                                                               ');
      Query.SQL.Add('     (tb_orcamento_complemento.ocom_empresa = :orc_empresa)                          ');
      Query.SQL.Add('   and                                                                               ');
      Query.SQL.Add('     (exists (select tb_orcamento.orc_id                                             ');
      Query.SQL.Add('              from tb_orcamento                                                      ');
      Query.SQL.Add('              where                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_empresa = tb_orcamento_complemento.ocom_empresa) ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_id = tb_orcamento_complemento.ocom_orcamento)    ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_dt_emissao < (current_date - 365))))             ');
      Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ExecSQL;
      Query.Close;
      gStatus.Progress := vTotalReg;

      //******************************************************************************************************************
      lblStatus.Caption := 'Aguarde... Excluindo Itens.';
      lblStatus.Refresh;
      vTotalReg := vTotalReg + 1;

      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' delete from tb_orcamento_item                                                       ');
      Query.SQL.Add(' where                                                                               ');
      Query.SQL.Add('     (tb_orcamento_item.orci_empresa = :orc_empresa)                                 ');
      Query.SQL.Add('   and                                                                               ');
      Query.SQL.Add('     (exists (select tb_orcamento.orc_id                                             ');
      Query.SQL.Add('              from tb_orcamento                                                      ');
      Query.SQL.Add('              where                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_empresa = tb_orcamento_item.orci_empresa)        ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_id = tb_orcamento_item.orci_orcamento)           ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_orcamento.orc_dt_emissao < (current_date - 365))))             ');
      Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ExecSQL;
      Query.Close;
      gStatus.Progress := vTotalReg;

      //******************************************************************************************************************
      lblStatus.Caption := 'Aguarde... Excluindo Vendas.';
      lblStatus.Refresh;
      vTotalReg := vTotalReg + 1;

      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' delete from tb_orcamento                                               ');
      Query.SQL.Add(' where                                                                  ');
      Query.SQL.Add('     (tb_orcamento.orc_empresa = :orc_empresa)                          ');
      Query.SQL.Add('   and                                                                  ');
      Query.SQL.Add('     (tb_orcamento.orc_dt_emissao < (current_date - 365))               ');
      Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ExecSQL;
      Query.Close;

      gStatus.Progress := vTotalReg;

    except
      //except silencioso
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TfrmManExcluirDadosOrcamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManExcluirDadosOrcamento.btnConfirmarClick(Sender: TObject);
var
  Query, QueryOrc: TFDQuery;
  i, vTotalReg: Integer;
begin
  i := 0;
  vTotalReg := 0;
  QueryOrc := TFDQuery.Create(nil);
  Query := TFDQuery.Create(nil);

  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;

    QueryOrc.Connection := DMBase.fdconBase;
    QueryOrc.Transaction := DMOrcamento.fdtrnsOrcamento;
    QueryOrc.Close;
    QueryOrc.SQL.Clear;
    QueryOrc.SQL.Add(' select                                                     ');
    QueryOrc.SQL.Add('    tb_pedido_venda.pev_nota_fiscal,                        ');
    QueryOrc.SQL.Add('    tb_pedido_venda.pev_id_origem                           ');
    QueryOrc.SQL.Add(' from tb_pedido_venda                                       ');
    QueryOrc.SQL.Add(' where                                                      ');
    QueryOrc.SQL.Add('     (tb_pedido_venda.pev_empresa = :pev_empresa)           ');
    QueryOrc.SQL.Add('   and                                                      ');
    QueryOrc.SQL.Add('     (tb_pedido_venda.pev_origem = ''NFCE'')                ');
    QueryOrc.SQL.Add('   and                                                      ');
    QueryOrc.SQL.Add('     (tb_pedido_venda.pev_nota_fiscal > 0)                  ');
    QueryOrc.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QueryOrc.Open();
    if (QueryOrc.RecordCount > 0) then
    begin
      QueryOrc.Last;
      QueryOrc.First;
      gStatus.MinValue := 1;
      gStatus.MaxValue := QueryOrc.RecordCount;
      vTotalReg := QueryOrc.RecordCount;
      while not(QueryOrc.Eof) do
      begin
        i := i + 1;
        //******************************************************************************************************************
        lblStatus.Caption := 'Aguarde... Atualizando registro ' +
                             IntToStr(i) +
                             ' de ' +
                             IntToStr(vTotalReg);
        lblStatus.Refresh;

        Query.SQL.Clear;
        Query.SQL.Add(' update tb_orcamento                                                                  ');
        Query.SQL.Add(' set tb_orcamento.orc_nota_fiscal = :orc_nota_fiscal                                  ');
        Query.SQL.Add(' where                                                                                ');
        Query.SQL.Add('    (tb_orcamento.orc_empresa = :orc_empresa) and                                     ');
        Query.SQL.Add('    (tb_orcamento.orc_id = :orc_id)                                                   ');
        Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('orc_id').AsInteger := QueryOrc.FieldByName('pev_id_origem').AsInteger;
        Query.ParamByName('orc_nota_fiscal').AsInteger := QueryOrc.FieldByName('pev_nota_fiscal').AsInteger;
        Query.ExecSQL;
        Query.Close;

        //******************************************************************************************************************

        Query.SQL.Clear;
        Query.SQL.Add(' update tb_nota_fiscal                                                                ');
        Query.SQL.Add(' set tb_nota_fiscal.nf_pre_venda = :nf_pre_venda                                      ');
        Query.SQL.Add(' where                                                                                ');
        Query.SQL.Add('    (tb_nota_fiscal.nf_empresa = :nf_empresa) and                                     ');
        Query.SQL.Add('    (tb_nota_fiscal.nf_id = :nf_id)                                                   ');
        Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('nf_id').AsInteger := QueryOrc.FieldByName('pev_nota_fiscal').AsInteger;
        Query.ParamByName('nf_pre_venda').AsInteger := QueryOrc.FieldByName('pev_id_origem').AsInteger;
        Query.ExecSQL;
        Query.Close;

        gStatus.Progress := i;

        QueryOrc.Next;
      end;
    end;

  finally
    FreeAndNil(Query);
    FreeAndNil(QueryOrc);
  end;
end;

procedure TfrmManExcluirDadosOrcamento.FormShow(Sender: TObject);
begin
  inherited;

  if (ParametroAbertura.pString01 = 'EXCLUIR') then
  begin
    btn180.Visible := True;
    btn365.Visible := True;
    btnConfirmar.Visible := False;
  end
  else
  begin
    btn180.Visible := False;
    btn365.Visible := False;
    btnConfirmar.Visible := True;
  end;
end;

end.

