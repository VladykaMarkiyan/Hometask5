#!/bin/bash

mkdir -p /folder1
mkdir -p /folder2

cat << 'EOF' > /usr/local/bin/move-files.sh
#!/bin/bash

while true
do
    mv /folder1/* /folder2/ 2>/dev/null
    sleep 2
done
EOF

chmod +x /usr/local/bin/move-files.sh

cat << 'EOF' > /etc/systemd/system/move-files.service
[Unit]
Description=Move files from folder1 to folder2
After=network.target

[Service]
ExecStart=/usr/local/bin/move-files.sh
Restart=always

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl start move-files.service
systemctl enable move-files.service