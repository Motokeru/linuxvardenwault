Vagrant.configure("2") do |config|
  config.vm.box = "hashicorp-education/ubuntu-24-04"
  config.vm.box_version = "0.1.0"
  # web01
  config.vm.define "web01" do |web01|
    web01.vm.hostname = "web01"
    web01.vm.network "private_network", ip: "192.168.33.11"
    web01.vm.provision "shell", path: "huynya/web.sh"
 end
  # app01
  config.vm.define "app01" do |app01|
    app01.vm.hostname = "app01"
    app01.vm.network "private_network", ip: "192.168.33.12"
    app01.vm.provision "shell", path: "huynya/app.sh"
 end
  # db01
  config.vm.define "db01" do |db01|
    db01.vm.hostname = "db01"
    db01.vm.network "private_network", ip: "192.168.33.13"
    db01.vm.provision "shell", path: "huynya/db.sh"
 end
end
