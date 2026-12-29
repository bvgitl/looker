view: art_arbo_dwh {
  view_label: "Articles - Arborescence"
  sql_table_name: `bv-prod.Matillion_Perm_Table.ART_ARBO_DWH` ;;

  dimension: pk {
    primary_key: yes
    hidden: yes
    sql: TO_JSON_STRING(STRUCT(${TABLE}.c_article, ${TABLE}.c_arbre, ${TABLE}.c_noeud)) ;;
  }

  dimension: c_article {
    label: "Code article"
    type: string
    sql: ${TABLE}.c_article ;;
  }

  dimension: c_arbre {
    label: "Code arbre"
    type: number
    value_format_name: id
    sql: ${TABLE}.c_arbre ;;
  }

  dimension: c_noeud {
    label: "Code niveau 4"
    type: number
    value_format_name: id
    sql: ${TABLE}.c_noeud ;;
  }

  dimension: code_ss_famille {
    label: "Code sous-famille"
    type: string
    sql: LEFT(CAST(${TABLE}.c_noeud AS STRING), 4) ;;
  }

  dimension: code_famille {
    label: "Code famille"
    type: string
    sql: LEFT(CAST(${TABLE}.c_noeud AS STRING), 2) ;;
  }
}
