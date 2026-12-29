---
- dashboard: tbj_auto_fr_j1_ventes_test
  title: TBJ Auto FR J-1 (ventes_test)
  preferred_viewer: dashboards-next
  description: ''
  layout: newspaper
  tabs:
  - name: ''
    label: ''
  elements:
  - title: CA
    name: CA
    model: bureauvallee_prod
    explore: ventes_test
    type: single_value
    fields: [ventes_test.ca_ht, ventes_test.evol_ca_ht_n1]
    filters:
      ventes_test.typ_vente: "0"
    limit: 500
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: true
    comparison_type: change
    comparison_reverse_colors: false
    show_comparison_label: false
    enable_conditional_formatting: false
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
    custom_color: "#E57947"
    value_format: "### ### ###"
    comparison_label: Prog CA
    conditional_formatting: [{type: equal to, value: !!null '', background_color: "#3EB0D5",
        font_color: !!null '', color_application: {collection_id: b43731d5-dc87-4a8e-b807-635bef3948e7,
          palette_id: 85de97da-2ded-4dec-9dbd-e6a7d36d5825}, bold: false, italic: false,
        strikethrough: false, fields: !!null ''}]
    defaults_version: 1
    hidden_fields: []
    hidden_points_if_no: []
    series_labels: {}
    show_view_names: true
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      Code Article: ventes_test.cd_article
    row: 0
    col: 4
    width: 3
    height: 3
    tab_name: ''
  - title: Marge
    name: Marge
    model: bureauvallee_prod
    explore: ventes_test
    type: single_value
    fields: [ventes_test.marge_brute, ventes_test.marge_brute_n1]
    dynamic_fields:
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.marge_brute_n1}-1"
      label: Prog Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_marge
      _type_hint: number
    hidden_fields: [ventes_test.marge_brute_n1]
    filters:
      ventes_test.typ_vente: "0"
    limit: 500
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: true
    comparison_type: change
    comparison_reverse_colors: false
    show_comparison_label: false
    enable_conditional_formatting: false
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
    custom_color: "#FBB555"
    value_format: "### ### ###"
    defaults_version: 1
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      Code Article: ventes_test.cd_article
    row: 0
    col: 7
    width: 3
    height: 3
    tab_name: ''
  - title: CA Magasins
    name: CA Magasins
    model: bureauvallee_prod
    explore: ventes_test
    type: looker_grid
    fields: [ventes_test.ca_ht, ventes_test.evol_ca_ht_n1, ventes_test.marge_brute, ventes_test.qtite, ventes_test.cd_magasin, magasins.nom_tbe, ventes_test.marge_brute_n1, ventes_test.qtite_n1]
    dynamic_fields:
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.ca_ht}"
      label: Taux de Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: taux_marge
      _type_hint: number
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.marge_brute_n1}-1"
      label: Prog Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_marge
      _type_hint: number
    - category: table_calculation
      expression: "${ventes_test.qtite}/${ventes_test.qtite_n1}-1"
      label: Prog QTE
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_qte
      _type_hint: number
    hidden_fields: [ventes_test.marge_brute_n1, ventes_test.qtite_n1]
    filters:
      ventes_test.typ_vente: "0"
    sorts: [ventes_test.ca_ht desc]
    limit: 500
    column_limit: 50
    total: true
    show_view_names: false
    show_row_numbers: true
    transpose: false
    truncate_text: true
    hide_totals: false
    hide_row_totals: false
    size_to_fit: false
    table_theme: editable
    limit_displayed_rows: false
    enable_conditional_formatting: true
    header_text_alignment: center
    header_font_size: '12'
    rows_font_size: '12'
    conditional_formatting_include_totals: true
    conditional_formatting_include_nulls: false
    show_sql_query_menu_options: false
    column_order: ["$$$_row_numbers_$$$", ventes_test.cd_magasin, magasins.nom_tbe,
      ventes_test.ca_ht, ventes_test.evol_ca_ht_n1, taux_marge,
      ventes_test.marge_brute, prog_marge, ventes_test.qtite,
      prog_qte]
    show_totals: true
    show_row_totals: true
    truncate_header: false
    minimum_column_width: 25
    series_labels:
      taux_marge: Taux de Marge
      article_arbo.n2_famille: Famille
      ventes_test.cd_magasin: Code BV
      magasins.nom_tbe: Nom
      ventes_test.evol_ca_ht_n1: Prog CA
      prog_marge: Prog Marge
      prog_qte: Prog QTE
      ventes_test.marge_brute: Marge valeur
      ventes_test.qtite: Qte
    series_column_widths:
      magasins.nom_tbe: 220
      ventes_test.ca_ht: 130
      ventes_test.qtite: 70
      prog_marge: 60
      prog_qte: 50
      ventes_test.evol_ca_ht_n1: 55
      taux_marge: 60
      ventes_test.marge_brute: 85
      ventes_test.cd_magasin: 60
    series_cell_visualizations:
      ventes_test.marge_brute:
        is_active: false
      ventes_test.ca_ht:
        is_active: true
    series_text_format:
      ventes_test.ca_ht:
        align: center
      ventes_test.evol_ca_ht_n1:
        align: center
      taux_marge:
        align: center
      prog_marge:
        align: center
      ventes_test.marge_brute:
        align: center
      ventes_test.qtite:
        align: center
      prog_qte:
        align: center
      ventes_test.cd_magasin:
        align: center
        bold: true
      magasins.nom_tbe:
        bold: true
        align: center
    limit_displayed_rows_values:
      show_hide: hide
      first_last: first
      num_rows: ''
    header_background_color: "#D3D3D3"
    conditional_formatting: [{type: less than, value: 0, background_color: "#ff928c",
        font_color: "#B32F37", color_application: {collection_id: b43731d5-dc87-4a8e-b807-635bef3948e7,
          palette_id: 1e4d66b9-f066-4c33-b0b7-cc10b4810688, options: {constraints: {
              min: {type: minimum}, mid: {type: number, value: 0}, max: {type: maximum}},
            mirror: true, reverse: false, stepped: false}}, bold: false, italic: false,
        strikethrough: false, fields: [prog_marge, prog_qte,
          ventes_test.evol_ca_ht_n1]}]
    series_value_format:
      ventes_test.ca_ht:
        name: eur_0
        decimals: '0'
        format_string: '"€"#,##0'
        label: Euros (0)
        label_prefix: Euros
      ventes_test.marge_brute:
        name: eur_0
        decimals: '0'
        format_string: '"€"#,##0'
        label: Euros (0)
        label_prefix: Euros
    x_axis_gridlines: false
    y_axis_gridlines: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    legend_position: left
    point_style: none
    show_value_labels: false
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    y_axes: [{label: '', orientation: bottom, series: [{axisId: ventes_test.ca_ht,
            id: ventes_test.ca_ht, name: CA HT}, {axisId: ventes_test.marge_brute,
            id: ventes_test.marge_brute, name: Marge}, {axisId: ventes_test.qtite,
            id: ventes_test.qtite, name: Qte}], showLabels: false, showValues: false,
        unpinAxis: false, tickDensity: default, tickDensityCustom: 5, type: linear}]
    x_axis_label: Divison
    hide_legend: true
    column_spacing_ratio: 0.4
    defaults_version: 1
    value_labels: legend
    label_type: labPer
    pinned_columns:
      "$$$_row_numbers_$$$": left
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      N1 Division: article_arbo.n1_division
      N2 Famille: article_arbo.n2_famille
      N3 Ss Famille: article_arbo.n3_sous_famille
      Code Article: ventes_test.cd_article
    row: 13
    col: 0
    width: 11
    height: 12
    tab_name: ''
  - title: "% Marge"
    name: "% Marge"
    model: bureauvallee_prod
    explore: ventes_test
    type: single_value
    fields: [ventes_test.marge_brute, ventes_test.ca_ht]
    dynamic_fields:
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.ca_ht}"
      label: Taux de Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: taux_marge
      _type_hint: number
    hidden_fields: [ventes_test.marge_brute, ventes_test.ca_ht]
    filters:
      ventes_test.typ_vente: "0"
    limit: 500
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: false
    comparison_type: change
    comparison_reverse_colors: false
    show_comparison_label: false
    enable_conditional_formatting: false
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
    custom_color: "#FBB555"
    value_format: ''
    defaults_version: 1
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      Code Article: ventes_test.cd_article
    row: 3
    col: 4
    width: 3
    height: 3
    tab_name: ''
  - title: CA Web
    name: CA Web
    model: bureauvallee_prod
    explore: pdt_vente
    type: single_value
    fields: [pdt_vente.sum_CA_drive_select_mois, pdt_vente.sum_CA_drive_select_mois_N1]
    filters:
      pdt_vente.Type_retrocession: Hors rétrocession
    limit: 500
    column_limit: 50
    dynamic_fields:
    - category: table_calculation
      expression: "${pdt_vente.sum_CA_drive_select_mois}/${pdt_vente.sum_CA_drive_select_mois_N1}-1"
      label: Prog Drive
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_drive
      _type_hint: number
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: true
    comparison_type: change
    comparison_reverse_colors: false
    show_comparison_label: false
    enable_conditional_formatting: false
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
    custom_color: "#592EC2"
    value_format: '"€" 0 000'
    defaults_version: 1
    hidden_pivots: {}
    hidden_fields: [pdt_vente.sum_CA_drive_select_mois_N1]
    listen:
      Region: pdt_vente.region
      Animateur: pdt_vente.animateur
      Magasin: pdt_vente.nom
      France / International: pdt_vente.Groupe_Region
      Territoire: pdt_vente.pays_vente
      Type: pdt_vente.typ
      Cd Magasin: pdt_vente.cd_magasin
      Période n: pdt_vente.date_filter
      Période n-1 (CA Web): pdt_vente.date_filter_1
    row: 3
    col: 7
    width: 3
    height: 3
    tab_name: ''
  - name: ''
    type: text
    title_text: ''
    subtitle_text: ''
    body_text: '[{"children":[{"text":""}],"type":"p"},{"type":"img","url":"data:image/png;base64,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","children":[{"text":""}],"id":"vk65i"}]'
    rich_content_json: '{"format":"slate"}'
    row: 0
    col: 0
    width: 4
    height: 3
    tab_name: ''
  - title: Répartition CA
    name: Répartition CA
    model: bureauvallee_prod
    explore: ventes_test
    type: looker_pie
    fields: [ventes_test.ca_ht, article_arbo.n1_division]
    filters:
      ventes_test.typ_vente: "0"
    sorts: [ventes_test.ca_ht desc 0]
    limit: 500
    column_limit: 50
    total: true
    dynamic_fields:
    - args:
      - ventes_test.ca_ht
      calculation_type: percent_of_column_sum
      category: table_calculation
      based_on: ventes_test.ca_ht
      label: "% de Ventes CA HT"
      source_field: ventes_test.ca_ht
      table_calculation: de_ventes_ca_ht
      value_format:
      value_format_name: percent_0
      _kind_hint: measure
      _type_hint: number
      is_disabled: true
    - args:
      - ventes_test.marge_brute
      calculation_type: percent_of_column_sum
      category: table_calculation
      based_on: ventes_test.marge_brute
      label: "% de Ventes Marge"
      source_field: ventes_test.marge_brute
      table_calculation: de_ventes_marge
      value_format:
      value_format_name: percent_0
      _kind_hint: dimension
      _type_hint: number
      is_disabled: true
    - args:
      - ventes_test.qtite
      calculation_type: percent_of_column_sum
      category: table_calculation
      based_on: ventes_test.qtite
      label: "% de Ventes Qte"
      source_field: ventes_test.qtite
      table_calculation: de_ventes_qte
      value_format:
      value_format_name: percent_0
      _kind_hint: dimension
      _type_hint: number
      is_disabled: true
    value_labels: legend
    label_type: labPer
    inner_radius: 60
    start_angle: 10
    end_angle: 0
    color_application:
      collection_id: 7c56cc21-66e4-41c9-81ce-a60e1c3967b2
      palette_id: 5d189dfc-4f46-46f3-822b-bfb0b61777b1
      options:
        steps: 5
        reverse: false
    series_colors: {}
    series_labels:
      article_arbo.n1_division: Divison
      pdt_de_la_marge: Pdt Marge
      taux_marge: Taux de marge
    arm_length: 25
    arm_weight: 50
    spinner_length: 100
    spinner_weight: 50
    angle: 90
    cutout: 50
    range_x: 1
    range_y: 1
    show_view_names: false
    show_row_numbers: false
    transpose: false
    truncate_text: true
    hide_totals: false
    hide_row_totals: false
    size_to_fit: true
    table_theme: gray
    limit_displayed_rows: false
    enable_conditional_formatting: false
    header_text_alignment: center
    header_font_size: '12'
    rows_font_size: '12'
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
    show_sql_query_menu_options: false
    column_order: [article_arbo.n1_division, ventes_test.ca_ht, ventes_test.evol_ca_ht_n1,
      de_ventes_ca_ht, taux_marge, ventes_test.marge_brute,
      prog_marge, de_ventes_marge, ventes_test.qtite,
      prog_qte, de_ventes_qte]
    show_totals: true
    show_row_totals: true
    truncate_header: false
    series_column_widths:
      article_arbo.n1_division: 277
      ventes_test.ca_ht: 127
    series_cell_visualizations:
      ventes_test.marge_brute:
        is_active: false
      ventes_test.ca_ht:
        is_active: false
    series_text_format:
      ventes_test.ca_ht:
        bg_color: "#FBB555"
        align: right
    limit_displayed_rows_values:
      show_hide: hide
      first_last: first
      num_rows: ''
    conditional_formatting: [{type: less than, value: 0, background_color: '', font_color: "#B32F37",
        color_application: {collection_id: b43731d5-dc87-4a8e-b807-635bef3948e7, palette_id: 1e4d66b9-f066-4c33-b0b7-cc10b4810688,
          options: {constraints: {min: {type: minimum}, mid: {type: number, value: 0},
              max: {type: maximum}}, mirror: true, reverse: false, stepped: false}},
        bold: false, italic: false, strikethrough: false, fields: []}]
    x_axis_gridlines: false
    y_axis_gridlines: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    legend_position: left
    point_style: none
    show_value_labels: false
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    y_axes: [{label: '', orientation: bottom, series: [{axisId: ventes_test.ca_ht,
            id: ventes_test.ca_ht, name: CA HT}, {axisId: ventes_test.marge_brute,
            id: ventes_test.marge_brute, name: Marge}, {axisId: ventes_test.qtite,
            id: ventes_test.qtite, name: Qte}], showLabels: false, showValues: false,
        unpinAxis: false, tickDensity: default, tickDensityCustom: 5, type: linear}]
    x_axis_label: Divison
    hide_legend: true
    column_spacing_ratio: 0.4
    defaults_version: 1
    minimum_column_width: 75
    hidden_fields: []
    hidden_points_if_no: []
    show_null_points: true
    interpolation: linear
    groupBars: true
    labelSize: 10pt
    showLegend: true
    up_color: false
    down_color: false
    total_color: false
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      Code Article: ventes_test.cd_article
    row: 0
    col: 10
    width: 7
    height: 6
    tab_name: ''
  - title: Tranche d'âge
    name: Tranche d'âge
    model: bureauvallee_prod
    explore: ventes_test
    type: looker_pie
    fields: [ventes_test.ca_ht, magasins.tranche_age]
    filters:
      ventes_test.typ_vente: "0"
    sorts: [ventes_test.ca_ht desc 0]
    limit: 500
    column_limit: 50
    total: true
    dynamic_fields:
    - args:
      - ventes_test.ca_ht
      calculation_type: percent_of_column_sum
      category: table_calculation
      based_on: ventes_test.ca_ht
      label: "% de Ventes CA HT"
      source_field: ventes_test.ca_ht
      table_calculation: de_ventes_ca_ht
      value_format:
      value_format_name: percent_0
      _kind_hint: measure
      _type_hint: number
      is_disabled: true
    - args:
      - ventes_test.marge_brute
      calculation_type: percent_of_column_sum
      category: table_calculation
      based_on: ventes_test.marge_brute
      label: "% de Ventes Marge"
      source_field: ventes_test.marge_brute
      table_calculation: de_ventes_marge
      value_format:
      value_format_name: percent_0
      _kind_hint: dimension
      _type_hint: number
      is_disabled: true
    - args:
      - ventes_test.qtite
      calculation_type: percent_of_column_sum
      category: table_calculation
      based_on: ventes_test.qtite
      label: "% de Ventes Qte"
      source_field: ventes_test.qtite
      table_calculation: de_ventes_qte
      value_format:
      value_format_name: percent_0
      _kind_hint: dimension
      _type_hint: number
      is_disabled: true
    value_labels: legend
    label_type: labPer
    inner_radius: 60
    start_angle: 10
    end_angle: 0
    color_application:
      collection_id: 7c56cc21-66e4-41c9-81ce-a60e1c3967b2
      palette_id: 5d189dfc-4f46-46f3-822b-bfb0b61777b1
      options:
        steps: 5
        reverse: false
    series_colors: {}
    series_labels:
      article_arbo.n1_division: Divison
      pdt_de_la_marge: Pdt Marge
      taux_marge: Taux de marge
    arm_length: 25
    arm_weight: 50
    spinner_length: 100
    spinner_weight: 50
    angle: 90
    cutout: 50
    range_x: 1
    range_y: 1
    show_view_names: false
    show_row_numbers: false
    transpose: false
    truncate_text: true
    hide_totals: false
    hide_row_totals: false
    size_to_fit: true
    table_theme: gray
    limit_displayed_rows: false
    enable_conditional_formatting: false
    header_text_alignment: center
    header_font_size: '12'
    rows_font_size: '12'
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
    show_sql_query_menu_options: false
    column_order: [article_arbo.n1_division, ventes_test.ca_ht, ventes_test.evol_ca_ht_n1,
      de_ventes_ca_ht, taux_marge, ventes_test.marge_brute,
      prog_marge, de_ventes_marge, ventes_test.qtite,
      prog_qte, de_ventes_qte]
    show_totals: true
    show_row_totals: true
    truncate_header: false
    series_column_widths:
      ventes_test.ca_ht: 127
    series_cell_visualizations:
      ventes_test.marge_brute:
        is_active: false
      ventes_test.ca_ht:
        is_active: false
    series_text_format:
      ventes_test.ca_ht:
        bg_color: "#FBB555"
        align: right
    limit_displayed_rows_values:
      show_hide: hide
      first_last: first
      num_rows: ''
    conditional_formatting: [{type: less than, value: 0, background_color: '', font_color: "#B32F37",
        color_application: {collection_id: b43731d5-dc87-4a8e-b807-635bef3948e7, palette_id: 1e4d66b9-f066-4c33-b0b7-cc10b4810688,
          options: {constraints: {min: {type: minimum}, mid: {type: number, value: 0},
              max: {type: maximum}}, mirror: true, reverse: false, stepped: false}},
        bold: false, italic: false, strikethrough: false, fields: []}]
    x_axis_gridlines: false
    y_axis_gridlines: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    legend_position: left
    point_style: none
    show_value_labels: false
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    y_axes: [{label: '', orientation: bottom, series: [{axisId: ventes_test.ca_ht,
            id: ventes_test.ca_ht, name: CA HT}, {axisId: ventes_test.marge_brute,
            id: ventes_test.marge_brute, name: Marge}, {axisId: ventes_test.qtite,
            id: ventes_test.qtite, name: Qte}], showLabels: false, showValues: false,
        unpinAxis: false, tickDensity: default, tickDensityCustom: 5, type: linear}]
    x_axis_label: Divison
    hide_legend: true
    column_spacing_ratio: 0.4
    defaults_version: 1
    minimum_column_width: 75
    hidden_fields: []
    hidden_points_if_no: []
    show_null_points: true
    interpolation: linear
    groupBars: true
    labelSize: 10pt
    showLegend: true
    up_color: false
    down_color: false
    total_color: false
    map: auto
    map_projection: ''
    quantize_colors: false
    leftAxisLabelVisible: false
    leftAxisLabel: ''
    rightAxisLabelVisible: false
    rightAxisLabel: ''
    smoothedBars: false
    orientation: automatic
    labelPosition: left
    percentType: total
    percentPosition: inline
    valuePosition: right
    labelColorEnabled: false
    labelColor: "#FFF"
    font_size: 12
    truncate_column_names: false
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      Code Article: ventes_test.cd_article
    row: 0
    col: 17
    width: 7
    height: 6
    tab_name: ''
  - title: 'Journée du :'
    name: 'Journée du :'
    model: bureauvallee_prod
    explore: ventes_test
    type: single_value
    fields: [ventes_test.vente_date]
    filters:
      ventes_test.typ_vente: "0"
    sorts: [ventes_test.vente_date desc]
    limit: 500
    column_limit: 50
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: false
    comparison_type: change
    comparison_reverse_colors: false
    show_comparison_label: false
    enable_conditional_formatting: false
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
    custom_color: "#f05eff"
    value_format: "### ### ###"
    comparison_label: Prog CA
    conditional_formatting: [{type: equal to, value: !!null '', background_color: "#3EB0D5",
        font_color: !!null '', color_application: {collection_id: b43731d5-dc87-4a8e-b807-635bef3948e7,
          palette_id: 85de97da-2ded-4dec-9dbd-e6a7d36d5825}, bold: false, italic: false,
        strikethrough: false, fields: !!null ''}]
    defaults_version: 1
    hidden_fields: []
    hidden_points_if_no: []
    series_labels: {}
    show_view_names: true
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      Code Article: ventes_test.cd_article
    row: 3
    col: 0
    width: 4
    height: 3
    tab_name: ''
  - title: CA TOP Articles
    name: CA TOP Articles
    model: bureauvallee_prod
    explore: ventes_test
    type: looker_grid
    fields: [ventes_test.cd_article, article_dwh.l_article_long, ventes_test.ca_ht, ventes_test.evol_ca_ht_n1, ventes_test.marge_brute, ventes_test.qtite, ventes_test.marge_brute_n1, ventes_test.qtite_n1]
    dynamic_fields:
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.ca_ht}"
      label: Taux de Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: taux_marge
      _type_hint: number
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.marge_brute_n1}-1"
      label: Prog Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_marge
      _type_hint: number
    - category: table_calculation
      expression: "${ventes_test.qtite}/${ventes_test.qtite_n1}-1"
      label: Prog QTE
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_qte
      _type_hint: number
    hidden_fields: [ventes_test.marge_brute_n1, ventes_test.qtite_n1]
    filters:
      ventes_test.typ_vente: "0"
    sorts: [ventes_test.ca_ht desc]
    limit: 500
    column_limit: 50
    total: true
    show_view_names: false
    show_row_numbers: false
    transpose: false
    truncate_text: true
    hide_totals: false
    hide_row_totals: false
    size_to_fit: false
    table_theme: editable
    limit_displayed_rows: false
    enable_conditional_formatting: true
    header_text_alignment: center
    header_font_size: '12'
    rows_font_size: '12'
    conditional_formatting_include_totals: true
    conditional_formatting_include_nulls: false
    show_sql_query_menu_options: false
    column_order: [ventes_test.cd_article, article_dwh.l_article_long, ventes_test.ca_ht,
      ventes_test.evol_ca_ht_n1, taux_marge, ventes_test.marge_brute,
      prog_marge, ventes_test.qtite, prog_qte]
    show_totals: true
    show_row_totals: true
    truncate_header: false
    minimum_column_width: 25
    series_labels:
      taux_marge: Taux de Marge
      article_arbo.n2_famille: Famille
      ventes_test.cd_magasin: Code BV
      magasins.nom_tbe: Nom
      ventes_test.evol_ca_ht_n1: Prog CA
      prog_marge: Prog Marge
      prog_qte: Prog QTE
      ventes_test.marge_brute: Marge valeur
      ventes_test.qtite: Qte
    series_column_widths:
      ventes_test.ca_ht: 120
      ventes_test.qtite: 70
      prog_marge: 60
      prog_qte: 50
      ventes_test.evol_ca_ht_n1: 55
      taux_marge: 60
      article_dwh.l_article_long: 330
      ventes_test.marge_brute: 90
      ventes_test.cd_article: 90
    series_cell_visualizations:
      ventes_test.marge_brute:
        is_active: false
      ventes_test.ca_ht:
        is_active: true
    series_text_format:
      ventes_test.ca_ht:
        align: center
      ventes_test.evol_ca_ht_n1:
        align: center
      taux_marge:
        align: center
      prog_marge:
        align: center
      ventes_test.marge_brute:
        align: center
      ventes_test.qtite:
        align: center
      prog_qte:
        align: center
      ventes_test.cd_article:
        bold: true
      article_dwh.l_article_long:
        bold: true
    limit_displayed_rows_values:
      show_hide: hide
      first_last: first
      num_rows: ''
    header_background_color: "#D3D3D3"
    conditional_formatting: [{type: less than, value: 0, background_color: "#ff928c",
        font_color: "#B32F37", color_application: {collection_id: b43731d5-dc87-4a8e-b807-635bef3948e7,
          palette_id: 1e4d66b9-f066-4c33-b0b7-cc10b4810688, options: {constraints: {
              min: {type: minimum}, mid: {type: number, value: 0}, max: {type: maximum}},
            mirror: true, reverse: false, stepped: false}}, bold: false, italic: false,
        strikethrough: false, fields: [prog_marge, prog_qte,
          ventes_test.evol_ca_ht_n1]}]
    series_value_format:
      ventes_test.ca_ht:
        name: eur_0
        decimals: '0'
        format_string: '"€"#,##0'
        label: Euros (0)
        label_prefix: Euros
      ventes_test.marge_brute:
        name: eur_0
        decimals: '0'
        format_string: '"€"#,##0'
        label: Euros (0)
        label_prefix: Euros
    x_axis_gridlines: false
    y_axis_gridlines: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    legend_position: left
    point_style: none
    show_value_labels: false
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    y_axes: [{label: '', orientation: bottom, series: [{axisId: ventes_test.ca_ht,
            id: ventes_test.ca_ht, name: CA HT}, {axisId: ventes_test.marge_brute,
            id: ventes_test.marge_brute, name: Marge}, {axisId: ventes_test.qtite,
            id: ventes_test.qtite, name: Qte}], showLabels: false, showValues: false,
        unpinAxis: false, tickDensity: default, tickDensityCustom: 5, type: linear}]
    x_axis_label: Divison
    hide_legend: true
    column_spacing_ratio: 0.4
    defaults_version: 1
    value_labels: legend
    label_type: labPer
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      N1 Division: article_arbo.n1_division
      N2 Famille: article_arbo.n2_famille
      N3 Ss Famille: article_arbo.n3_sous_famille
      Code Article: ventes_test.cd_article
    row: 21
    col: 11
    width: 13
    height: 12
    tab_name: ''
  - title: CA par Divisions
    name: CA par Divisions
    model: bureauvallee_prod
    explore: ventes_test
    type: looker_grid
    fields: [ventes_test.ca_ht, ventes_test.evol_ca_ht_n1, ventes_test.marge_brute, ventes_test.qtite, article_arbo.n1_division, ventes_test.marge_brute_n1, ventes_test.qtite_n1]
    dynamic_fields:
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.ca_ht}"
      label: Taux de Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: taux_marge
      _type_hint: number
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.marge_brute_n1}-1"
      label: Prog Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_marge
      _type_hint: number
    - category: table_calculation
      expression: "${ventes_test.qtite}/${ventes_test.qtite_n1}-1"
      label: Prog QTE
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_qte
      _type_hint: number
    hidden_fields: [ventes_test.marge_brute_n1, ventes_test.qtite_n1]
    filters:
      ventes_test.typ_vente: "0"
    sorts: [ventes_test.ca_ht desc]
    limit: 500
    column_limit: 50
    total: true
    show_view_names: false
    show_row_numbers: false
    transpose: false
    truncate_text: true
    hide_totals: false
    hide_row_totals: false
    size_to_fit: false
    table_theme: editable
    limit_displayed_rows: false
    enable_conditional_formatting: true
    header_text_alignment: center
    header_font_size: '12'
    rows_font_size: '12'
    conditional_formatting_include_totals: true
    conditional_formatting_include_nulls: false
    show_sql_query_menu_options: false
    column_order: [article_arbo.n1_division, ventes_test.ca_ht, ventes_test.evol_ca_ht_n1,
      taux_marge, ventes_test.marge_brute, prog_marge,
      ventes_test.qtite, prog_qte]
    show_totals: true
    show_row_totals: true
    truncate_header: false
    minimum_column_width: 25
    series_labels:
      taux_marge: Taux de Marge
      article_arbo.n2_famille: Famille
      ventes_test.cd_magasin: Code BV
      magasins.nom_tbe: Nom
      ventes_test.evol_ca_ht_n1: Prog CA
      prog_marge: Prog Marge
      prog_qte: Prog QTE
      ventes_test.marge_brute: Marge valeur
      ventes_test.qtite: Qte
    series_column_widths:
      ventes_test.qtite: 70
      prog_marge: 60
      prog_qte: 50
      ventes_test.evol_ca_ht_n1: 60
      taux_marge: 60
      ventes_test.marge_brute: 80
      article_arbo.n1_division: 210
      ventes_test.ca_ht: 105
    series_cell_visualizations:
      ventes_test.marge_brute:
        is_active: false
      ventes_test.ca_ht:
        is_active: true
    series_text_format:
      ventes_test.ca_ht:
        align: center
      ventes_test.evol_ca_ht_n1:
        align: center
      taux_marge:
        align: center
      prog_marge:
        align: center
      ventes_test.marge_brute:
        align: center
      ventes_test.qtite:
        align: center
      prog_qte:
        align: center
      article_arbo.n1_division:
        bold: true
        align: center
    limit_displayed_rows_values:
      show_hide: hide
      first_last: first
      num_rows: ''
    header_background_color: "#D3D3D3"
    conditional_formatting: [{type: less than, value: 0, background_color: "#ff928c",
        font_color: "#B32F37", color_application: {collection_id: b43731d5-dc87-4a8e-b807-635bef3948e7,
          palette_id: 1e4d66b9-f066-4c33-b0b7-cc10b4810688, options: {constraints: {
              min: {type: minimum}, mid: {type: number, value: 0}, max: {type: maximum}},
            mirror: true, reverse: false, stepped: false}}, bold: false, italic: false,
        strikethrough: false, fields: [prog_marge, prog_qte,
          ventes_test.evol_ca_ht_n1]}]
    series_value_format:
      ventes_test.ca_ht:
        name: eur_0
        decimals: '0'
        format_string: '"€"#,##0'
        label: Euros (0)
        label_prefix: Euros
      ventes_test.marge_brute:
        name: eur_0
        decimals: '0'
        format_string: '"€"#,##0'
        label: Euros (0)
        label_prefix: Euros
    x_axis_gridlines: false
    y_axis_gridlines: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    legend_position: left
    point_style: none
    show_value_labels: false
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    y_axes: [{label: '', orientation: bottom, series: [{axisId: ventes_test.ca_ht,
            id: ventes_test.ca_ht, name: CA HT}, {axisId: ventes_test.marge_brute,
            id: ventes_test.marge_brute, name: Marge}, {axisId: ventes_test.qtite,
            id: ventes_test.qtite, name: Qte}], showLabels: false, showValues: false,
        unpinAxis: false, tickDensity: default, tickDensityCustom: 5, type: linear}]
    x_axis_label: Divison
    hide_legend: true
    column_spacing_ratio: 0.4
    defaults_version: 1
    value_labels: legend
    label_type: labPer
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      N1 Division: article_arbo.n1_division
      N2 Famille: article_arbo.n2_famille
      N3 Ss Famille: article_arbo.n3_sous_famille
      Code Article: ventes_test.cd_article
    row: 6
    col: 0
    width: 10
    height: 7
    tab_name: ''
  - title: CA Web Magasins
    name: CA Web Magasins
    model: bureauvallee_prod
    explore: pdt_vente
    type: looker_grid
    fields: [pdt_vente.cd_magasin, pdt_vente.nom, pdt_vente.sum_CA_drive_select_mois,
      pdt_vente.sum_CA_drive_select_mois_N1, pdt_vente.sum_Nb_cde_drive_select_mois,
      pdt_vente.sum_Nb_cde_drive_select_mois_N1]
    sorts: [pdt_vente.sum_CA_drive_select_mois desc 0]
    filters:
      pdt_vente.Type_retrocession: Hors rétrocession
    limit: 500
    column_limit: 50
    dynamic_fields:
    - category: table_calculation
      expression: "${pdt_vente.sum_CA_drive_select_mois}/${pdt_vente.sum_CA_drive_select_mois_N1}-1"
      label: Prog Drive
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_drive
      _type_hint: number
    filter_expression: matches_filter(${pdt_vente.date_filter}, ``) OR matches_filter(${pdt_vente.date_filter_1},
      ``)
    show_view_names: false
    show_row_numbers: false
    transpose: false
    truncate_text: true
    hide_totals: false
    hide_row_totals: false
    size_to_fit: true
    table_theme: white
    limit_displayed_rows: false
    enable_conditional_formatting: false
    header_text_alignment: left
    header_font_size: '12'
    rows_font_size: '12'
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: true
    comparison_type: change
    comparison_reverse_colors: false
    show_comparison_label: false
    custom_color: "#592EC2"
    value_format: '"€"0'
    defaults_version: 1
    hidden_pivots: {}
    hidden_fields: [pdt_vente.sum_CA_drive_select_mois_N1, pdt_vente.sum_Nb_cde_drive_select_mois_N1]
    minimum_column_width: 75
    show_sql_query_menu_options: false
    show_totals: true
    show_row_totals: true
    truncate_header: false
    series_column_widths:
      pdt_vente.cd_magasin: 109
      pdt_vente.sum_Nb_cde_drive_select_mois: 117
    listen:
      Region: pdt_vente.region
      Animateur: pdt_vente.animateur
      Magasin: pdt_vente.nom
      France / International: pdt_vente.Groupe_Region
      Territoire: pdt_vente.pays_vente
      Type: pdt_vente.typ
      Cd Magasin: pdt_vente.cd_magasin
      Période n: pdt_vente.date_filter
      Période n-1 (CA Web): pdt_vente.date_filter_1
    row: 13
    col: 15
    width: 9
    height: 8
    tab_name: ''
  - title: CA N1 N2 N3 hors Service
    name: CA N1 N2 N3 hors Service
    model: bureauvallee_prod
    explore: ventes_test
    type: looker_grid
    fields: [ventes_test.ca_ht, ventes_test.evol_ca_ht_n1, ventes_test.marge_brute, ventes_test.qtite, article_arbo.n1_division, article_arbo.n2_famille, article_arbo.n3_sous_famille, ventes_test.marge_brute_n1, ventes_test.qtite_n1]
    dynamic_fields:
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.ca_ht}"
      label: Taux de Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: taux_marge
      _type_hint: number
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.marge_brute_n1}-1"
      label: Prog Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_marge
      _type_hint: number
    - category: table_calculation
      expression: "${ventes_test.qtite}/${ventes_test.qtite_n1}-1"
      label: Prog QTE
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_qte
      _type_hint: number
    hidden_fields: [ventes_test.marge_brute_n1, ventes_test.qtite_n1]
    filters:
      ventes_test.typ_vente: "0"
      article_arbo.n1_division: "-%SERVICES%"
    sorts: [ventes_test.ca_ht desc]
    limit: 500
    column_limit: 50
    total: true
    show_view_names: false
    show_row_numbers: false
    transpose: false
    truncate_text: true
    hide_totals: false
    hide_row_totals: false
    size_to_fit: false
    table_theme: editable
    limit_displayed_rows: false
    enable_conditional_formatting: true
    header_text_alignment: center
    header_font_size: '12'
    rows_font_size: '12'
    conditional_formatting_include_totals: true
    conditional_formatting_include_nulls: false
    show_sql_query_menu_options: false
    column_order: [article_arbo.n1_division, article_arbo.n2_famille, article_arbo.n3_sous_famille,
      ventes_test.ca_ht, ventes_test.evol_ca_ht_n1, taux_marge,
      ventes_test.marge_brute, prog_marge, ventes_test.qtite,
      prog_qte]
    show_totals: true
    show_row_totals: true
    truncate_header: false
    minimum_column_width: 25
    series_labels:
      taux_marge: Taux de Marge
      article_arbo.n2_famille: Famille
      ventes_test.cd_magasin: Code BV
      magasins.nom_tbe: Nom
      ventes_test.evol_ca_ht_n1: Prog CA
      prog_marge: Prog Marge
      prog_qte: Prog QTE
      ventes_test.marge_brute: Marge valeur
      ventes_test.qtite: Qte
      article_arbo.n3_sous_famille: SS Famille
    series_column_widths:
      ventes_test.ca_ht: 110
      ventes_test.qtite: 55
      prog_marge: 60
      prog_qte: 50
      ventes_test.evol_ca_ht_n1: 55
      taux_marge: 60
      ventes_test.marge_brute: 80
      article_arbo.n3_sous_famille: 180
      article_arbo.n1_division: 180
      article_arbo.n2_famille: 180
    series_cell_visualizations:
      ventes_test.marge_brute:
        is_active: false
      ventes_test.ca_ht:
        is_active: true
    series_text_format:
      ventes_test.ca_ht:
        align: center
      ventes_test.evol_ca_ht_n1:
        align: center
      taux_marge:
        align: center
      prog_marge:
        align: center
      ventes_test.marge_brute:
        align: center
      ventes_test.qtite:
        align: center
      prog_qte:
        align: center
      article_arbo.n1_division:
        bold: true
        align: center
    limit_displayed_rows_values:
      show_hide: hide
      first_last: first
      num_rows: ''
    header_background_color: "#D3D3D3"
    conditional_formatting: [{type: less than, value: 0, background_color: "#ff928c",
        font_color: "#B32F37", color_application: {collection_id: b43731d5-dc87-4a8e-b807-635bef3948e7,
          palette_id: 1e4d66b9-f066-4c33-b0b7-cc10b4810688, options: {constraints: {
              min: {type: minimum}, mid: {type: number, value: 0}, max: {type: maximum}},
            mirror: true, reverse: false, stepped: false}}, bold: false, italic: false,
        strikethrough: false, fields: [prog_marge, prog_qte,
          ventes_test.evol_ca_ht_n1]}]
    series_value_format:
      ventes_test.ca_ht:
        name: eur_0
        decimals: '0'
        format_string: '"€"#,##0'
        label: Euros (0)
        label_prefix: Euros
      ventes_test.marge_brute:
        name: eur_0
        decimals: '0'
        format_string: '"€"#,##0'
        label: Euros (0)
        label_prefix: Euros
    x_axis_gridlines: false
    y_axis_gridlines: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    legend_position: left
    point_style: none
    show_value_labels: false
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    y_axes: [{label: '', orientation: bottom, series: [{axisId: ventes_test.ca_ht,
            id: ventes_test.ca_ht, name: CA HT}, {axisId: ventes_test.marge_brute,
            id: ventes_test.marge_brute, name: Marge}, {axisId: ventes_test.qtite,
            id: ventes_test.qtite, name: Qte}], showLabels: false, showValues: false,
        unpinAxis: false, tickDensity: default, tickDensityCustom: 5, type: linear}]
    x_axis_label: Divison
    hide_legend: true
    column_spacing_ratio: 0.4
    defaults_version: 1
    value_labels: legend
    label_type: labPer
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      N1 Division: article_arbo.n1_division
      N2 Famille: article_arbo.n2_famille
      N3 Ss Famille: article_arbo.n3_sous_famille
      Code Article: ventes_test.cd_article
    row: 6
    col: 10
    width: 14
    height: 7
    tab_name: ''
  - title: Territoire
    name: Territoire
    model: bureauvallee_prod
    explore: ventes_test
    type: looker_grid
    fields: [ventes_test.ca_ht, ventes_test.evol_ca_ht_n1, ventes_test.marge_brute, ventes_test.qtite, magasins.pays, ventes_test.marge_brute_n1, ventes_test.qtite_n1]
    dynamic_fields:
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.ca_ht}"
      label: Taux de Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: taux_marge
      _type_hint: number
    - category: table_calculation
      expression: "${ventes_test.marge_brute}/${ventes_test.marge_brute_n1}-1"
      label: Prog Marge
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_marge
      _type_hint: number
    - category: table_calculation
      expression: "${ventes_test.qtite}/${ventes_test.qtite_n1}-1"
      label: Prog QTE
      value_format:
      value_format_name: percent_2
      _kind_hint: measure
      table_calculation: prog_qte
      _type_hint: number
    hidden_fields: [ventes_test.marge_brute_n1, ventes_test.qtite_n1]
    filters:
      ventes_test.typ_vente: "0"
    sorts: [ventes_test.ca_ht desc]
    limit: 500
    column_limit: 50
    total: true
    show_view_names: false
    show_row_numbers: false
    transpose: false
    truncate_text: true
    hide_totals: false
    hide_row_totals: false
    size_to_fit: false
    table_theme: editable
    limit_displayed_rows: false
    enable_conditional_formatting: true
    header_text_alignment: center
    header_font_size: '12'
    rows_font_size: '12'
    conditional_formatting_include_totals: true
    conditional_formatting_include_nulls: false
    show_sql_query_menu_options: false
    pinned_columns:
      "$$$_row_numbers_$$$": left
    column_order: ["$$$_row_numbers_$$$", ventes_test.cd_magasin, magasins.nom_tbe,
      ventes_test.ca_ht, ventes_test.evol_ca_ht_n1, taux_marge,
      ventes_test.marge_brute, prog_marge, ventes_test.qtite,
      prog_qte]
    show_totals: true
    show_row_totals: false
    truncate_header: false
    minimum_column_width: 25
    series_labels:
      taux_marge: Taux de Marge
      article_arbo.n2_famille: Famille
      ventes_test.cd_magasin: Code BV
      magasins.nom_tbe: Nom
      ventes_test.evol_ca_ht_n1: Prog CA
      prog_marge: Prog Marge
      prog_qte: Prog QTE
      ventes_test.marge_brute: Marge valeur
      ventes_test.qtite: Qte
    series_column_widths:
      ventes_test.ca_ht: 130
      ventes_test.qtite: 70
      prog_marge: 60
      prog_qte: 50
      ventes_test.evol_ca_ht_n1: 55
      taux_marge: 60
      ventes_test.marge_brute: 85
    series_cell_visualizations:
      ventes_test.marge_brute:
        is_active: false
      ventes_test.ca_ht:
        is_active: true
    series_text_format:
      ventes_test.ca_ht:
        align: center
      ventes_test.evol_ca_ht_n1:
        align: center
      taux_marge:
        align: center
      prog_marge:
        align: center
      ventes_test.marge_brute:
        align: center
      ventes_test.qtite:
        align: center
      prog_qte:
        align: center
    limit_displayed_rows_values:
      show_hide: hide
      first_last: first
      num_rows: ''
    header_background_color: "#D3D3D3"
    conditional_formatting: [{type: less than, value: 0, background_color: "#ff928c",
        font_color: "#B32F37", color_application: {collection_id: b43731d5-dc87-4a8e-b807-635bef3948e7,
          palette_id: 1e4d66b9-f066-4c33-b0b7-cc10b4810688, options: {constraints: {
              min: {type: minimum}, mid: {type: number, value: 0}, max: {type: maximum}},
            mirror: true, reverse: false, stepped: false}}, bold: false, italic: false,
        strikethrough: false, fields: [prog_marge, prog_qte,
          ventes_test.evol_ca_ht_n1]}]
    series_value_format:
      ventes_test.ca_ht:
        name: eur_0
        decimals: '0'
        format_string: '"€"#,##0'
        label: Euros (0)
        label_prefix: Euros
      ventes_test.marge_brute:
        name: eur_0
        decimals: '0'
        format_string: '"€"#,##0'
        label: Euros (0)
        label_prefix: Euros
    x_axis_gridlines: false
    y_axis_gridlines: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    legend_position: left
    point_style: none
    show_value_labels: false
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    y_axes: [{label: '', orientation: bottom, series: [{axisId: ventes_test.ca_ht,
            id: ventes_test.ca_ht, name: CA HT}, {axisId: ventes_test.marge_brute,
            id: ventes_test.marge_brute, name: Marge}, {axisId: ventes_test.qtite,
            id: ventes_test.qtite, name: Qte}], showLabels: false, showValues: false,
        unpinAxis: false, tickDensity: default, tickDensityCustom: 5, type: linear}]
    x_axis_label: Divison
    hide_legend: true
    column_spacing_ratio: 0.4
    defaults_version: 1
    value_labels: legend
    label_type: labPer
    listen:
      Region: magasins.region
      Animateur: magasins.animateur
      Magasin: magasins.nom_tbe
      France / International: magasins.groupe_region
      Territoire: magasins.pays
      Type de vente: ventes_test.typ_vente
      Type: magasins.type_tbe
      Cd Magasin: ventes_test.cd_magasin
      Période n: ventes_test.vente_date
      N1 Division: article_arbo.n1_division
      N2 Famille: article_arbo.n2_famille
      N3 Ss Famille: article_arbo.n3_sous_famille
      Code Article: ventes_test.cd_article
    row: 25
    col: 0
    width: 11
    height: 12
    tab_name: ''
  filters:
  - name: N1 Division
    title: N1 Division
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: checkboxes
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: []
    field: article_arbo.n1_division
  - name: N2 Famille
    title: N2 Famille
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: checkboxes
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: [N1 Division]
    field: article_arbo.n2_famille
  - name: N3 Ss Famille
    title: N3 Ss Famille
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: checkboxes
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: [N2 Famille]
    field: article_arbo.n3_sous_famille
  - name: Période n
    title: Période n
    type: field_filter
    default_value: 1 day ago for 1 day
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
      options: []
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: []
    field: ventes_test.vente_date
  - name: Période n-1 (CA Web)
    title: Période n-1 (CA Web)
    type: field_filter
    default_value: 365 day ago for 1 day
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
      options: []
    model: bureauvallee_prod
    explore: pdt_vente
    listens_to_filters: []
    field: pdt_vente.date_filter_1
  - name: Region
    title: Region
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: checkboxes
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: [Animateur, Magasin, France / International, Territoire]
    field: magasins.region
  - name: Animateur
    title: Animateur
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: checkboxes
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: [Magasin, France / International, Territoire, Region]
    field: magasins.animateur
  - name: Magasin
    title: Magasin
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: tag_list
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: [Animateur, France / International, Territoire, Region]
    field: magasins.nom_tbe
  - name: France / International
    title: France / International
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: button_group
      display: inline
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: [Territoire]
    field: magasins.groupe_region
  - name: Territoire
    title: Territoire
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: tag_list
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: [France / International, Region]
    field: magasins.pays
  - name: Type de vente
    title: Type de vente
    type: field_filter
    default_value: '0'
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: []
    field: ventes_test.typ_vente
  - name: Type
    title: Type
    type: field_filter
    default_value: Cyf,Cyi,F,I,S
    allow_multiple_values: true
    required: false
    ui_config:
      type: checkboxes
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: []
    field: magasins.type_tbe
  - name: Cd Magasin
    title: Cd Magasin
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: []
    field: ventes_test.cd_magasin
  - name: Code Article
    title: Code Article
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: tag_list
      display: popover
    model: bureauvallee_prod
    explore: ventes_test
    listens_to_filters: []
    field: ventes_test.cd_article
