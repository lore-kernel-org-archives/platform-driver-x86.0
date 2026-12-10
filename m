Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905465;
	b=IUrM6Sc3d+bxfDNvkbG01o0/pIYJ2YWQduxyu30fhA3THtD+tnTNv075JCMypDCbuLwv
	 py1B1MSS5JBVYuy5nibL2bNp9OPXMo6mk/UrWmyIhRXrtbg7/zaSBW7XMY1xxRKPni2+H
	 alIW84tBm9w5u2MPsvklIkpEAb19BsavlKyc3x4H7AU6zifc8aeZblTPWdFHO/45wNyy8
	 v2UtadM1eH0vTu5FJePOtoUArrzOCj2xXJUhVq8OMmI1yelC9AhzsQuiUAfomDYCLYmKl
	 Eec1d/NDSQvLjBXJyr0wAureCUbEMG9AusJG9P/5gjp3f/At5nmIYLVilcPcO7HncWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905465;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=aT1ukdOc8r5iLpR2x/R2G+t4Go7PKpJkOcanlsq2mFs=;
	b=O9j6cxLbgV1uV1oiddIyiJ783w9B6N3wxQgLYyUceIL4zsKNLR+fD+SP9FCvtZNkxGBL
	 NAgXCxoUBh+3xUgA6kbTErexuD2iHQNv7ROsvjpPJSxEzEVdCP0eR3w1GVgUA9hzXr0oe
	 Yz/uCJ8+9vv18qfK2mjYMgB7+5achHJ2AWC4ptoYIFhiuTuCgfbB8/wJrfHNtdziPqRJf
	 Ejvs8c2Iu96cWCPU+TJhiF2QjUkPMUHLHp5mfSykJuwErGGYmaqltaaujSbP2BOB66brM
	 6EpdTAFmbm/J3v5e2EsS56jZZ1H+wZHRJe1xN9S2Tdq5N4oUD0ULO5Ctsz1cB5xufdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4p2jQj5;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701C0606A32F
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 12:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 701C0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4p2jQj5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905465; x=1828441465;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=aT1ukdOc8r5iLpR2x/R2G+t4Go7PKpJkOcanlsq2mFs=;
  b=f4p2jQj5DaeA5zZynelJnTP8E4lHZsc7KM0WUcteqx078nuAmsDzd9k0
   r/C2z/q+2f6Ocmxi1lGp1hhQSD8FLp8etZ/4iNiJDHA509G78XSW4MDVH
   6ysggsYcoL+ENP1DG1djrnL6nmmSQErK4Q+Te+NKHrFWzRZPbj4FfKait
   nWd2fxYvxkxNqzPZPJ+jIqM5p4+EhR/Zn4LrdMyB5gwNzkhHDHW9LZ2OV
   AvzF8ENp7ijhxXIY1u+3TrJc0Xb0s4mj0+KkX3/pqxlldR0KFc/qhHmCu
   2Bfs2kKtH0lQfo/6zGCNSGEDloai6gtK21foAqj5U9inVAs/+gTMGfIRR
   Q==;
X-CSE-ConnectionGUID: XPnwlfU+TIqdgFuHdJ9Olw==
X-CSE-MsgGUID: NQg6eszHQR+6lGHjDFK4Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884828"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884828"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:24:25 -0800
X-CSE-ConnectionGUID: Oz+Pv2U2S6+DjI1KGnixZg==
X-CSE-MsgGUID: lHfgXc3ETEyKMCEAJkPvHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15530645"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:24:23 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: platform-driver-x86@vger.kernel.org
In-Reply-To: <20261207173255.1102803-2-u.kleine-koenig@baylibre.com>
References: <20261207173255.1102803-2-u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH] platform/x86: dell-smo8800: Don't include
 <linux/mod_devicetable.h>
Message-Id: <179690545802.7055.10289718125852394746.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:24:18 +0200
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2

On Mon, 07 Dec 2026 18:32:55 +0100, Uwe Kleine-König wrote:

> The consumers of drivers/platform/x86/dell/dell-smo8800-ids.h only need
> two of the various *_device_id struct provided by
> <linux/mod_devicetable.h>:
> 
> 	$ git grep -Eo "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" $(git grep -l dell-smo8800-ids.h) drivers/platform/x86/dell/dell-smo8800-ids.h | sort -u
> 	drivers/platform/x86/dell/dell-lis3lv02d.c:dmi_system_id
> 	drivers/platform/x86/dell/dell-smo8800-ids.h:acpi_device_id
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86: dell-smo8800: Don't include <linux/mod_devicetable.h>
      commit: d840a1181c79ac0b919bdf6565999132583c4695

--
 i.

