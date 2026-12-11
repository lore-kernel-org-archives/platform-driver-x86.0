Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999707;
	b=v6vaUFBpaYEGVjyH503WvNfeUVs488u2Eb5a43zC8kHMtnNgJIgQGZD7ywWgn2pGwhwB
	 Eaa2t3w5gOqlWyG0B77oaaoVXfGQSr83AFaPWi/1tgAvKdksKibpcBic2hen92FgKB/CI
	 R4jI4JnFXXTpDqPm+rmQqAjxzdtjZizYTaY1AmohT1or6VJ+bK/67Rk3/jXvct8nZMG5D
	 2zxWmnDDP9LQo/8OrvhJEvvQIv0r8s+1SisTTd3yGE1RFZX5Q/s9JgGEM+BmbqBWMnF21
	 G3KyyPRH3Ari49RmC5o5ja3D2FrSS/fn41iez8rCtvGl3V9ZNqMl8AKiU9M62LbDwTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999707;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=ApYOojr+SSVwViJ9qwSwJUlvQXo2eEzDd1iV8bVVwYM=;
	b=x7/hfXBdngugRM1/dlI3ZNPCzJJqhlVbWg5wpZ2ZPGmhZEVmXQJvXApd/7LjfdUKLtWB
	 r0I8EzhQJWO4hbfmiaGV21c3oOvsjcQc5tVEH832bZaxfi9iy/tH07HEiJKzINzKuW4hx
	 l183uLJ2egU7D+30TdPKutejVzOsM0ORw0Dn9WXo07Rdt+d0CgszAOtt5rbs/OeQqQMzd
	 7edLWNcgiSHffzPaBw8jXvdjFKQ4iTQXmyR5Jh3wW+kqvI+ByfvpZQOVQlT4jT1G2vxHP
	 9dDC8tewi8kQ/3M0O7PxxaJAI0rO5pES906YSYCQIFTciWGRgtu+73antTD6Vp0H1wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxGIsmZ+;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E11606A33A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 14:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E11606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxGIsmZ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796999706; x=1828535706;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=ApYOojr+SSVwViJ9qwSwJUlvQXo2eEzDd1iV8bVVwYM=;
  b=fxGIsmZ+CpVNHToDtj0G1s4ZrtgoUXy8MyD4+0gcoQ/leo6Px9SESLLM
   ua58h5mAIu5UOTWr5f4zkxLn5ciqP891Zg7A2aqSUYT7HBMge0IYhSua5
   Ipf3W/jhJd31PlQZRVsBVE/A/LxbS3ei7TIQKd2kH7M8Qj6NtDn+aocz8
   LIYFHoAbUPMGOL9v/PWNdUoQsUGn/D2ECKGwGpXDcMexFdcUSsS/ohBx5
   WJeUQJ71eUiEliUuQ0nRBX69pR2uU123m7VmfBQ0eqnSIT4kFtogaU65P
   VDMsEqEJjGgLBpM2E3dl6lUYPce+mpBlczPLgsMsSj5kkTEkt5PnrSLtX
   g==;
X-CSE-ConnectionGUID: TNveX6VrQ9yBxpZD9lvEfQ==
X-CSE-MsgGUID: 2S+GGQg4SDaKDFcQ/PxwJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6138995"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6138995"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:35:05 -0800
X-CSE-ConnectionGUID: nB0SPcXBQ4WQrotYtR5ZyQ==
X-CSE-MsgGUID: RMLr00zESPaSmOhXd9JUuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15922028"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:35:03 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 16:34:58 +0200 (EET)
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, W_Armin@gmx.de
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    mario.limonciello@amd.com
Subject: Re: [PATCH v2 0/3] platform/x86/amd/wmi: Add AMD Overclocking (AOD)
 WMI driver
In-Reply-To: <20261118153523.3627870-1-Shyam-sundar.S-k@amd.com>
Message-ID: <4c8805ca-4c98-796a-9b68-db327b2fa104@linux.intel.com>
References: <20261118153523.3627870-1-Shyam-sundar.S-k@amd.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Armin,

do you still want to take another look at this?

On Wed, 18 Nov 2026, Shyam Sundar S K wrote:

