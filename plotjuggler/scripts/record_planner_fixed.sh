#!/bin/bash
###############################################################################
# EgoPlanner 规划质量分析 - 修正版
# 录制实际工作的 reference/flatsetpoint 话题
###############################################################################

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  EgoPlanner 规划质量分析录制${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${BLUE}说明:${NC}"
echo -e "  /egoplanner/flat_target 话题未被代码实际发布"
echo -e "  实际发布的是 /reference/flatsetpoint"
echo -e "  两者内容完全相同，只是话题名称不同"
echo ""

# 检查 roscore
if ! pgrep -x "rosmaster" > /dev/null; then
    echo -e "${RED}错误: ROS master 未运行！${NC}"
    echo -e "${YELLOW}请先运行: roscore${NC}"
    exit 1
fi

# 创建输出目录
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
OUTPUT_DIR="$HOME/egoplanner_analysis_$TIMESTAMP"
mkdir -p "$OUTPUT_DIR"

BAG_FILE="$OUTPUT_DIR/egoplanner_analysis_$TIMESTAMP.bag"

echo -e "${GREEN}输出目录: $OUTPUT_DIR${NC}"
echo ""

echo -e "${BLUE}[1/2] 开始录制...${NC}"
echo -e "${YELLOW}按 Ctrl+C 停止录制${NC}"
echo ""
echo -e "${BLUE}录制内容:${NC}"
echo -e "  🎯 规划指令: /reference/flatsetpoint (实际发布的话题)"
echo -e "  📍 实际位置: /mavros/local_position/pose"
echo -e "  📍 实际速度: /mavros/local_position/velocity_local"
echo -e "  📈 轨迹可视化: /egoplanner_trajectory_visualization"
echo -e "  🚧 障碍物: /egoplanner_obstacles_vis"
echo -e "  📝 系统日志: /rosout"
echo ""
echo -e "${GREEN}提示:${NC}"
echo -e "  可以在任何状态下开始录制"
echo -e "  切换到 EGOPLANNER 状态后会自动开始录制相关数据"
echo ""

# 执行录制（使用实际工作的话题）
rosbag record \
    -O "$BAG_FILE" \
    /reference/flatsetpoint \
    /mavros/local_position/pose \
    /mavros/local_position/velocity_local \
    /egoplanner_trajectory_visualization \
    /egoplanner_obstacles_vis \
    /rosout

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}[2/2] 录制完成！${NC}"
echo -e "${GREEN}========================================${NC}"

if [ -f "$BAG_FILE" ]; then
    FILE_SIZE=$(du -h "$BAG_FILE" | cut -f1)
    DURATION=$(rosbag info "$BAG_FILE" | grep "Duration" | tail -1 | awk '{print $2}')

    echo -e "${BLUE}文件信息:${NC}"
    echo -e "  📁 路径: $BAG_FILE"
    echo -e "  📊 大小: $FILE_SIZE"
    echo -e "  ⏱️  时长: $DURATION"
    echo ""

    # 生成 bag 信息
    rosbag info "$BAG_FILE" > "$OUTPUT_DIR/bag_info.txt"

    echo -e "${GREEN}✅ 数据报告: $OUTPUT_DIR/bag_info.txt${NC}"

    # 检查是否录制到规划数据
    if rosbag info "$BAG_FILE" | grep -q "reference/flatsetpoint"; then
        MSG_COUNT=$(rosbag info "$BAG_FILE" | grep "reference/flatsetpoint" | awk '{print $2}')
        echo -e "${GREEN}✅ 规划数据: $MSG_COUNT 条消息${NC}"
    fi
else
    echo -e "${RED}❌ 错误: bag 文件未创建${NC}"
    exit 1
fi

echo ""
echo -e "${BLUE}📊 下一步 - 分析规划质量:${NC}"
echo ""
echo -e "${YELLOW}1. 启动 PlotJuggler:${NC}"
echo -e "   plotjuggler \"$BAG_FILE\""
echo ""
echo -e "${YELLOW}2. 关键分析指标:${NC}"
echo -e "   • 速度平滑度: reference/flatsetpoint.velocity vs velocity_local"
echo -e "   • 位置跟踪误差: reference/flatsetpoint.position - pose.position"
echo -e "   • 加速度连续性: reference/flatsetpoint.acceleration"
echo ""
