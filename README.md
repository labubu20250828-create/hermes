# hermes 三联屏 pipeline（labubu 备用号）

genmini61 失联时的备用。流程与 genmini61/sarahtaylor 两仓一致。

## 铁律
- 源片进 GitHub 处理，完片（成片+封面）只上 gofile。
- 封面必须用专用 cover.py（assets/make_*_cover.py，照 make_pengran_cover.py 模板改标题四项），不用 auto_triptych.py 自带简易封面。
- 封面照片用源片第一帧 t=0；爱心保持模板原尺寸不动。
- 标题中英双语，查 assets/titles-100.md 挑没用过的。已用到 seg18 心弦·The Heartstrings（#17），下一段从 #18 起核对。
- 超分只跑源片（Real-ESRGAN x2），跑完再跑 pipeline；绝不对成片超分。
- 成品 1920x1080、172.5 秒、faststart（moov 在 mdat 前）。
- gofile 链接必须真打开验活，死链换 store 重传；gofile 不是备份。

## 环境（codespace 4 核）
postCreate 自动装：ffmpeg、fonts-noto-cjk、Pillow、numpy，upscale venv（torch cpu、opencv）。
权重缺了重下：upscale/weights/RealESRGAN_x2plus.pth
https://github.com/xinntao/Real-ESRGAN/releases/download/v0.2.1/RealESRGAN_x2plus.pth

## 跑一段
1. 源片放 assets/segN_source.mp4
2. 超分：cd upscale && nohup ~/upscale-venv/bin/python upscale_video.py ../assets/segN_source.mp4 ../assets/segN_source_esrgan2x.mp4 --tile 256 > upscale_segN.log 2>&1 &
3. 封面脚本：照 assets/make_pengran_cover.py 改标题/标语/路径为 make_<拼音>_cover.py
4. pipeline：cd assets && python3 auto_triptych.py segN_source_esrgan2x.mp4 --cover-script make_<拼音>_cover.py --title <中文标题>
5. 成品 segN_source_esrgan2x_final.mp4 + 封面 cover_<拼音>.png 上传 gofile，真打开验活后报告链接/字节/时长。