> AMD Ryzen platforms implement the AMD Overclocking (AOD) interface in the
> platform firmware and expose it through a WMI device. On Windows, this
> interface is used by AMD Ryzen Master to change settings like the CPU
> power and current limits.
> 
> This series adds a driver for this WMI device. This is an initial version
> of the driver that exposes a small set of settings through sysfs:
> 
>  - PPT, TDC and EDC limits along with their supported range and step size
>  - SMT enable
>  - current memory clock (read-only)
> 
> The firmware applies new values on the next reboot and does not report
> the active PPT, TDC and EDC limits, so these attributes are write-only.
> 
> AOD and HSMP both touch the socket power limit, but at different levels.
> AOD changes the firmware setup option (the PBO PPT limit), which is stored
> and applies on the next boot. HSMP changes the runtime limit in the SMU,
> which takes effect immediately and is lost on reboot. This driver only
> deals with the former.
> 
> The firmware supports many more commands, and the sysfs interface can
> grow as needed. The raw WMI methods are made available through debugfs
> for debugging and platform bring-up, this is not a stable ABI.
> 
> Patch 1 adds the driver with the sysfs interface, patch 2 adds the
> debugfs interface and patch 3 documents the WMI interface.
> 
> The new drivers/platform/x86/amd/wmi/ directory is meant to collect the
> AMD WMI drivers over time, along the lines of drivers/platform/x86/lenovo/:
> 
>  - one driver per WMI GUID, with its own Kconfig symbol
>  - aod.c (this series) is the first driver in this directory
>  - amd_halo_led.c would move here later as a separate series
>  - shared code goes into a common helper file once there is a real user
>    for it
> 
> ---
> v2:
>  - Call Init() during probe (Armin)
>  - Add defines for all WMI methods, use an enum for the command IDs
>    (Armin)
>  - Always parse the command names to detect truncated buffers, move this
>    into patch 1 (Armin)
>  - Keep the Getdvalues/GetMinMaxSteppingValues results and the interface
>    version in struct amd_aod_data (Armin)
>  - Drop __packed from struct amd_aod_oid_package (Armin)
>  - Use const attributes with .attrs_const and .is_visible_const (Armin)
>  - Use u64 for the values shown in sysfs (Ilpo)
>  - Use kstrtobool() for smt_enable (Ilpo)
>  - Use __free() in amd_aod_get_object_id() and amd_aod_detect_settings()
>    (Ilpo)
>  - Taint the kernel when run_command is used (Mario)
>  - ABI: update the Date
>  - Doc: add the complete MOF and describe Init()
>  - Rebase on pdx86 for-next
> 
> v1: https://lore.kernel.org/all/20261010190543.563161-1-Shyam-sundar.S-k@amd.com/

I don't have further comments on this but I'm unsure if Armin still wants 
to take another look on it because he seemed earlier quite interested in 
this work.

I'll consider this somewhere next week if we don't hear from Armin.

--
 i.


> Shyam Sundar S K (3):
>   platform/x86/amd/wmi: Add AMD Overclocking (AOD) WMI driver
>   platform/x86/amd/wmi: aod: Add debugfs interface for raw WMI access
>   platform/x86/amd/wmi: aod: Document the WMI interface
> 
>  .../ABI/testing/sysfs-platform-amd-wmi-aod    |  99 ++
>  Documentation/wmi/devices/amd-wmi-aod.rst     | 412 ++++++++
>  MAINTAINERS                                   |   8 +
>  drivers/platform/x86/amd/Kconfig              |   1 +
>  drivers/platform/x86/amd/Makefile             |   1 +
>  drivers/platform/x86/amd/wmi/Kconfig          |  19 +
>  drivers/platform/x86/amd/wmi/Makefile         |   8 +
>  drivers/platform/x86/amd/wmi/aod.c            | 955 ++++++++++++++++++
>  8 files changed, 1503 insertions(+)
>  create mode 100644 Documentation/ABI/testing/sysfs-platform-amd-wmi-aod
>  create mode 100644 Documentation/wmi/devices/amd-wmi-aod.rst
>  create mode 100644 drivers/platform/x86/amd/wmi/Kconfig
>  create mode 100644 drivers/platform/x86/amd/wmi/Makefile
>  create mode 100644 drivers/platform/x86/amd/wmi/aod.c
> 
> 
> base-commit: c339f4010dea8b0d754f84ace70cd1b089878ef8
> 
