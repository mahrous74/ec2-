#!/bin/bash
# تحديث النظام
sudo yum update -y
# تثبيت Nginx
sudo yum install nginx -y
# تشغيل Nginx
sudo systemctl start nginx
# تشغيل Nginx تلقائيًا بعد كل Restart
sudo systemctl enable nginx
# التأكد إن Nginx شغال
sudo systemctl status nginx

# إنشاء صفحة index.html
sudo tee /usr/share/nginx/html/index.html > /dev/null << 'HTML_EOF'
<!DOCTYPE html>
<html>
<head>
    <title>AWS Project 1</title>
</head>
<body>
    <h1>Welcome to My AWS EC2 Website</h1>
    <p>This website is hosted on Amazon EC2 using Nginx.</p>
</body>
</html>
HTML_EOF
