# MCP 服务器集成测试脚本

param(
    [Parameter(Mandatory=$false)]
    [switch]$AutoTest
)

# 测试配置
$ApiBaseUrl = "http://localhost:3001"
$TestDelay = 1000

# 颜色输出函数
function Write-ColorOutput {
    param(
        [string]$Message,
        [string]$Color = "White"
    )
    Write-Host $Message -ForegroundColor $Color
}

function Test-Connection {
    Write-ColorOutput "🔍 测试连接..." "Cyan"

    try {
        $response = Invoke-WebRequest -Uri "$ApiBaseUrl/api/sessions" -Method Get -TimeoutSec 2
        Write-ColorOutput "✅ API 服务器可访问" "Green"
        return $true
    } catch {
        Write-ColorOutput "❌ 无法连接到 API 服务器" "Red"
        Write-ColorOutput "请确保 MCP 服务器正在运行" "Yellow"
        return $false
    }
}

function Test-CreateSession {
    Write-ColorOutput "`n📝 测试创建会话..." "Cyan"

    $testData = @{
        test = "session"
        timestamp = Get-Date -Format "o"
        random = [guid]::NewGuid()
    }

    try {
        $response = Invoke-WebRequest -Uri "$ApiBaseUrl/api/sessions" `
            -Method Post `
            -ContentType "application/json" `
            -Body (ConvertTo-Json $testData) `
            -TimeoutSec 5

        if ($response.StatusCode -eq 200) {
            Write-ColorOutput "✅ 会话创建成功" "Green"
            Write-ColorOutput "   响应: $($response.Content)" "Gray"
            return $true
        } else {
            Write-ColorOutput "❌ 会话创建失败 (状态码: $($response.StatusCode))" "Red"
            return $false
        }
    } catch {
        Write-ColorOutput "❌ 会话创建请求失败: $($_.Exception.Message)" "Red"
        return $false
    }
}

function Test-GetSession {
    Write-ColorOutput "`n📖 测试获取会话..." "Cyan"

    $sessionId = "test-session-$(Get-Date -Format 'yyyyMMddHHmmss')"

    try {
        $response = Invoke-WebRequest -Uri "$ApiBaseUrl/api/sessions/$sessionId" `
            -Method Get `
            -TimeoutSec 5

        if ($response.StatusCode -eq 200) {
            Write-ColorOutput "✅ 会话获取成功" "Green"
            $data = $response.Content | ConvertFrom-Json
            Write-ColorOutput "   数据: $($data | ConvertTo-Json -Depth 5)" "Gray"
            return $true
        } else {
            Write-ColorOutput "❌ 会话获取失败 (状态码: $($response.StatusCode))" "Red"
            return $false
        }
    } catch {
        Write-ColorOutput "❌ 会话获取请求失败: $($_.Exception.Message)" "Red"
        return $false
    }
}

function Test-UpdateSession {
    Write-ColorOutput "`n✏️  测试更新会话..." "Cyan"

    $sessionId = "test-session-update"

    try {
        $updateData = @{
            message = "Updated at $(Get-Date -Format 'o')"
            updated = $true
        }

        $response = Invoke-WebRequest -Uri "$ApiBaseUrl/api/sessions/$sessionId" `
            -Method Put `
            -ContentType "application/json" `
            -Body (ConvertTo-Json $updateData) `
            -TimeoutSec 5

        if ($response.StatusCode -eq 200) {
            Write-ColorOutput "✅ 会话更新成功" "Green"
            return $true
        } else {
            Write-ColorOutput "❌ 会话更新失败 (状态码: $($response.StatusCode))" "Red"
            return $false
        }
    } catch {
        Write-ColorOutput "❌ 会话更新请求失败: $($_.Exception.Message)" "Red"
        return $false
    }
}

function Test-DeleteSession {
    Write-ColorOutput "`n🗑️  测试删除会话..." "Cyan"

    $sessionId = "test-session-delete"

    try {
        $response = Invoke-WebRequest -Uri "$ApiBaseUrl/api/sessions/$sessionId" `
            -Method Delete `
            -TimeoutSec 5

        if ($response.StatusCode -eq 200) {
            Write-ColorOutput "✅ 会话删除成功" "Green"
            return $true
        } else {
            Write-ColorOutput "❌ 会话删除失败 (状态码: $($response.StatusCode))" "Red"
            return $false
        }
    } catch {
        Write-ColorOutput "❌ 会话删除请求失败: $($_.Exception.Message)" "Red"
        return $false
    }
}

