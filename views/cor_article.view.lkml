view: cor_article {
  view_label: "Articles - Territoire"
  sql_table_name: `bv-prod.cor.article` ;;

  dimension: pk {
    primary_key: yes
    hidden: yes
    sql: TO_JSON_STRING(STRUCT(${TABLE}.c_article, ${TABLE}.c_territoire, ${TABLE}.c_enseigne, ${TABLE}.c_locale, ${TABLE}.d_debut)) ;;
  }

  # INTEGER dans BigQuery, converti pour la jointure avec les ventes
  dimension: c_article {
    label: "Code article"
    type: string
    sql: CAST(${TABLE}.c_article AS STRING) ;;
  }

  dimension: l_article {
    label: "Libellé article"
    type: string
    sql: ${TABLE}.l_article ;;
  }

  dimension: c_locale {
    label: "Code langue"
    type: string
    sql: ${TABLE}.c_locale ;;
  }

  dimension: c_territoire {
    label: "Code territoire"
    type: string
    sql: ${TABLE}.c_territoire ;;
  }

  dimension: l_territoire {
    label: "Territoire"
    type: string
    sql: ${TABLE}.l_territoire ;;
  }

  dimension: c_enseigne {
    label: "Code enseigne"
    type: string
    sql: ${TABLE}.c_enseigne ;;
  }

  dimension: l_enseigne {
    label: "Enseigne"
    type: string
    sql: ${TABLE}.l_enseigne ;;
  }

  dimension: c_type {
    label: "Code type"
    type: string
    sql: ${TABLE}.c_type ;;
  }

  dimension: l_type {
    label: "Type"
    type: string
    sql: ${TABLE}.l_type ;;
  }

  dimension: l_marque {
    label: "Marque"
    type: string
    sql: ${TABLE}.l_marque ;;
  }

  dimension: c_gamme {
    label: "Code gamme"
    type: number
    value_format_name: id
    sql: ${TABLE}.c_gamme ;;
  }

  dimension: l_gamme {
    label: "Gamme"
    type: string
    sql: ${TABLE}.l_gamme ;;
  }

  dimension: c_etat {
    label: "Code état"
    type: number
    value_format_name: id
    sql: ${TABLE}.c_etat ;;
  }

  dimension: l_etat {
    label: "État"
    type: string
    sql: ${TABLE}.l_etat ;;
  }

  dimension: u_creation {
    label: "Créé par"
    type: string
    sql: ${TABLE}.u_creation ;;
  }

  dimension: u_modification {
    label: "Modifié par"
    type: string
    sql: ${TABLE}.u_modification ;;
  }

  dimension_group: d_creation {
    label: "Création"
    type: time
    timeframes: [raw, time, date, month, year]
    datatype: datetime
    convert_tz: no
    sql: ${TABLE}.d_creation ;;
  }

  dimension_group: d_modification {
    label: "Modification"
    type: time
    timeframes: [raw, time, date, month, year]
    datatype: datetime
    convert_tz: no
    sql: ${TABLE}.d_modification ;;
  }

  dimension_group: d_debut {
    label: "Début validité"
    type: time
    timeframes: [raw, time, date, month, year]
    datatype: datetime
    convert_tz: no
    sql: ${TABLE}.d_debut ;;
  }

  dimension_group: d_fin {
    label: "Fin validité"
    type: time
    timeframes: [raw, time, date, month, year]
    datatype: datetime
    convert_tz: no
    sql: ${TABLE}.d_fin ;;
  }
}
