# 不正经音乐

中西音乐听学播放器：一边听西方古典与中国民乐，一边了解作曲家、乐器与背景知识，西方古典与中国民乐平等呈现。

## 开发者

**月亮维修工** —— 一个喜欢音乐的人

- 「我的」页头像下方署名：开发者：月亮维修工 · 一个喜欢音乐的人
- 「我的 → 开发者」页：名字、自我介绍、为什么做这个 App、想说的话

## 目录结构

```
buzhengjing-music/
├── ios/                        # iOS App（SwiftUI, iOS 17+）
│   ├── project.yml             # XcodeGen 工程定义（展示名「不正经音乐」）
│   └── MusicPlayer/
│       ├── App.swift           # 入口、TabView、迷你播放条
│       ├── Models/              # Codable 数据模型
│       ├── Services/Store.swift # 数据加载、播放队列、收藏与历史
│       └── Views/              # 首页 / 分类 / 专区 / 播放 / 知识 / 作曲家 / 乐器 / 歌单 / 学习 / 收藏 / 历史 / 我的
├── server/                     # 后端 API（FastAPI + SQLite）
│   ├── app/
│   │   ├── main.py             # 路由与 CRUD
│   │   ├── db.py              # 连接与建表
│   │   ├── seed.py             # 种子数据（12 首示范曲目）
│   │   └── models.py           # Pydantic 入参模型
│   └── run.py
├── admin/                      # 后台内容管理 Web（曲目 / 作曲家 / 乐器 / 歌单 / 知识 / 审计）
└── codemagic.yaml              # Codemagic 云端 Mac 编译未签名 IPA
```

## 本地开发

### 1. 启动后端

```bash
cd server
python -m pip install -r requirements.txt
python run.py
```

- API：http://127.0.0.1:8000/api
- 后台管理：http://127.0.0.1:8000/admin
- 首次启动自动建库并写入种子数据，数据库位于 `server/app/data/music.db`（不入库）。

### 2. 运行 iOS App

需要 macOS + Xcode，或使用 Codemagic 云端 Mac 编译。

```bash
cd ios
brew install xcodegen
xcodegen generate
# 用 Xcode 打开 MusicPlayer.xcodeproj，选择模拟器运行
```

> 模拟器访问后端用 `127.0.0.1:8000`；真机需在 `Services/Store.swift` 把 `baseURL` 改为局域网 IP（如 `http://192.168.x.x:8000`），并确认后端与手机在同一网络。

## 出包流程

`codemagic.yaml` 在 Codemagic 云端 Mac mini M2 上构建（关联本仓库、选 `ios-unsigned` 工作流，push 到 `main` 自动触发或手动发起）：

1. 安装 XcodeGen 并生成工程；
2. `xcodebuild archive` 以 `CODE_SIGNING_ALLOWED=NO` 编译；
3. 打包为未签名 IPA，作为构建产物下载。

下载产物中的 `MusicPlayer-unsigned.ipa`，用自己的开发者证书 / 描述文件重签后安装（Sideloadly、爱思助手或 Xcode 设备安装均可）。签名由使用方完成；免费账号签名有效期 7 天，付费开发者账号一年。

## 内容与版权待办

- [ ] 收集公有领域 / 可免费使用录音，逐首核实授权状态并填写音源、授权类型、是否商用、署名要求与证明文件。
- [ ] 未完成版权审核的曲目状态保持「待版权审核」，不对普通用户可见；支持下架、替换与争议标记。
- [ ] 补齐曲目封面、作曲家肖像、乐器图片素材并保留来源记录。
- [ ] 接入真实音频播放：AVAudioPlayer 播放、队列上下文、断点续播、后台播放与锁屏控制。
- [ ] 收藏 / 历史 / 学习记录本地持久化（当前为内存态），后续再接账号同步。
- [ ] 后台补齐知识文章种子；乐器页按乐器 ID 关联曲目（当前用名称匹配，需修正）。
- [ ] 后端部署到可访问环境，替换本机 SQLite 为生产数据库。

## 示范数据说明

仓库内 12 首曲目、作曲家、乐器与歌单均为原型占位，用于演示界面与交互，不代表已取得录音授权；正式上线前必须补齐音源与授权记录。