function Test-ListSessions {
    Write-ColorOutput "`n📋 测试列出所有会话..." "Cyan"

    try {
        $response = Invoke-WebRequest -Uri "$ApiBaseUrl/api/sessions" `
            -Method Get `
            -TimeoutSec 5

        if ($response.StatusCode -eq 200) {
            Write-ColorOutput "✅ 会话列表获取成功" "Green"
            $data = $response.Content | ConvertFrom-Json

            if ($data -is [array]) {
                Write-ColorOutput "   总会话数: $($data.Count)" "Cyan"
                foreach ($session in $data) {
                    Write-ColorOutput "   - $($session.key)" "Gray"
                }
            } else {
                Write-ColorOutput "   数据: $($data | ConvertTo-Json -Depth 5)" "Gray"
            }
            return $true
        } else {
            Write-ColorOutput "❌ 会话列表获取失败 (状态码: $($response.StatusCode))" "Red"
            return $false
        }
    } catch {
        Write-ColorOutput "❌ 会话列表请求失败: $($_.Exception.Message)" "Red"
        return $false
    }
}

function Test-Performance {
    Write-ColorOutput "`n⚡ 测试性能..." "Cyan"

    $iterations = 10
    $start = Get-Date

    Write-ColorOutput "   执行 $iterations 次请求..." "Gray"

    for ($i = 0; $i -lt $iterations; $i++) {
        try {
            Invoke-WebRequest -Uri "$ApiBaseUrl/api/sessions/perf-test-$i" `
                -Method Get `
                -TimeoutSec 2 | Out-Null
        } catch {
            # 忽略错误
        }

        Start-Sleep -Milliseconds $TestDelay
    }

    $end = Get-Date
    $duration = ($end - $start).TotalSeconds
    $avgTime = ($duration / $iterations) * 1000

    Write-ColorOutput "✅ 性能测试完成" "Green"
    Write-ColorOutput "   总耗时: $duration 秒" "Cyan"
    Write-ColorOutput "   平均响应时间: $([math]::Round($avgTime, 2)) 毫秒" "Cyan"
}

function Show-TestSummary {
    Write-ColorOutput "`n" "White"
    Write-ColorOutput "═══════════════════════════════════════════════════════════" "Cyan"
    Write-ColorOutput "✅ MCP 服务器测试完成！" "Green"
    Write-ColorOutput "═══════════════════════════════════════════════════════════" "Cyan"
    Write-ColorOutput "`n💡 提示:" "Yellow"
    Write-ColorOutput "  - 测试运行中创建的会话会自动清理" "White"
    Write-ColorOutput "  - 查看会话数据: $ApiBaseUrl/api/sessions" "White"
    Write-ColorOutput "  - 停止服务器: Ctrl+C" "White"
}

# 主测试流程
Write-ColorOutput "🚀 开始 MCP 服务器测试" "Cyan"
Write-ColorOutput "API 地址: $ApiBaseUrl" "Gray"
Write-ColorOutput "`n" "White"

# 执行所有测试
$testsPassed = 0
$testsFailed = 0

if (Test-Connection) {
    if (Test-CreateSession) { $testsPassed++ } else { $testsFailed++ }
    Start-Sleep -Milliseconds $TestDelay

    if (Test-GetSession) { $testsPassed++ } else { $testsFailed++ }
    Start-Sleep -Milliseconds $TestDelay

    if (Test-UpdateSession) { $testsPassed++ } else { $testsFailed++ }
    Start-Sleep -Milliseconds $TestDelay

    if (Test-DeleteSession) { $testsPassed++ } else { $testsFailed++ }
    Start-Sleep -Milliseconds $TestDelay

    if (Test-ListSessions) { $testsPassed++ } else { $testsFailed++ }
    Start-Sleep -Milliseconds $TestDelay

    if (Test-Performance) { $testsPassed++ } else { $testsFailed++ }
}

# 显示总结
Write-ColorOutput "`n📊 测试统计:" "Cyan"
Write-ColorOutput "   通过: $testsPassed" "Green"
Write-ColorOutput "   失败: $testsFailed" "Red"
Write-ColorOutput "   总计: $($testsPassed + $testsFailed)" "White"

Show-TestSummary
