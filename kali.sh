clear
echo -e "\033[1;36m"
echo "========================================"
echo "          Kali  安装脚本"
echo "           作者：灵风"
echo "         QQ:3925525187"
echo "========================================"
echo -e "\033[0m"


echo -e "\033[1;33m◆ 脚本功能说明：\033[0m"
echo "1. 自动安装Kali 到Termux"
echo "2. 包含依赖检查和网络验证"
echo "3. 提供中文交互提示"
echo -e "\n\033[1;31m◆ 注意事项：\033[0m"
echo "- 需要至少2GB可用存储空间"
echo "- 全程保持网络稳定（建议使用VPN）"
echo "- 最后一个阶段可以不用vpn"
echo "- 安装时长由网络决定"
echo "- 请把脚本放到termux目录下再来执行"
echo "----------------------------------------"


RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
NC='\033[0m' 

read -p "按回车键开始安装 (Ctrl+C取消) " -n 1 -r


echo -e "\n${BLUE}[1/5]${NC} ${GREEN}正在请求存储权限...${NC}"
termux-setup-storage
sleep 2


echo -e "${BLUE}[2/5]${NC} ${GREEN}正在安装wget工具...${NC}"
pkg install wget -y
sleep 1

echo -e "\n${BLUE}[3/5]${NC} ${YELLOW}即将下载NetHunter安装脚本${NC}"
echo -e "${RED}⚠️ 重要提示：此步骤需要稳定网络连接！${NC}"
echo -e "${YELLOW}如果遇到以下情况：${NC}"
echo "• 下载速度极慢"
echo "• 出现连接超时错误"
echo "• 反复下载失败"
echo -e "\n${GREEN}请尝试：${NC}"
echo "1. 切换更快的WiFi网络"
echo "2. 启用VPN/代理 (推荐)"
echo "3. 手动下载替代"
echo -e "\n${RED}注意：中断下载可能导致安装失败！${NC}"
read -p "确认已准备好网络？(按回车继续) " -n 1 -r

echo -e "\n${GREEN}开始下载安装脚本...${NC}"
wget --show-progress -O install-nethunter-termux https://offs.ec/2MceZWr || {
    echo -e "\n${RED}❌ 下载失败！可能原因：${NC}"
    echo "1. 网络连接被阻断"
    echo "2. 资源地址已变更"
    echo -e "\n${YELLOW}🛠️ 解决方案：${NC}"
    echo "• 尝试手动执行:"
    echo "  wget -O install-nethunter-termux https://offs.ec/2MceZWr"
    echo "• 或使用代理："
    echo "  export https_proxy=http://127.0.0.1:8080"
    exit 1
}

echo -e "\n${BLUE}[4/5]${NC} ${GREEN}添加执行权限...${NC}"
chmod +x install-nethunter-termux
sleep 1
echo -e "\n${BLUE}[5/5]${NC} ${GREEN}启动安装程序${NC}"
echo -e "${YELLOW}▷ 接下来请按照屏幕提示操作${NC}"
echo -e "${YELLOW}▷ 可能需要较长时间，请保持设备亮屏...${NC}"
echo -e "\n${BLUE}💡 小技巧：${NC}"
echo "在Termux中长按屏幕选择『保持唤醒』"
echo "----------------------------------------"
./install-nethunter-termux

echo -e "\n${GREEN}✅ 操作已完成！${NC}"
echo -e "${BLUE}后续建议：建议您合法使用${NC}"
echo "1. 运行 'nh -r' 命令启动kali"
echo "2. 如需更新：再次运行本脚本"
echo -e "\n${YELLOW}感谢使用灵风的脚本！${NC}"
echo "遇到问题请提交到：3925525187"
echo "3925525187"
