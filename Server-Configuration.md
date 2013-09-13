Assumptions

Server hardware:  Lenovo M92p i7-3770, 8GB RAM, 1TB HD, Win 7 Pro

Step 1:  Use GPartEd to resize Win 7 partition to 100GB
Step 2:  Install Ubuntu 12.04.3 AMD64 LTS Server into unused disk space
  Let Ubuntu automatically partition unused disk space (but not entire disk)
  It should create 8GB swap partition and use the remainder for a single ext4 partition
  Include OpenSSH server during initial installation
