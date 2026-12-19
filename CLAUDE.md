# CMLKrusher

CamelCrusher 風の Max for Live オーディオエフェクト（Ableton Live 用）。無料で配る。
DSP は camelcrusher-rebuilt の `src/core/ModernProcessor.cpp`（元のプラグインの静的解析をもとに書き直したもの）を gen~ の GenExpr に移したもの。歪みだけでなく、フィルタ、コンプ、Phat、Mix、Volume まで全部を再現している。

## 守ること

- 名前に「Camel」を入れない。説明文で「CamelCrusher 風」と書くのはよい。README と配布ページには「非公式で、Apple / Camel Audio とは関係ない」という一文を必ず入れる。
- 元のプラグインの UI 画像は使わない。UI は Live の標準オブジェクト（`live.dial` など）で組む。
- 他人の M4L デバイス（LiveCrusher、injaz など）のコードや係数表を入れない。DSP は camelcrusher-rebuilt の式から自分で書く。
- DSP を変えるときは、camelcrusher-rebuilt の `ModernProcessor.cpp` と食い違わないようにする。意図して変えるときは、その違いを README に書く。

## 作業の流れ

- DSP の元は `dsp/cmlkrusher.genexpr`。編集したら `python3 tools/build_gendsp.py` で `device/cmlkrusher.gendsp` を作り直す（`.gendsp` を直接編集しない）。
- 確認：`python3 tests/compare_reference.py`
  - GenExpr を Python に変換して動かし（`tests/genexpr_py.py`）、camelcrusher-rebuilt の C++ と同じ入力で比べる。差が 5e-4 以下なら合格（C++ は float、gen~ は double なので、ぴったりは一致しない）。
  - 隣に camelcrusher-rebuilt があり、`build/libcamelcrusher_core.a` までビルドされている必要がある（場所は `CAMELCRUSHER_REBUILT_DIR` で変えられる）。
  - `genexpr_py.py` が分かるのは、このファイルで使っている GenExpr の書き方だけ。新しい書き方や gen の演算子を使ったら、そちらも直す。
- つまみのスムージングは元と同じ 10 ms の直線（Cutoff、Res、Amount、Dry/Wet、Volume）。64 サンプルの区切りの最初に、区切りの長さだけ進め、区切りの終わりの値を使う。その部がオフの間は進めない。Mech と Tube はスムージングしない（元でも、普通のバッファの長さでは一度に変わるため）。rebuilt の `CrusherParameterRamp` と同じ動き。
- GenExpr の注意：
  - `mix`、`step`、`scale` など、gen の演算子と同じ名前を変数や Param に使わない。
  - 状態（History）は先頭でローカル変数に読み、最後に書き戻す。History への書き込みがいつ見えるかに頼らない。
- Max 8 でも動く部品だけを使う（`jsui`、`filtergraph~` など。Max 9 で増えた `v8ui` は使わない）。Live 12.2 より前（同梱の Max が 8）の人にも届けるため。
- デバイスの中身（UI、配線、`plugin~` → `gen~` → `plugout~`）は `python3 tools/build_device_patch.py` で `device/CMLKrusher-patch.maxpat` に書き出す。
  - Max の編集画面で開いて全部コピーし、`device/CMLKrusher.amxd` の中身と入れ替えて保存する。`.amxd` は独自のバイナリ形式なので、直接は作らない。
  - Live に見せるのはプレゼンテーション表示（つまみとボタンだけ）。貼り付けではパッチャーの設定は移らないので、デバイスの Patcher Inspector で「Open in Presentation」を一度オンにしておく。
  - コピーも、デバイス側での削除と貼り付けも、パッチ表示（編集画面、⌥⌘E で切り替え）で行う。プレゼンテーション表示で ⌘A を押すと、つまみとボタンしか選ばれない。配線や `gen~` が抜け落ちるか、削除しきれずに残る。maxpat をパッチ表示で開くようにしているのはこのため。
