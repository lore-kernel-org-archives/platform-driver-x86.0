Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980686;
	b=HtDei122Z5s4dWInCOTnaKb0a/LsIZgIYqCyLWirZjoOxSE5porzy/LhSzRiL7tY87jl
	 gd/zFuwF5Oq2oTulZr0W0+9LLNYLLFDV+VkBEiWSpbPVOWlYt7/v56H7fhtSDeIGi9lIm
	 GgpaCCRYPiUZwRRoqqYQSDGkm2YtWKOwXeO0O9QHnzU/FyndCs2hR+OX/aI4AzrqaPEWL
	 p+u24L94DhDW6Ahdak4xVT53cwGPikTCvOvydenAX47dOyCxOgrh784CzAQfF4kDz3dii
	 00UFoBrwKVqLSXTbF+GPIZ7z0JlGLRPdlEfKbBbVPSZN9IjEbJIeNfc8ojjPR9ohzDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980686;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Date:
	 Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BEi8G0+aC7Xwisj8wWAMkYulXk7kldU23uwneGFExWU=;
	b=GaFIeZFjH1xaIbwUv09mh04lcoixk0Ur8bq8tMDr39Fffl3NGtdp/kKU5a5H5zZOn6cY
	 tFBTTONl9CxbpJ53wciKwe4bSRp5YOgAp/9VRGxZDaRAf7HxYNoM15A6Ddf+KdyQ8UFLT
	 q40YJFlqPMU7OSlVF5G+s3PdqO1/aUi+ZxAlQINVlq5KKsUWbupdP/glxfQ0AmFnsO/A/
	 ETfKFiRNwyR47CjTm4sgl+nx9n+6gqPiF5fYuCBFhK3BFVjIhS+qVNnoXS2Hp/ag0p/Fm
	 Ivt2FKfZoPO346YKlJsNvxpBxPJlKa0VJWnjcOaiouxhCO76bwWQhCh4hTbpnTuSAhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="PtCnIxY/";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCA8606A31A;
	Tue, 22 Dec 2026 23:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCCA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PtCnIxY/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797980680; x=1829516680;
  h=from:to:cc:date:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=BEi8G0+aC7Xwisj8wWAMkYulXk7kldU23uwneGFExWU=;
  b=PtCnIxY/ab12jP+d5iBnVj/bS/w3jtdVW2njVz+BS6b5zmf8fH7itPkN
   5hWVECLyQQC95oExiRWJ5Bu/ZWjOTfkK7I8Q35K4gvLJ1I56wlCv6vpTt
   RMij3lSghv7eCJBfLUS8gG1U2ahXCFzhEi3Lx83mpmXLr2SyL3A38ATdp
   rOJ/MdHHA0LN/iDiyFw8xRAmq3yDcQiu72mI7aQmdjAP3SAWfIBAT97ny
   /XPTU+H94qDnevohapwQ5uDKAEz3m5RthCkYn35V6BHf/00Vph8qu92hu
   LKabePxN5sXp4FjoDUxHXCQI6VNA2UyxTI+NUu1TRKyqVblly7wTYkYd2
   w==;
X-CSE-ConnectionGUID: pAq7N8E/QhKGq8G0co59oQ==
X-CSE-MsgGUID: 4G24WYGORVeqHg76Z4aihw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6701135"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6701135"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:04:37 -0800
X-CSE-ConnectionGUID: J4Ubfl6QSCayMCaBQkmKcQ==
X-CSE-MsgGUID: wjy+YrX+QMWWYj0aJ1VT7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19040681"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.138])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:04:34 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, PDx86 <platform-driver-x86@vger.kernel.org>, Hans de Goede <hansg@kernel.org>, Andy Shevchenko <andy@kernel.org>
Date: Wed, 23 Dec 2026 00:53:41 +0200
Subject: [GIT PULL] platform-drivers-x86 for v7.5-1
Message-ID: <pdx86-pr-20261223005341-730918882@linux.intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

Here is the main PDx86 PR for v7.5.

There are two small conflicts, both caused by renames:

- drivers/platform/x86/Kconfig:
  ACPI_PLATFORM_PROFILE -> PLATFORM_PROFILE
