@AbapCatalog.sqlViewName: 'ZV_JYPM_PROJECT'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Consumer – Projetos'
@Metadata.ignorePropagatedAnnotations: true
define view ZC_JY_PROJECTS
  as select from zi_projects as zp
{

      @UI: { selectionField: [{ position: 10 }],
                   lineItem: [{ position: 10, label: 'ID' }] }
  key zp.Id,
      @UI: { selectionField: [{ position: 20 }],
                   lineItem: [{ position: 20, label: 'Titulo' }] }
      zp.Titulo,
      @UI: { lineItem: [{ position: 30, label: 'Descricao' }] }
      zp.Descricao,
      @UI: { selectionField: [{ position: 30 }],
                   lineItem: [{ position: 40, label: 'Modulo' }] }
      zp.Modulo,
      @UI: { selectionField: [{ position: 40 }],
                   lineItem: [{ position: 50, label: 'Setor' }] }
      @ObjectModel.text.element: ['SetorText']
      zp.Setor,
      zp.SetorText,
      @UI: { selectionField: [{ position: 50 }],
                   lineItem: [{ position: 60, label: 'Equipe' }] }
      @ObjectModel.text.element: ['EquipeText']
      @UI.textArrangement:  #TEXT_ONLY
      zp.Equipe,
      zp.EquipeText,
      zp.Responsavel,
      zp.DataInicio,
      zp.DataFim,
      zp.DataFimReal,
      zp.CriadoPor,
      zp.CriadoEm,
      zp.ModificadoPor,
      zp.ModificadoEm
}
