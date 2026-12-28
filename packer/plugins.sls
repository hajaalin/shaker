'git clone https://github.com/solo-io/packer-plugin-arm-image.git /home/user/packer-plugin-arm-image':
  cmd.run

#clone-solo-io:
#  git.cloned:
#  - name: https://github.com/solo-io/packer-plugin-arm-image.git
#  - target: /home/user/packer-plugin-arm-image
#  - user: user

'go mod download':
  cmd.run:
  - cwd: /home/user/packer-plugin-arm-image

'go build':
  cmd.run:
  - cwd: /home/user/packer-plugin-arm-image

packer_1.10.1_linux_amd64.zip:
  file.managed:
    - name: /home/user/packer_1.10.1/packer_1.10.1_linux_amd64.zip
    - makedirs: true
    - source: https://releases.hashicorp.com/packer/1.10.1/packer_1.10.1_linux_amd64.zip

packer_1.10.3_linux_amd64.zip:
  file.managed:
    - name: /home/user/packer_1.10.3/packer_1.10.3_linux_amd64.zip
    - makedirs: true
    - source: https://releases.hashicorp.com/packer/1.10.3/packer_1.10.3_linux_amd64.zip

rpi-imager:
  file.managed:
    - name: /home/user/imager_latest_amd64.deb
    - source: https://downloads.raspberrypi.org/imager/imager_latest_amd64.deb

      