- drivers/platform/x86/uniwill/uniwill-acpi.c:
  devm_battery_hook_register() -> devm_acpi_battery_hook_register()

In addition, git does not flag two more selects of ACPI_PLATFORM_PROFILE.
(ASUS_WMI in drivers/platform/asus/Kconfig and EMDOOR_INTEL_WMI in
drivers/platform/x86/Kconfig).

Outside of the platform drivers, the PR has two small power supply core
changes and exports strnchrnul().

Regards, i.


The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86.git tags/platform-drivers-x86-v7.5-1

for you to fetch changes up to eab8db4c8fd6cf14372469c2103d80e13bb2327b:

  platform/x86: hp-wmi: Add support for HP OMEN 16-ae0xxx (8CC0) (2026-12-19 02:03:19 +0200)

----------------------------------------------------------------
platform-drivers-x86 for v7.5-1

The ASUS laptop drivers move from drivers/platform/x86/ to
drivers/platform/asus/. Arm64 laptops have started to use the same WMI
firmware interfaces as x86 laptops, and the move allows building the
WMI-based ASUS drivers also on non-x86 architectures.

The redmi-wmi driver is merged into bitland-mifs-wmi. Both drivers handled
the same WMI device, driver binding depend on load order.

New drivers:
 - emdoor-intel-wmi: fan speeds, platform profiles and hotkeys on Emdoor
   based Intel laptops, such as the MECHREVO Wujie 14 2026
 - synology-x86: disk LEDs on Synology x86 NAS devices (DS411+II for now)
 - xiaomi-wmi-keys: extra function keys on some Xiaomi laptops

New features in the existing drivers:
 - The automatic keyboard backlight mode can be selected from userspace on
   Lenovo IdeaPad/Yoga laptops and ThinkPads
 - Keyboard backlight control on the Huawei MateBook X Pro 2020, and
   control of more status LEDs on ASUS, HP and Lenovo laptops
 - Battery health and cycle count reporting on Uniwill-based laptops
 - AMD platform power management (PMF) for Family 1Ah Model 80h

Suspend and hibernation fixes, including Intel laptops from Meteor Lake to
Nova Lake missing the deepest idle state because of unused devices such as
the NPU, and settings lost over hibernation on ASUS and Samsung laptops.

The rest is the usual mix: enabling more models from Acer, ASUS, AYANEO,
HP, Lenovo, Microsoft Surface, OneXPlayer, Xiaomi and others, hotkey and
fan quirks, and many small fixes and cleanups.

The following is an automated shortlog grouped by driver:

acer-wmi:
 -  Add quirk for Predator PHN16-73
 -  Add support for Acer Nitro AN16-51
 -  Add support for Acer Nitro ANV16-71

acer-wmi-battery:
 -  Add Predator PHN16-73 to health mode table
 -  Drop newline from force parameter description
 -  Enable health mode on more models
 -  Enable health mode on Predator PA08-I51
 -  Remove duplicate DMI entries

acer-wmi:
 -  enable hwmon on Aspire A315-510P
 -  Keep Bluetooth powered on Aspire E5-573

Add Emdoor Intel EWMI platform driver:
 - Add Emdoor Intel EWMI platform driver

add Xiaomi WMI key driver:
 - add Xiaomi WMI key driver

amd:
 -  Add missing includes to wbrf

amd/hfi:
 -  Reject zero workload classes at probe

amd/hsmp:
 -  Validate num_args before the fd-mode gate in hsmp_ioctl_msg()

amd/pmc:
 -  Add Lenovo V15 G6 ARP to suspend delay quirk list
 -  Add LG Ultra PC 16U70Q to quirks list
 -  Add T14s Gen2 AMD (20XG) to s2idle quirk list

amd: pmc:
 -  Check SMU command errors when fetching DRAM address

amd/pmc:
 -  Delay suspend for HP EliteBook 845 G10
 -  Fix S2D message ID on Rembrandt

amd: pmc:
 -  Release devres group before pci_dev_put()

