object DMRelatorioMultiEmpresa: TDMRelatorioMultiEmpresa
  OldCreateOrder = False
  Height = 658
  Width = 1148
  object fdqryREL_MULTI_VENDAS: TFDQuery
    SQL.Strings = (
      
        '-- CTE para obter todas as empresas e codificar a consulta din'#226'm' +
        'ica'
      'WITH RECURSIVE EmpresaList AS ('
      '    SELECT'
      '        e.empresa_id,'
      '        ROW_NUMBER() OVER() AS row_num'
      '    FROM'
      '        tb_empresa e'
      '),'
      'VendaPorProduto AS ('
      '    SELECT'
      '        m.produto_id,'
      '        e.empresa_id,'
      '        SUM(m.quantidade * m.preco_unitario) AS total_venda'
      '    FROM'
      '        tb_movimentacao m'
      '    JOIN'
      '        tb_empresa e ON m.empresa_id = e.empresa_id'
      '    WHERE'
      '        m.tipo_movimentacao = '#39'VENDA'#39' AND'
      
        '        m.data BETWEEN DATEADD(-3 MONTH TO CURRENT_DATE) AND CUR' +
        'RENT_DATE'
      '    GROUP BY'
      '        m.produto_id, e.empresa_id'
      ')'
      'SELECT'
      '    p.produto_id,'
      
        '    MAX(CASE WHEN e.row_num = 1 THEN v.total_venda ELSE 0 END) A' +
        'S empresa_1,'
      
        '    MAX(CASE WHEN e.row_num = 2 THEN v.total_venda ELSE 0 END) A' +
        'S empresa_2,'
      
        '    MAX(CASE WHEN e.row_num = 3 THEN v.total_venda ELSE 0 END) A' +
        'S empresa_3,'
      '    -- Continue para mais empresas se necess'#225'rio'
      'FROM'
      '    tb_produto p'
      'LEFT JOIN'
      '    VendaPorProduto v ON p.produto_id = v.produto_id'
      'LEFT JOIN'
      '    EmpresaList e ON v.empresa_id = e.empresa_id'
      'GROUP BY'
      '    p.produto_id'
      'ORDER BY'
      '    p.produto_id;')
    Left = 960
    Top = 88
  end
end
