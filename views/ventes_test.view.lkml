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
}