amd/pmf:
 -  Abstract static slider handling through sps_ops
 -  Abstract TA dispatch through ta_ops table
 -  Add 1AH_M80H static slider support
 -  Add custom BIOS input support for 1AH_M80H
 -  Add extended custom BIOS inputs for 1AH_M80H
 -  Add Smart PC builder support for 1AH_M80H
 -  constrain ACPI button linkage
 -  Fix ACPI buffer validation in APTS path
 -  Fix clamping of Q10 accumulator values
 -  Fix memory leak in NPU metrics query
 -  Fix use-after-free in amd_pmf_get_npu_data()
 -  Fix use-after-free in amd_pmf_set_ioctl()
 -  Get policy binary signature size from PSP header
 -  Remap metrics table on resume for 1AH_M80H
 -  Report extended custom BIOS inputs to userspace
 -  Share TA policy apply code between TA versions
 -  Skip legacy DRAM address commands on 1AH_M80H
 -  Use enum system_state for the TA system state action

amd:
 -  send WBRF DSM payload as buffer

apple-gmux:
 -  Fix max_brightness limit check in gmux_probe()

arm64: huawei-gaokun-ec:
 -  Reject short I2C transfers

arm64: lenovo-thinkpad-t14s:
 -  Keep the interrupt off while suspended

arm64: lenovo-yoga-slim7x-gen11-ec:
 -  add the mic mute LED

asus-armoury:
 -  add power limits quirk for FX707ZC4
 -  fix pending_reboot for grouped attributes
 -  fix sysfs_notify() of grouped attributes

asus: asus-armoury:
 -  add power limits quirk for FX707VV
 -  add power limits quirk for G814FP
 -  add power limits quirk for GA403GM

asus: asus-laptop:
 -  Use the GPS rfkill callback context

asus: asus-wmi:
 -  Add quirk for on/off-only keyboard backlight
 -  Cycle platform profile on Fn+F (0x9d)
 -  Downgrade fan curve default warning to debug
 -  Fix rfkill hotplug workqueue lifetime
 -  Rename asus_hotk_* PM callbacks to asus_wmi_*
 -  Restore battery charge threshold after hibernation
 -  Restore mic-mute LED state after resume
 -  Skip keyboard backlight read-back on B9406CAA

asus:
 -  Move ASUS platform drivers out of drivers/platform/x86

asus-nb-wmi:
 -  Ignore unknown event 0xE5
 -  Ignore Windows key lock event 0x4F

asus-wmi:
 -  Add user-status LED support
 -  Clamp keyboard backlight level from hotkeys
 -  Ignore unusable kbd backlight WMI device on ROG Strix G814FP

ayaneo-ec:
 -  Add AYANEO NEXT 2 support
 -  Add KONKR FIT support
 -  Add SuiPlay0X1 support
 -  Enable charge control on Flip KB

bitland-mifs-wmi:
 -  add profile support for Xiaomi TM2309
 -  Add quirks table
 -  Add Redmi G 2022 (TM2135) quirk
 -  Add Redmi mic-mute key entries
 -  Add Xiaomi Book Pro 14 quirk
 -  Cycle the platform profile on Fn+K
 -  Don't fail suspend or resume on profile errors
 -  Fallback to balanced platform profile if last performance profile is not available
 -  Fix TM2107 profile handling
 -  Merge the function of redmi-wmi into the bitland driver
 -  Support a separate profile value on battery
 -  use devm_blocking_notifier_chain_register()

dell-laptop:
 -  Don't use an unread keyboard state at init
 -  Fix keyboard backlight timeout overflow
 -  Make the charge end threshold unsigned

dell-lis3lv02d:
 -  Add Precision M4800

dell-privacy:
 -  Fix Kconfig dependencies

dell-smbios:
 -  Accumulate supported commands across 0xDA tables

dell-smo8800:
 -  Don't include <linux/mod_devicetable.h>

dell-uart-backlight:
 -  extract dell_uart_bl_receive_data() helper
 -  recover from stray EC response byte
 -  switch to devm_mutex_init()

dell-wmi-sysman:
 -  replace deprecated strlcpy with strscpy

docs: ABI: mlxreg-io:
 -  Drop the second shutdown_unlock entry

