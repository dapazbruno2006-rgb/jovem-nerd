# Baixa as imagens usadas nas páginas NerdCast, NerdCast RPG e Séries, TV e Streaming.
# Rode na PASTA DO PROJETO (jovem-nerd), no PowerShell:
#   powershell -ExecutionPolicy Bypass -File .\baixar-imagens.ps1
# As imagens vão para a pasta img\ e as que já existem são ignoradas.

$destino = "img"
New-Item -ItemType Directory -Force -Path $destino | Out-Null

$urls = @(
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/nc1057_visionquest__iobe290-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/nc1056_cara_de_barro__2omu0yw-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/nc1055_evidencia_cientifica__f2101q-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/10/nc1054_sem_pauta_35__w090f7x10-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/10/nc1053_doutrina_monroe_1__0xpz15oe-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/10/ncextra_vision__r522a44-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/10/widow_wood_ep_3_copiar_1__livfh3k26-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/10/nc1051_lanternas__0eaocf9p-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/10/nc1050_especial_1050_nerdcasts__11mox6-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/09/nc1049_nerdcon__i9tn061l-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/09/nc1048_widows_bay__819zs6xe-scaled.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/09/ncextra_mobland__tz3ly8-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/09/nc1047_emmy_2026__4bog1j-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/228_giga__zl961116t-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/nc_exe95_licensiamento__192nyj-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/10/226_giga__ev6k2137-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/10/thumbnail_yt_jnec_54__k28iz9.png",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/09/thumbnail_yt_jnec_49_1__yl114bcf.png",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/09/thumbnail_yt_jnec_48__2j04e0nm.png",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/06/nc_site_copiar_sangue_antes_do_amanhecer_copiar__uo0243t-scaled.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2025/12/widow_wood_site_3025x1362px_full__1nz1x2vuf-scaled.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2025/02/nc966_rpg_ghanor_8__u070ehq-scaled.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2025/01/nc966_rpg_ghanor_7__bfkt420-scaled.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2023/12/nc914_rpg_ghanor_6__ljmfun1s-scaled.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2025/03/nerdcast_rpg_ghanor__2z0078rlp__y0g6rx931.png",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2025/03/nerdcast_rpg_cyberpunk__3n5urfk__m39tzk0j7.png",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2025/03/nerdcast_rpg_cthulhu__b5g675xv__k211x05p2.png",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/08/capa_nerdcast_rpg_western__x7m592.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/bfo26_ted4_wdb1_affiliate_asset_1024x768_br_pt__chw2jpx.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/07/vingadores_doomsday_trailer_marvel__2j11470v.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/08/a_casa_do_dragao_benjamin_ainsworth__20jrxnpu8.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/07/o_senhor_das_moscas_apple_cover_divulacao__r2n001qb.png",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/07/o_cavaleiro_dos_sete_reinos_emmy_2026__6v036a0gw.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2023/05/michelle_yeoh_maes_porradeiras__200n35.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2025/11/star_wars_lista_filmes_series_vem_ai__7wa65p70b.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/04/a_casa_do_dragao_terceira_temporada_data_estreia__5g6m362.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/04/demolidor_renascido_spoiler_luke_cage_punho_de_ferro__oy480l21.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/04/o_justiceiro_especial_marvel_disney_mcu__euyctrw.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/04/demolidor_renascido_spoiler_vanessa_morre__8322868.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/04/the_boys_temporada_final_tudo_sobre__chn04pi72.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/04/one_piece_terceira_temporada_2027__2x4wys5.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2023/02/vitrine_filme_de_terror_mais_assustador_do_mundo_nerdbunker__2h0c26.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2023/12/the_game_awards_todos_vencedores_jogo_do_ano_goty_vv__nis8jw4c.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2023/04/vitrine_melhor_app_de_filmes_e_series_gratis_nerdbunker__4002800ck.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2021/02/filmes_fim_do_mundo__r58mo6x2a.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/nc1058_bonequeiros__u226ro-scaled.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/vitrine_s17e46_hv2__m51lv11wq.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/thumbnail_yt_jnec_59__mkvh947s.png",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/vitrine_s17e45_h2__10ow1a813.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/1920x1080__v13f02kno.png",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/19_11_thumb_sobrevivemos_gta6_v2__tmnh7vb1.png",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/01_slide_desk_pn01__o6s70b.jpg",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/https___hypebeastcom_image_2026_07_13_marvel_studios_concept_art_first_look_avengers_doomsday_robert_downey_jr_01a__o63247y.avif",
    "https://uploads-mgc-prd.jovemnerd.com.br/wp-content/uploads/2026/11/valor_mortis__hfx2yjv1l.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2023/11/one_piece_guia_sagas_arcos_explicados__gwq44njp.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2023/02/oscar_indicacoes_brasileiras__96hxt3.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2026/04/superman_segredos_detalhes_filme__88u5pz__n5p07h0jf.jpg",
    "https://uploads.jovemnerd.com.br/wp-content/uploads/2025/10/vingadores_lancamentos_2026__r3p6bk1c.jpg"
)

foreach ($u in $urls) {
    $nome = [System.IO.Path]::GetFileName(([System.Uri]$u).AbsolutePath)
    $arquivo = Join-Path $destino $nome
    if (Test-Path $arquivo) {
        Write-Host "ja existe: $nome"
        continue
    }
    try {
        Invoke-WebRequest -Uri $u -OutFile $arquivo -UserAgent "Mozilla/5.0"
        Write-Host "baixado:   $nome"
    } catch {
        Write-Host "FALHOU:    $nome  ($u)"
    }
}
