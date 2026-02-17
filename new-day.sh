#!/bin/bash
# 每日目标生成脚本
# 用法: ./new-day.sh

DATE=$(date +%Y-%m-%d)
DIR=~/.openclaw/workspace/daily
FILE="$DIR/$DATE.md"

mkdir -p "$DIR"

if [ -f "$FILE" ]; then
    echo "今日目标已存在: $FILE"
    cat "$FILE"
    exit 0
fi

cat > "$FILE" << 'EOF'
# $DATE 每日目标

## 今日目标

- [ ] 

## 状态

**当前自由能**: 

## 今日学习/收获

-

---

*大可 | $DATE*
EOF

sed -i "s/\$DATE/$DATE/g" "$FILE"

echo "已创建今日目标: $FILE"
cat "$FILE"