- 表示（Dist と Comp のカーブ、フィルタの周波数特性）は `jsui` で描く。スクリプトは `python3 tools/build_display.py` で `device/cmlkrusher_display.js` に書き出す（直接編集しない）。
  - カーブの式は `dsp/cmlkrusher.genexpr` の関数（`mech_shape`、`tube_shape`、`lowpass_coeffs`、`comp_curve_gain` など）を JavaScript に変換して使う。描画のコードは `ui/display.js` に手で書く。Max 8 の `jsui` で動くよう ES5 で書く（`let`、`const`、アロー関数を使わない）。
  - 確認：`python3 tests/compare_display.py`。表示のカーブを Node で計算し、GenExpr の DSP に一定の入力やサイン波を通した結果と比べる（Node が要る）。
  - DSP の関数を変えたら、`build_gendsp.py` と `build_display.py` の両方を実行する。
  - `.gendsp` と `.js` は、デバイスと同じ `device/` フォルダから読み込まれる。配るものは「Freeze Device」で `.amxd` に埋め込む（`cmlkrusher_random.js` も同じ。下の「リリース」）。
- 工場出荷プリセット（元の 20 個）は `presets/factory.json` に置き、デバイスの Preset メニューに入れている。
  - `factory.json` は `python3 tools/import_factory_presets.py` で、camelcrusher-rebuilt の `src/core/DefaultLegacyFactoryBank.cpp` から作る（手で編集しない）。
  - メニューで選ぶと、各つまみとボタンに値を送る（手で回したのと同じ）。メニュー自体は Live から隠している（保存も自動化もしない）。Set を開いたときに、保存したつまみの値をプリセットで上書きしないため。
  - プリセットは元の MasterOn も含む（20 個すべてオン）。
- Random ボタンは元の `CamelCrusher::randomize` と同じ動きにしている（解析の記録は `camelcrusher-rebuilt/camelcrusher-re/notes.md` の「Random ボタン」）。
  - オンになっている部だけを変える。Dist：Mech と Tube（平均 0 の正規分布を 0〜1 に切り詰める。標準偏差は 0.6 と 1）。Filter：Cutoff と Res（一様）。Comp：Amount（一様）と Phat（半々）。スイッチ、Master、Volume、Dry/Wet は変えない。
  - スクリプトは `device/cmlkrusher_random.js`（手で書く。ES5）。プリセットと同じく、つまみとボタンに値を送る。押すと Preset メニューは「—」に戻る。
  - 確認：`python3 tests/check_random.py`（Node が要る）。
  - camelcrusher-rebuilt の Randomize は全パラメータを変える別物なので、そちらに合わせない。
- Master ボタンは元の MasterOn と同じで、オフにすると全部を素通しにする（状態も止まる）。Live のデバイスのオン／オフと働きは同じだが、CamelCrusher の使い勝手に合わせて置いている。
- レイアウト（プレゼンテーションでの位置と大きさ）は、`build_device_patch.py` の `CONTROLS`、`DISPLAYS`、`PRESET_MENU_RECT`、`RANDOM_BUTTON_RECT` に書く。デバイスの編集画面で手で動かしたら、保存した `.amxd` の中身（JSON）から位置を読んで、ここに書き戻す。書き戻さないと、次に貼り直したとき元に戻る。
- リリース（配布）：
  - Freeze したデバイスを `dist/CMLKrusher-<バージョン>.amxd` に置き、コミットする。`dist/` には 1 つだけ置く（新しい版を入れたら古い方は消す）。ファイル名がリリースのバージョンになる。
  - 作り方：`device/CMLKrusher.amxd` を Live で開き、編集画面で Freeze → Save As で `dist/` に保存する。⌘S で `device/CMLKrusher.amxd` を上書きしない（Freeze した版になり、`.gendsp` や `.js` を作り直しても反映されなくなる）。
  - 確認：`python3 tools/check_release.py`。中の `.gendsp` と 2 つの `.js` が `device/` のものと同じか、パッチが `device/CMLKrusher.amxd` と同じかを確かめる。違えば、Freeze し直す。
  - `main` に push すると、`.github/workflows/release.yml` が同じ確認をして、`.amxd` をそのまま GitHub Release（タグ `v<バージョン>`）に添付する。出したことのあるバージョンなら何もしない。
  - `device/` の `.gendsp`、`.js`、`.amxd` を変えたら、次のリリースの前に Freeze し直す（しないと確認で止まる）。
