view: ventes_test {
    sql_table_name: `bv-prod.Matillion_Perm_Table.TF_VENTE_N_N3` ;;

    dimension: pk {
      primary_key: yes
      hidden: yes
      sql: TO_JSON_STRING(STRUCT(${TABLE}.CD_Magasin, ${TABLE}.Dte_Vte, ${TABLE}.Typ_Vente,
        ${TABLE}.CD_Article, ${TABLE}.CD_Article_Original)) ;;
    }

    dimension_group: vente {
      type: time
      timeframes: [raw, date, month, quarter, year]
      datatype: date
      convert_tz: no
      sql: ${TABLE}.Dte_Vte ;;
    }

    dimension: cd_magasin { sql: ${TABLE}.CD_Magasin ;; }
    dimension: cd_article { sql: ${TABLE}.CD_Article ;; }
    dimension: typ_vente  { type: number sql: ${TABLE}.Typ_Vente ;; }

    measure: ca_ht    { type: sum sql: ${TABLE}.ca_ht ;; }
    measure: ca_ht_n1 { type: sum sql: ${TABLE}.ca_ht_sn1 ;; }
    measure: evol_ca_ht_n1 {
      type: number
      value_format_name: percent_1
      sql: SAFE_DIVIDE(${ca_ht} - ${ca_ht_n1}, ${ca_ht_n1}) ;;
    }
  measure: marge_brute {
    label: "Marge brute"
    type: sum
    value_format_name: decimal_2
    sql: ${TABLE}.marge_brute ;;
  }

  measure: marge_brute_n1 {
    label: "Marge brute N-1"
    type: sum
    value_format_name: decimal_2
    sql: ${TABLE}.marge_brute_sn1 ;;
  }

  measure: qtite {
    label: "Quantité"
    type: sum
    value_format_name: decimal_0
    sql: ${TABLE}.Qtite ;;
  }

  measure: qtite_n1 {
    label: "Quantité N-1"
    type: sum
    value_format_name: decimal_0
    sql: ${TABLE}.Qtite_sn1 ;;
  }

  filter: periode_n {
    label: "Période N"
    type: date
  }
  filter: periode_n1 {
    label: "Période N-1"
    type: date
  }

  measure: ca_ht_periode_n {
    label: "CA HT"
    group_label: "Périodes"
    type: sum
    value_format_name: eur_0
    sql: CASE WHEN {% condition periode_n %} CAST(${TABLE}.Dte_Vte AS TIMESTAMP) {% endcondition %} THEN ${TABLE}.ca_ht END ;;
  }
  measure: ca_ht_periode_n1 {
    label: "CA HT (N-1)"
    group_label: "Périodes"
    type: sum
    value_format_name: eur_0
    sql: CASE WHEN {% condition periode_n1 %} CAST(${TABLE}.Dte_Vte AS TIMESTAMP) {% endcondition %} THEN ${TABLE}.ca_ht END ;;
  }
  measure: marge_periode_n {
    label: "Marge"
    group_label: "Périodes"
    type: sum
    value_format_name: eur_0
    sql: CASE WHEN {% condition periode_n %} CAST(${TABLE}.Dte_Vte AS TIMESTAMP) {% endcondition %} THEN ${TABLE}.marge_brute END ;;
  }
  measure: marge_periode_n1 {
    label: "Marge (N-1)"
    group_label: "Périodes"
    type: sum
    value_format_name: eur_0
    sql: CASE WHEN {% condition periode_n1 %} CAST(${TABLE}.Dte_Vte AS TIMESTAMP) {% endcondition %} THEN ${TABLE}.marge_brute END ;;
  }
  measure: qtite_periode_n {
    label: "Qte"
    group_label: "Périodes"
    type: sum
    value_format_name: decimal_0
    sql: CASE WHEN {% condition periode_n %} CAST(${TABLE}.Dte_Vte AS TIMESTAMP) {% endcondition %} THEN ${TABLE}.Qtite END ;;
  }
  measure: qtite_periode_n1 {
    label: "Qte (N-1)"
    group_label: "Périodes"
    type: sum
    value_format_name: decimal_0
    sql: CASE WHEN {% condition periode_n1 %} CAST(${TABLE}.Dte_Vte AS TIMESTAMP) {% endcondition %} THEN ${TABLE}.Qtite END ;;
  }

  measure: taux_marge_periode_n {
    label: "Taux de marge"
    group_label: "Périodes"
    type: number
    value_format_name: percent_2
    sql: SAFE_DIVIDE(${marge_periode_n}, ${ca_ht_periode_n}) ;;
  }
  measure: prog_ca_ht_periode {
    label: "Prog CA"
    group_label: "Périodes"
    type: number
    value_format_name: percent_2
    sql: SAFE_DIVIDE(${ca_ht_periode_n} - ${ca_ht_periode_n1}, ${ca_ht_periode_n1}) ;;
  }
  measure: prog_marge_periode {
    label: "Prog Marge"
    group_label: "Périodes"
    type: number
    value_format_name: percent_2
    sql: SAFE_DIVIDE(${marge_periode_n} - ${marge_periode_n1}, ${marge_periode_n1}) ;;
  }
  measure: prog_qtite_periode {
    label: "Prog Qte"
    group_label: "Périodes"
    type: number
    value_format_name: percent_2
    sql: SAFE_DIVIDE(${qtite_periode_n} - ${qtite_periode_n1}, ${qtite_periode_n1}) ;;
  }

}
