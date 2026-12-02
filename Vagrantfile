Vagrant.configure("2") do |config|

  config.vm.box = "bento/centos-stream-9"
  config.vm.box_version = "202510.26.0"

  config.vm.hostname = "webdb01"

  config.vm.provider "vmware_desktop" do |vmware|

    vmware.gui = true
    vmware.vmx["memsize"] = "2048"
    vmware.vmx["numvcpus"] = "2"

  end

end