Documentation: ABI: testing:
 -  Add emdoor-intel-wmi sysfs ABI

eeepc-laptop:
 -  Clean up rfkill on hotplug setup failure

hdaps:
 -  Hold hdaps_mtx when changing the axis inversion

hp_accel:
 -  add support for HP Pavilion Gaming Laptop

hp-bioscfg:
 -  Account for alignment padding in hp_get_integer_from_buffer()
 -  Avoid integer overflow in audit_log_entries_show()
 -  fix heap OOB in hp_enforce_single_line_input()
 -  Propagate negative instance ID on attribute store
 -  Store sysfs kobj only after sysfs_create_group()

hp-wmi:
 -  Add DMI for OMEN 16-ap1xxx (8F06)
 -  Add HP HyperX OMEN 16-ap1xxx (8F21)
 -  Add HP Victus 15-fb1xxx (board 8C30) support
 -  Add OmniBook 7 14-fr0xxx to charge_behaviour quirks
 -  Add support for HP OMEN 16-ae0xxx (8CC0)
 -  Add support for OMEN Gaming Laptop 16-ap0xxx (8D24)
 -  Add Victus 16-r1xxx board 8C9A support
 -  Allow boards to skip the power limit refresh
 -  fix boot initialization order for Victus 15-fb0xxx (8A3D)
 -  fix fan freeze during load for Victus 15-fb0xxx (8A3D)
 -  fix platform profile values for Victus 15-fb0xxx (8A3D)
 -  handle active platform profile in s2idle on Victus 15-fb0xxx (8A3D)
 -  Ignore Dynamic SAR event (0x24)
 -  Ignore status bits in thermal profile query
 -  Move OMEN 15-en1xxx (board 88D2) to feature board list

huawei-wmi:
 -  Add keyboard backlight support

ideapad-laptop:
 -  Add IdeaPad 3 15ALC6 Ub to DYTC v4 list
 -  Add V14 G2 ITL to ideapad_dytc_v4_allow_table[]
 -  Decouple hardware & classdev brightness for keyboard backlight
 -  do not poke keyboard controller
 -  Enable ymc_ec_trigger for Lenovo Yoga 7 14ARP8
 -  Enable ymc_ec_trigger for Lenovo Yoga 7 14IRL8
 -  Factor out charge_types methods for internal use
 -  Fix unexpected charge_types on probe
 -  Fully support auto keyboard backlight
 -  Ignore keyboard backlight hotkeys
 -  Serialize keyboard backlight tracking
 -  Trigger the EC on YMC events following Windows behavior
 -  Unify keyboard backlight handling

int1092: intel_sar.h:
 -  fix kernel-doc warnings

intel-hid:
 -  Add H3C MegaBook 14 to dmi_auto_add_switch
 -  Enable 5-button array on Huawei MateBook HZ-W19

intel_ips:
 -  remove trailing whitespace

intel/pmc:
 -  Add Sunrise Point-H support

intel/pmc/arl:
 -  Put devices in D3 during suspend

intel/pmc:
 -  Don't truncate HW sleep time to 32 bits
 -  Fix mode check in pmc_core_lpm_latch_mode_write()

intel/pmc/lnl:
 -  Put devices in D3 during suspend

intel/pmc/mtl:
 -  Put devices in D3 during suspend

intel/pmc/nvl:
 -  Put the NPU in D3 during suspend

intel/pmc:
 -  Update NVL PCD-H LPM telemetry GUID

intel/pmc/wcl:
 -  Put the NPU in D3 during suspend

intel/pmt:
 -  Notify userspace when crashlogs complete

intel_scu_ipcutil:
 -  Set .owner = THIS_MODULE in scu_ipc_fops

intel/tpmi:
 -  Clean up CPU mappings on offline

intel/tpmi/plr:
 -  Fix CPU selection on partitioned systems

intel-uncore-freq:
 -  Don't remove entries which are not added
 -  Fix deadlock when removing attributes

Introduce Synology x86 NAS LEDs driver:
 - Introduce Synology x86 NAS LEDs driver

isst:
 -  drop members from isst_perf_level_info's kernel-doc

