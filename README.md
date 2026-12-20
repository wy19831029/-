# -
笑傲江湖网络版

## 12.18 笑傲江湖服务端基线

本仓库为 12.18 笑傲江湖（XiaoAoServer）服务端**运行包基线**（20 个文件），用于本地单机/联调，不含源码与构建脚本。

### 包含文件

- 服务端程序：`XiaoAoServer.exe`、`XiaoAoServer.exe.config`
- 依赖 DLL：`MySqlConnector.dll`、`Microsoft.Bcl.AsyncInterfaces.dll`、`Microsoft.Extensions.DependencyInjection.Abstractions.dll`、`Microsoft.Extensions.Logging.Abstractions.dll`、`System.Buffers.dll`、`System.Diagnostics.DiagnosticSource.dll`、`System.Memory.dll`、`System.Numerics.Vectors.dll`、`System.Runtime.CompilerServices.Unsafe.dll`、`System.Threading.Tasks.Extensions.dll`
- 配置：`server.config`、`database.config`、`regions.config`
- 数据：`player289.bin`、`scene_region3.dat`
- 启动/辅助脚本：`启动服务端.bat`、`还原客户端配置.bat`、`build.bat`

### 启动方式

1. 确认已安装 Windows + .NET Framework 4.8，并启动 MariaDB（默认端口 3307）。
2. 按本地环境填写 `database.config` 的 `User ID` / `Password`（仓库内为脱敏占位符）。
3. 运行 `启动服务端.bat`：其内部调用 `scripts\start.ps1`。该脚本及 `scripts\` 目录**未随包提供**，缺失时可直接双击运行 `XiaoAoServer.exe`。
4. `还原客户端配置.bat` 依赖 `scripts\restore-client.ps1`，同样未随包提供。

### 当前配置改动（相对原始基线）

- `reply_8164=0`：关闭对客户端 8164 属性查询的应答（原为回 8165），用于隔离 289 闪退变量。
- `player_pos` 去重：原文件存在两个 `player_pos`。已将区域 56 的 `1164,-3741,75` 注释保留（`#player_pos=1164,-3741,75  # 区域 56 用；当前 region_id=3 由下方华山派初始坐标生效`），生效值仅保留华山派初始坐标 `player_pos=-2099,-3708,0`。

### 已知问题与状态

以下四个已知问题在基线中仍存在，状态均为**未修复、未实机验证**（本基线仅做配置与静态检查，未抓包、未连库）：

| 问题 | 状态 |
|---|---|
| 包裹/大麻袋容器与物品抓放 | 已知问题，未修复，待实机验证 |
| 角色面板属性与防御/血量/内力四色关联 | 已知问题，未修复，待实机验证 |
| NPC 任务触发与发放 | 已知问题，未修复，待实机验证 |
| 战斗系统 | 已知问题，未修复，待实机验证 |

### 运行前置与限制

- 运行环境：**Windows + .NET Framework 4.8**。
- 数据库：**MariaDB，端口 3307**，库名 `xo_game`（见 `database.config`）。
- `database.config` 已脱敏（`User ID=<DB_USER>`、`Password=<DB_PASSWORD>`），使用前须填入本地凭据。
- 包内**不含 `src/`、`lib/`、`scripts/`**，无法直接用 `build.bat` 构建（该脚本依赖源码与依赖目录）。
- 本基线**未做抓包，也未做实机运行验证**；相关结论基于配置文件与静态分析。
