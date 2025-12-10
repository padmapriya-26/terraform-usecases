  #!/bin/bash
    apt-get update -y
    apt-get install -y apache2
    systemctl start apache2
    echo "<h1>Hello from VM in custom VPC 🚀</h1>" > /var/www/html/index.html
  