ISST:
 -  Propagate def_ioctl errors to user space
 -  Set .owner = THIS_MODULE in isst_if_char_driver_ops

lenovo-wmi-events:
 -  Modernize WMI event handling

lenovo-wmi-other:
 -  Constify tunable_attr_01 variables
 -  Deconflict battery with thinkpad_acpi
 -  Eliminate attribute-specific callbacks
 -  Factor out tunable_attr_01 definition into a macro
 -  Hide unsupported attributes using is_visible() callback
 -  Retrieve private data from firmware_attributes device

lenovo-ymc:
 -  Modernize WMI driver and factor out events
 -  Refresh posture on resume
 -  Serialize WMI event handling
 -  Use enumeration to represent device posture

lenovo-yogabook:
 -  Free IRQ before yogabook_remove()
 -  Request IRQ after yogabook_probe()

lenovo-yoga-tab2-pro-1380-fastcharger:
 -  cancel work on teardown

lg-laptop:
 -  Fix input of super key
 -  Fix possible LED deadlock
 -  Improve keyboard backlight detection

MAINTAINERS:
 -  Add list and ABI file to Intel WMI SBL entry
 -  Add maintainer entry of bitland-mifs-wmi driver
 -  add myself as reviewer for the HP BIOSCFG driver
 -  cover all files in drivers/platform/asus/

mlxreg-io:
 -  Initialize the I/O lock before registration
 -  Size attribute tables from platform data

msi-ec:
 -  Add MSI Pulse GL76 11UEK EC firmware

nvidia-wmi-ec-backlight:
 -  Bound brightness values

oxpec:
 -  add OneXPlayer X2 Mini (G3E) DMI entry
 -  Use the APEX charge registers on X2 Mini Pro

panasonic-laptop:
 -  add pr_fmt

power: supply: core:
 -  Add power_supply_has_property_direct()

power: supply:
 -  Enable struct power_supply_ext to be construct dynamically

redmi-wmi:
 -  Drop redmi-wmi driver

samsung-galaxybook:
 -  Ignore ACPI notification 0x71
 -  Re-enable ACPI features on resume

sony-laptop:
 -  Preserve defaults for empty brightness tables

string:
 -  Export strnchrnul()

surface: aggregator:
 -  Fix use-after-free in ssh_ptl_shutdown()
 -  Fix wrong completion list for pending packets
 -  Guard error-injection trace events
 -  propagate -EPROBE_DEFER from ssam_irq_setup()

surface: aggregator_registry:
 -  Add Surface Pro 12 (Intel)
 -  Add thermal sensors and fan to Surface Pro 8
 -  Add thermal sensors to SL7 group
 -  Fix Surface Laptop 8th Edition compatible

thinkpad_acpi:
 -  Add a keyboard backlight auto-mode trigger
 -  Add helper to read fan RPM registers
 -  Add "unrestricted_leds" module parameter
 -  convert hotkey_thread_data_mutex to a spinlock
 -  Default charge_stop to 100 when unsupported
 -  Detect auto-mode capability via MLCG
 -  Don't poke keyboard backlight's LED core brightness
 -  drop dead -ENXIO check in hotkey_init()
 -  drop redundant input device parent assignment
 -  Extract kbdlight notify helpers
 -  Fix fan speed reporting on X9 Gen 1
 -  Fix missing input event for TrackPoint double-tap
 -  guard hotkey open/close under HOTKEY_POLL
 -  remove early exit in hotkey_kthread()
 -  remove unused hotkey_poll_active flag
 -  Report auto keyboard backlight mode as off
 -  Restore keyboard backlight level ourselves
 -  simplify hotkey open/close and poll setup
 -  Update charge_stop only after it was applied
 -  update polling state in hotkey_user_mask_set()
 -  use scoped_guard() for hotkey config locking

tools/wmi: dell-smbios-example:
 -  fix 1-byte stack buffer overflow in find_token()

toshiba_acpi:
 -  fix UAF after IIO registration failure

touchscreen_dmi:
 -  Add info for the Digma CITI 1804 tablet

tuxedo:
 -  Handle LampUpdateFlags in LampRangeUpdateReport

