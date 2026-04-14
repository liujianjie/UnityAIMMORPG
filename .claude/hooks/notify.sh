#!/bin/bash
# notify.sh — Windows Toast notification for important events

# Extract message from input
INPUT=$(cat)
MESSAGE=$(echo "$INPUT" | grep -o '"message":"[^"]*"' | head -1 | sed 's/"message":"//;s/"//')

if [ -z "$MESSAGE" ]; then
    MESSAGE="MMORPG Project: Task completed"
fi

# Windows PowerShell Toast notification
powershell.exe -Command "
    [Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime] > \$null
    \$template = [Windows.UI.Notifications.ToastTemplateType]::ToastText01
    \$xml = [Windows.UI.Notifications.ToastNotificationManager]::GetTemplateContent(\$template)
    \$text = \$xml.GetElementsByTagName('text')
    \$text.Item(0).AppendChild(\$xml.CreateTextNode('$MESSAGE')) > \$null
    \$toast = [Windows.UI.Notifications.ToastNotification]::new(\$xml)
    [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier('MMORPG Studio').Show(\$toast)
" 2>/dev/null || true
