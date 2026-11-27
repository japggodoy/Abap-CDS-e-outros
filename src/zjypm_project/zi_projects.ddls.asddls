@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AbapCatalog.sqlViewName: 'ZVW_JYPM_PROJECT'

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'CDS Interface - Projeto'

@Metadata.ignorePropagatedAnnotations: true

define view zi_projects
  as select from zjypmt_003 as zp

  association [1..1] to zjypmt_001 as _zt001 on zp.setor = _zt001.setor
  association [1..1] to zjypmt_004 as _zt004 on zp.equipe = _zt004.id
{
  key id               as Id,
      titulo           as Titulo,
      descricao        as Descricao,
      modulo           as Modulo,
      setor            as Setor,
      _zt001.descricao as SetorText,
      equipe           as Equipe,
      _zt004.descricao as EquipeText,
      responsavel      as Responsavel,
      data_inicio      as DataInicio,
      data_fim         as DataFim,
      data_fim_real    as DataFimReal,
      criado_por       as CriadoPor,
      criado_em        as CriadoEm,
      modificado_por   as ModificadoPor,
      modificado_em    as ModificadoEm,

      /* Associations */
      _zt001
}