uniwill-laptop:
 -  Add MECHREVO JIAOLONG Series-X6xR55xK
 -  Add SLIMBOOK Executive (13th Gen Intel)
 -  Add support for MECHREVO WUJIE Series 15 X Pro
 -  Add support for MECHREVO Yilong15Pro
 -  Add support for XMG EVO 14 (E25)
 -  Add TUXEDO Stellaris 16 - Gen8 - Intel
 -  Expose battery health and cycle count on all devices
 -  Expose raw battery capacity to userspace
 -  Mark sysfs attributes as const
 -  Report battery cycle count

uniwill-wmi:
 -  use devm_blocking_notifier_chain_register()

wireless-hotkey:
 -  Add support for Pegatron airplane button
 -  Drive the HP airplane mode LED

x86-android-tablets:
 -  Avoid use-after-free of adap->dev on error
 -  Put local pinctrl on error in Lenovo codec init
 -  use 4-argument i2c_smbus_read_block_data()

----------------------------------------------------------------

 Documentation/ABI/stable/sysfs-driver-mlxreg-io    |  12 -
 Documentation/ABI/testing/amdpmf-interface         |   2 +
 .../ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi  |   7 +
 Documentation/ABI/testing/sysfs-class-intel_pmt    |  35 +
 .../ABI/testing/sysfs-driver-uniwill-laptop        |  11 +
 .../admin-guide/laptops/thinkpad-acpi.rst          |   9 +-
 MAINTAINERS                                        |  33 +-
 drivers/platform/Kconfig                           |   2 +
 drivers/platform/Makefile                          |   1 +
 drivers/platform/arm64/Kconfig                     |   5 +-
 drivers/platform/arm64/huawei-gaokun-ec.c          |   2 +
 drivers/platform/arm64/lenovo-thinkpad-t14s.c      |   8 +
 .../platform/arm64/lenovo-yoga-slim7x-gen11-ec.c   |  46 ++
 drivers/platform/asus/Kconfig                      | 160 +++++
 drivers/platform/asus/Makefile                     |  14 +
 drivers/platform/{x86 => asus}/asus-armoury.c      |  23 +-
 drivers/platform/{x86 => asus}/asus-armoury.h      | 133 +++-
 drivers/platform/{x86 => asus}/asus-laptop.c       |   3 +-
 drivers/platform/{x86 => asus}/asus-nb-wmi.c       |  44 ++
 drivers/platform/{x86 => asus}/asus-tf103c-dock.c  |   0
 drivers/platform/{x86 => asus}/asus-wireless.c     |   0
 drivers/platform/{x86 => asus}/asus-wmi.c          | 142 ++--
 drivers/platform/{x86 => asus}/asus-wmi.h          |   3 +
 drivers/platform/{x86 => asus}/eeepc-laptop.c      |   2 +-
 drivers/platform/{x86 => asus}/eeepc-wmi.c         |   0
 drivers/platform/mellanox/mlxreg-io.c              |  51 +-
 drivers/platform/surface/aggregator/controller.c   |  16 +-
 .../platform/surface/aggregator/ssh_packet_layer.c |   6 +-
 drivers/platform/surface/aggregator/trace.h        |  39 +-
 .../platform/surface/surface_aggregator_registry.c |   9 +-
 drivers/platform/x86/Kconfig                       | 204 ++----
 drivers/platform/x86/Makefile                      |  16 +-
 drivers/platform/x86/acer-wmi-battery.c            |  62 +-
 drivers/platform/x86/acer-wmi.c                    |  64 ++
 drivers/platform/x86/amd/hfi/hfi.c                 |   4 +-
 drivers/platform/x86/amd/hsmp/hsmp.c               |  10 +
 drivers/platform/x86/amd/pmc/mp1_stb.c             |   2 +-
 drivers/platform/x86/amd/pmc/mp2_stb.c             |   4 +-
 drivers/platform/x86/amd/pmc/pmc-quirks.c          |  34 +
 drivers/platform/x86/amd/pmc/pmc.c                 |  11 +-
 drivers/platform/x86/amd/pmf/Kconfig               |   1 +
 drivers/platform/x86/amd/pmf/acpi.c                | 102 +--
 drivers/platform/x86/amd/pmf/core.c                |  41 +-
 drivers/platform/x86/amd/pmf/metrics.c             |  26 +-
 drivers/platform/x86/amd/pmf/pmf.h                 | 327 ++++++++-
 drivers/platform/x86/amd/pmf/spc.c                 | 212 ++++++
 drivers/platform/x86/amd/pmf/sps.c                 | 194 ++++-
 drivers/platform/x86/amd/pmf/tee-if.c              | 260 ++++++-
 drivers/platform/x86/amd/pmf/util.c                |  95 ++-
 drivers/platform/x86/amd/wbrf.c                    |  73 +-
 drivers/platform/x86/apple-gmux.c                  |  45 +-
 drivers/platform/x86/ayaneo-ec.c                   |  24 +-
 drivers/platform/x86/bitland-mifs-wmi.c            | 582 +++++++++++----
 drivers/platform/x86/dell/Kconfig                  |   2 +
 drivers/platform/x86/dell/dell-laptop.c            |  50 +-
 drivers/platform/x86/dell/dell-lis3lv02d.c         |   1 +
 drivers/platform/x86/dell/dell-smbios-base.c       |   7 +-
 drivers/platform/x86/dell/dell-smo8800-ids.h       |   2 +-
 drivers/platform/x86/dell/dell-uart-backlight.c    |  56 +-
 .../x86/dell/dell-wmi-sysman/dell-wmi-sysman.h     |   2 +-
 .../x86/dell/dell-wmi-sysman/enum-attributes.c     |  25 +-
 .../x86/dell/dell-wmi-sysman/int-attributes.c      |  20 +-
 .../x86/dell/dell-wmi-sysman/passobj-attributes.c  |   5 +-
 .../x86/dell/dell-wmi-sysman/string-attributes.c   |  25 +-
 drivers/platform/x86/dell/dell-wmi-sysman/sysman.c |  18 +-
 drivers/platform/x86/emdoor-intel-wmi.c            | 549 ++++++++++++++
 drivers/platform/x86/hdaps.c                       |   2 +
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c       |  12 +-
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h       |  41 +-
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c       |  32 +-
 .../platform/x86/hp/hp-bioscfg/spmobj-attributes.c |  11 +-
 .../x86/hp/hp-bioscfg/surestart-attributes.c       |  17 +-
 drivers/platform/x86/hp/hp-wmi.c                   | 152 +++-
 drivers/platform/x86/hp/hp_accel.c                 |   1 +
 drivers/platform/x86/huawei-wmi.c                  |  75 +-
 drivers/platform/x86/intel/hid.c                   |  13 +
 drivers/platform/x86/intel/int1092/intel_sar.h     |   9 +-
 drivers/platform/x86/intel/plr_tpmi.c              |  31 +-
 drivers/platform/x86/intel/pmc/arl.c               |  24 +-
 drivers/platform/x86/intel/pmc/core.c              |  28 +-
 drivers/platform/x86/intel/pmc/core.h              |   1 +
 drivers/platform/x86/intel/pmc/lnl.c               |  12 +-
 drivers/platform/x86/intel/pmc/mtl.c               |  12 +-
 drivers/platform/x86/intel/pmc/nvl.c               |  16 +-
 drivers/platform/x86/intel/pmc/spt.c               |   1 +
 drivers/platform/x86/intel/pmc/wcl.c               |  12 +-
 drivers/platform/x86/intel/pmt/crashlog.c          | 149 +++-
 .../x86/intel/speed_select_if/isst_if_common.c     |   9 +-
 drivers/platform/x86/intel/tpmi_power_domains.c    |  22 +-
 drivers/platform/x86/intel/tpmi_power_domains.h    |   2 +
 .../uncore-frequency/uncore-frequency-common.c     |  21 +-
 .../intel/uncore-frequency/uncore-frequency-tpmi.c |   3 +-
 drivers/platform/x86/intel_ips.c                   |   2 +-
 drivers/platform/x86/intel_scu_ipcutil.c           |   1 +
 drivers/platform/x86/lenovo/Kconfig                |   7 +
 drivers/platform/x86/lenovo/ideapad-laptop.c       | 797 +++++++++++++++++----
 drivers/platform/x86/lenovo/ideapad-laptop.h       |   9 +
 drivers/platform/x86/lenovo/thinkpad_acpi.c        | 489 ++++++++-----
 drivers/platform/x86/lenovo/wmi-events.c           |  38 +-
 drivers/platform/x86/lenovo/wmi-events.h           |   1 +
 drivers/platform/x86/lenovo/wmi-other.c            | 647 ++++++++---------
 drivers/platform/x86/lenovo/ymc.c                  | 118 +--
 .../x86/lenovo/yoga-tab2-pro-1380-fastcharger.c    |  14 +-
 drivers/platform/x86/lenovo/yogabook.c             |  22 +-
 drivers/platform/x86/lg-laptop.c                   |  42 +-
 drivers/platform/x86/msi-ec.c                      |   1 +
 drivers/platform/x86/nvidia-wmi-ec-backlight.c     |  39 +-
 drivers/platform/x86/oxpec.c                       |   9 +-
 drivers/platform/x86/panasonic-laptop.c            |   2 +
 drivers/platform/x86/redmi-wmi.c                   | 154 ----
 drivers/platform/x86/samsung-galaxybook.c          |  48 ++
 drivers/platform/x86/sony-laptop.c                 |   3 +
 drivers/platform/x86/synology-x86.c                | 200 ++++++
 drivers/platform/x86/toshiba_acpi.c                |   1 +
 drivers/platform/x86/touchscreen_dmi.c             |  23 +
 drivers/platform/x86/tuxedo/nb04/wmi_ab.c          |   3 +-
 drivers/platform/x86/uniwill/uniwill-acpi.c        | 321 ++++++---
 drivers/platform/x86/uniwill/uniwill-wmi.c         |  17 +-
 drivers/platform/x86/wireless-hotkey.c             |  80 ++-
 drivers/platform/x86/x86-android-tablets/core.c    |  12 +-
 drivers/platform/x86/x86-android-tablets/lenovo.c  |   2 +-
 .../x86/x86-android-tablets/vexia_atla10_ec.c      |   4 +-
 drivers/platform/x86/xiaomi-wmi-keys.c             | 134 ++++
 drivers/power/supply/power_supply_core.c           |  29 +-
 include/linux/platform_data/x86/asus-wmi.h         |   1 +
 include/linux/power_supply.h                       |   3 +-
 include/uapi/linux/amd-pmf.h                       |   3 +
 include/uapi/linux/isst_if.h                       |   2 -
 lib/string.c                                       |   1 +
 tools/platform/x86/amd/test-pmf.c                  |  15 +-
 tools/wmi/dell-smbios-example.c                    |  20 +-
 131 files changed, 6153 insertions(+), 1842 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi
 create mode 100644 drivers/platform/asus/Kconfig
 create mode 100644 drivers/platform/asus/Makefile
 rename drivers/platform/{x86 => asus}/asus-armoury.c (98%)
 rename drivers/platform/{x86 => asus}/asus-armoury.h (95%)
 rename drivers/platform/{x86 => asus}/asus-laptop.c (99%)
 rename drivers/platform/{x86 => asus}/asus-nb-wmi.c (94%)
 rename drivers/platform/{x86 => asus}/asus-tf103c-dock.c (100%)
 rename drivers/platform/{x86 => asus}/asus-wireless.c (100%)
 rename drivers/platform/{x86 => asus}/asus-wmi.c (97%)
 rename drivers/platform/{x86 => asus}/asus-wmi.h (97%)
 rename drivers/platform/{x86 => asus}/eeepc-laptop.c (99%)
 rename drivers/platform/{x86 => asus}/eeepc-wmi.c (100%)
 create mode 100644 drivers/platform/x86/emdoor-intel-wmi.c
 delete mode 100644 drivers/platform/x86/redmi-wmi.c
 create mode 100644 drivers/platform/x86/synology-x86.c
 create mode 100644 drivers/platform/x86/xiaomi-wmi-keys.c
