# Kal Skills

Skills are automation scripts that Kal can execute. Add your custom skills here.

## Structure

```
skills/
├── server-management/
│   ├── check-status.skill      # Check server health
│   ├── restart-service.skill   # Restart a service
│   └── view-logs.skill         # View system logs
├── deployment/
│   ├── deploy.skill            # Deploy changes
│   └── rollback.skill          # Rollback deployment
├── docker/
│   ├── container-status.skill  # Check container status
│   └── cleanup-images.skill    # Clean old images
└── custom/
    └── your-skill.skill        # Your custom skills
```

## Example Skill

```bash
#!/bin/bash
# check-status.skill
# Description: Check server health and report status

echo "📊 Server Status Report"
echo "======================"
echo ""
echo "Uptime: $(uptime -p)"
echo "Memory: $(free -h | grep Mem | awk '{print $3 "/" $2}')"
echo "Disk: $(df -h / | tail -1 | awk '{print $5 " used (" $3 " of " $2 ")"}')"
echo "Docker Containers: $(docker ps -q | wc -l) running"
echo ""
echo "✅ All systems operational"
```

## Adding Skills

1. Create a `.skill` file in the appropriate directory
2. Make it executable: `chmod +x skills/your-skill.skill`
3. Kal will automatically discover and use it

## Skill Template

```bash
#!/bin/bash
# <skill-name>.skill
# Description: <what this skill does>
# Usage: <how to trigger it>

# Your code here
```
