# Google Messages 2024-07-08 RC05 — camera numbers read from the artifact

Source: Internet Archive item `com-google-android-apps-messaging-messages-android_20240708_03_rc05-phone_dynami`,
file `Messages.apk`, 147,838,171 bytes,
sha256 `11b0528b9aa1010a71bc05f671866d4b2087353364c08c2e49100fd1a87000bb` (verified).

Reduced artifact: AndroidManifest.xml + resources.arsc + every res XML (3225) + classes2.dex
(the only dex carrying `camera_gallery_screen` / `mini_camera`). Decoded with Apktool 2.11.1.

## Fullscreen camera — res/layout/camera_fragment.xml

| element | value |
|---|---|
| camera preview | CameraTextureView, fills the parent |
| top_scrim | height 112dp, top |
| bottom_scrim | height 200dp, bottom |
| back_close_button | 48dp, top-start, marginTop 4dp, marginStart 4dp, padding 12dp |
| camera_flash_button | 48dp, top-end, marginTop 4dp, marginEnd 4dp, padding 12dp |
| mode_recycler | height 56dp, marginBottom 127dp |
| switch_camera | 48dp, chained end->start of the shutter ring (chainStyle spread), padding 2dp |
| shutter_button_ring | 72dp, marginBottom 26dp, elevation 2dp |
| shutter_button_fill | 62dp, tint #ffcfd7db |
| shutter_button | 72dp, translationZ 3dp |
| video only (not used) | duration pill 72x32dp, video dot 16dp, progress ring 85dp |

`res/layout/mode_item_view.xml`: TextView, height 48dp, paddingStart/End 16dp, margins 4dp,
pill background, `?textAppearanceSubhead2`, white text with an 8dp shadow at #80000000.

## Attach sheet row — res/layout/compose2o_camera_gallery_roll_recycler_view_m2.xml

| element | value |
|---|---|
| container | margins top/bottom 4dp (`camera_gallery_category_vertical_margin`) |
| roll | RecyclerView fills the row, aligned end, clipToPadding false |
| camera tile stub | start|center, wrap_content x fill_parent, marginStart/End 4dp |

`res/layout/compose2o_mini_camera_view.xml`: MiniCameraViewImpl, padding 4dp,
`app:aspectRatio="1.3333"` (4:3 portrait), layout_gravity start|center, height fill_parent.
Background `compose2o_camera_tile_background`: solid `?colorBackgroundDark`, corners
`c2o_content_item_corner_radius` = 4dp, stroke 1dp `?colorOutlineVariant`.
Collapsed camera button 48dp (`mini_camera_button_size`), margin 3dp, padding 14dp.

`res/layout/compose2o_camera_gallery_roll_item_view.xml`: item margin 4dp
(`category_content_item_margin`), radius 4dp (`c2o_content_item_corner_radius`), centerCrop.

## Not recoverable from the artifact (substitute with our own values)

- theme attribute colours (`?colorBackgroundDark`, `?colorOutlineVariant`, `?colorOnSurfaceVariant`)
- collapsed/expanded sizes measured at runtime
- the class owning the drag gesture (CarouselRecyclerView / ViewPager2 behaviour only)
- carousel span count and item spacing
